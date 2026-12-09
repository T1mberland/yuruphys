import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Gamma
import YuruPhys.Examples.DivergentPartition

open Set
open scoped BigOperators

namespace YuruPhys.Classical.DivergentPartition.Remainder

private theorem iterExp (k : ℕ) (x : ℝ) :
    iteratedDeriv k Real.exp x = Real.exp x := by
  rw [iteratedDeriv_eq_iterate, Real.iter_deriv_exp]

theorem taylor_bound (n : ℕ) (z : ℝ) (hz : z ≤ 0) :
    |Real.exp z - ∑ k ∈ Finset.range (n + 1), z^k / (k.factorial : ℝ)| ≤
      |z|^(n+1) / ((n+1).factorial : ℝ) := by
  rcases lt_or_eq_of_le hz with hneg | rfl
  · have hne : (0 : ℝ) ≠ z := ne_of_gt hneg
    have hd : ContDiffOn ℝ (n + 1) Real.exp (uIcc 0 z) := Real.contDiff_exp.contDiffOn
    obtain ⟨w, hw, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (n := n) hne hd
    have hwle : w ≤ 0 := by
      rw [uIoo_of_ge hz] at hw
      exact hw.2.le
    have hpoly : taylorWithinEval Real.exp n (uIcc 0 z) 0 z =
        ∑ k ∈ Finset.range (n+1), z^k / (k.factorial : ℝ) := by
      rw [taylor_within_apply]
      apply Finset.sum_congr rfl
      intro k _
      have hk : iteratedDerivWithin k Real.exp (uIcc 0 z) 0 = Real.exp 0 := by
        rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc hne)
           Real.contDiff_exp.contDiffAt left_mem_uIcc, iterExp]
      simp only [hk, Real.exp_zero, sub_zero, smul_eq_mul, mul_one, div_eq_mul_inv]
      exact mul_comm _ _
    rw [← hpoly, he, iterExp, sub_zero, abs_div, abs_mul, abs_pow,
      abs_of_pos (Real.exp_pos w), abs_of_nonneg (by positivity : (0:ℝ) ≤ (n+1).factorial)]
    apply div_le_div_of_nonneg_right _ (by positivity)
    simpa only [one_mul] using mul_le_mul_of_nonneg_right
      (Real.exp_le_one_iff.mpr hwle) (pow_nonneg (abs_nonneg z) (n+1))
  · have hsum : (∑ k ∈ Finset.range (n+1), (0:ℝ)^k / (k.factorial : ℝ)) = 1 := by
      rw [Finset.sum_eq_single 0]
      · norm_num
      · intro k _ hk
        simp [zero_pow hk]
      · intro h
        exact (h (by simp)).elim
    rw [hsum, Real.exp_zero, sub_self, abs_zero]
    positivity

end YuruPhys.Classical.DivergentPartition.Remainder

namespace YuruPhys.Classical.DivergentPartition.Remainder

open MeasureTheory
open YuruPhys.Classical.DivergentPartition

theorem quartic_pointwise (n : ℕ) (g x : ℝ) (hg : 0 ≤ g) :
    |boltzmann g x - finiteWeight (n+1) g x| ≤
      (g^(n+1) / (4^(n+1) * ((n+1).factorial : ℝ))) *
        (x^(4*(n+1)) * gaussianWeight x) := by
  let q : ℝ := g * x^4 / 4
  have hq : 0 ≤ q := by dsimp [q]; positivity
  have hG : 0 < gaussianWeight x := Real.exp_pos _
  have hb : boltzmann g x = gaussianWeight x * Real.exp (-q) := by
    unfold boltzmann gaussianWeight q
    rw [← Real.exp_add]
    congr 1
  have hw : finiteWeight (n+1) g x =
      gaussianWeight x * ∑ k ∈ Finset.range (n+1), (-q)^k / (k.factorial : ℝ) := by
    unfold finiteWeight
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    have hp : x^(2*(2*k)) = (x^4)^k := by
      rw [← pow_mul]
      congr 1
      omega
    unfold weightedTerm q
    rw [hp, show -(g * x^4 / 4) = (-1 : ℝ) * (g * x^4) / 4 by ring,
      div_pow, mul_pow, mul_pow]
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring
  rw [hb, hw, ← mul_sub, abs_mul, abs_of_pos hG]
  calc
    _ ≤ gaussianWeight x * (|-q|^(n+1) / ((n+1).factorial : ℝ)) :=
      mul_le_mul_of_nonneg_left (taylor_bound n (-q) (neg_nonpos.mpr hq)) hG.le
    _ = _ := by
      rw [abs_neg, abs_of_nonneg hq]
      dsimp [q]
      rw [div_pow, mul_pow, ← pow_mul]
      ring

theorem quartic_integrated_remainder (n : ℕ) (g : ℝ) (hg : 0 ≤ g) :
    Integrable (fun x : ℝ => |boltzmann g x - finiteWeight (n+1) g x|) ∧
    (∫ x : ℝ, |boltzmann g x - finiteWeight (n+1) g x|) ≤
      (g^(n+1) / (4^(n+1) * ((n+1).factorial : ℝ))) *
        ∫ x : ℝ, x^(4*(n+1)) * gaussianWeight x := by
  have hi : Integrable (fun x : ℝ => x^(4*(n+1)) * gaussianWeight x) := by
    have hnonneg : (0:ℝ) ≤ ((4*(n+1):ℕ):ℝ) := by positivity
    have h := integrable_rpow_mul_exp_neg_mul_sq (b := (1/2:ℝ)) (by norm_num)
      (s := ((4*(n+1):ℕ):ℝ)) (by linarith)
    convert h using 1
    funext x
    rw [Real.rpow_natCast]
    unfold gaussianWeight
    congr 2
    ring
  have hu := hi.const_mul (g^(n+1) / (4^(n+1) * ((n+1).factorial : ℝ)))
  have hmeas : AEStronglyMeasurable
      (fun x : ℝ => |boltzmann g x - finiteWeight (n+1) g x|) := by
    unfold boltzmann finiteWeight weightedTerm gaussianWeight
    fun_prop
  have hl : Integrable (fun x : ℝ => |boltzmann g x - finiteWeight (n+1) g x|) :=
    hu.mono' hmeas (ae_of_all _ fun x => by
      simpa only [Real.norm_eq_abs, abs_abs] using quartic_pointwise n g x hg)
  refine ⟨hl, ?_⟩
  simpa only [integral_const_mul] using integral_mono hl hu (fun x => quartic_pointwise n g x hg)

end YuruPhys.Classical.DivergentPartition.Remainder

open MeasureTheory Set

namespace YuruPhys.Classical.DivergentPartition.Remainder

open YuruPhys.Classical.DivergentPartition

private theorem evenMoment_integrable (j : ℕ) :
    Integrable (fun x : ℝ => x ^ (2*j) * gaussianWeight x) := by
  have hnonneg : (0:ℝ) ≤ ((2*j:ℕ):ℝ) := by positivity
  have h := integrable_rpow_mul_exp_neg_mul_sq (b := (1/2:ℝ)) (by norm_num)
    (s := ((2*j:ℕ):ℝ)) (by linarith)
  convert h using 1
  funext x
  rw [Real.rpow_natCast]
  unfold gaussianWeight
  congr 2
  ring

theorem gaussianNormalization_pos : 0 < Z0 := by
  unfold Z0
  have h : gaussianWeight = (fun x : ℝ => Real.exp (-(1/2:ℝ) * x^2)) := by
    funext x
    unfold gaussianWeight
    congr 1
    ring
  rw [h, integral_gaussian]
  positivity

theorem actualMoment_zero : gaussianMoment 0 = 1 := by
  unfold gaussianMoment
  simp only [mul_zero, pow_zero, one_mul]
  change Z0 / Z0 = 1
  exact div_self (ne_of_gt gaussianNormalization_pos)

private theorem evenMoment_formula (j : ℕ) :
    (∫ x : ℝ, x^(2*j) * gaussianWeight x) =
      (1/2:ℝ) ^ (-((2*(j:ℝ)+1)/2)) * Real.Gamma ((2*(j:ℝ)+1)/2) := by
  let f : ℝ → ℝ := fun x => x^(2*j) * gaussianWeight x
  have hf : Integrable f := evenMoment_integrable j
  have hneg : (∫ x in Iic (0:ℝ), f x) = ∫ x in Ioi (0:ℝ), f x := by
    calc
      _ = ∫ x in Ioi (0:ℝ), f (-x) := by
        simpa using (integral_comp_neg_Ioi 0 f).symm
      _ = _ := by
        apply setIntegral_congr_fun measurableSet_Ioi
        intro x _
        dsimp [f, gaussianWeight]
        rw [pow_mul, pow_mul, neg_sq]
  have hnonneg : (0:ℝ) ≤ ((2*j:ℕ):ℝ) := by positivity
  have hhalf :
      (∫ x in Ioi (0:ℝ), f x) =
        (1/2:ℝ) ^ (-((2*(j:ℝ)+1)/2)) * (1/2) * Real.Gamma ((2*(j:ℝ)+1)/2) := by
    have h := integral_rpow_mul_exp_neg_mul_rpow
      (p := (2:ℝ)) (q := ((2*j:ℕ):ℝ)) (b := (1/2:ℝ))
      (by norm_num) (by linarith) (by norm_num)
    convert h using 2
    · funext x
      dsimp [f, gaussianWeight]
      rw [Real.rpow_natCast, show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, Real.rpow_natCast]
      congr 2
      ring
    all_goals push_cast <;> ring
  change (∫ x, f x) = _
  rw [← integral_add_compl (s := Ioi (0:ℝ)) measurableSet_Ioi hf, compl_Ioi, hneg, hhalf]
  ring

theorem actualMoment_succ (j : ℕ) :
    gaussianMoment (j+1) = (2*(j:ℝ)+1) * gaussianMoment j := by
  unfold gaussianMoment
  rw [evenMoment_formula, evenMoment_formula]
  have harg : (2*((j+1:ℕ):ℝ)+1)/2 = (2*(j:ℝ)+1)/2 + 1 := by
    push_cast
    ring
  rw [harg, neg_add, Real.rpow_add (by norm_num : (0:ℝ) < 1/2),
    Real.rpow_neg_one,
    Real.Gamma_add_one (by positivity)]
  norm_num <;> ring


private theorem physical_weight_integrable (g : ℝ) (hg : 0 ≤ g) :
    Integrable (boltzmann g) := by
  have hg0 : Integrable gaussianWeight := by
    simpa using evenMoment_integrable 0
  apply hg0.mono'
  · unfold boltzmann
    fun_prop
  · apply ae_of_all
    intro x
    unfold boltzmann gaussianWeight
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    apply Real.exp_le_exp.mpr
    have h : 0 ≤ g * x^4 / 4 := by positivity
    linarith

/-- Bound for the actual normalized partition and the repository's formal
coefficients, with no Gaussian recurrence or integrability assumed. -/
theorem observed_partition_bound (n : ℕ) (g : ℝ) (hg : 0 ≤ g) :
    |normalizedPartition g - partialSum (n+1) g| ≤
      (gaussianMoment (2*(n+1)) / (4^(n+1) * ((n+1).factorial : ℝ))) *
        |g|^(n+1) := by
  let C : ℝ := gaussianMoment (2*(n+1)) / (4^(n+1) * ((n+1).factorial : ℝ))
  have hrel :
    (g^(n+1) / (4^(n+1) * ((n+1).factorial : ℝ))) *
      (∫ x : ℝ, x^(4*(n+1)) * gaussianWeight x) =
      Z0 * (C * |g|^(n+1)) := by
    have hz : Z0 ≠ 0 := ne_of_gt gaussianNormalization_pos
    have h4 : (4:ℝ)^(n+1) ≠ 0 := by positivity
    have hfac : ((n+1).factorial : ℝ) ≠ 0 := by positivity
    dsimp [C, gaussianMoment]
    rw [abs_of_nonneg hg, show 2*(2*(n+1)) = 4*(n+1) by omega]
    field_simp <;> ring
  apply finiteApproximation (n+1) g C actualMoment_zero actualMoment_succ
    gaussianNormalization_pos (physical_weight_integrable g hg)
  · intro k _
    unfold weightedTerm
    exact (evenMoment_integrable (2*k)).const_mul _
  · exact (quartic_integrated_remainder n g hg).2.trans_eq hrel

end YuruPhys.Classical.DivergentPartition.Remainder
