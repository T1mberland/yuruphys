import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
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
