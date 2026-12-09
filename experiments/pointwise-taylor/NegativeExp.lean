import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

open Set
open scoped BigOperators

namespace NegativeExponentialRemainder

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

end NegativeExponentialRemainder
