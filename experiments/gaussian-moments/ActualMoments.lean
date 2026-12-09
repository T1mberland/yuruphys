import YuruPhys
import Mathlib.MeasureTheory.Integral.Gamma

open MeasureTheory Set

namespace YuruPhys.Classical.DivergentPartition.Remainder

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
      Real.rpow (1/2) (-((2*(j:ℝ)+1)/2)) * Real.Gamma ((2*(j:ℝ)+1)/2) := by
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
        rw [show (2*j:ℕ) = j*2 by omega, pow_mul, pow_mul, neg_sq, neg_sq]
  have hnonneg : (0:ℝ) ≤ ((2*j:ℕ):ℝ) := by positivity
  have hhalf :
      (∫ x in Ioi (0:ℝ), f x) =
        Real.rpow (1/2) (-((2*(j:ℝ)+1)/2)) * (1/2) * Real.Gamma ((2*(j:ℝ)+1)/2) := by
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
    Real.rpow_neg (by norm_num : (0:ℝ) ≤ 1/2), Real.rpow_one,
    Real.Gamma_add_one (by positivity)]
  norm_num
  ring

end YuruPhys.Classical.DivergentPartition.Remainder
