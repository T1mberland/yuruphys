import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

namespace LaserFlashD09

/-- For r = exp (-1 / τ), bounds the positive remainder after the two
nearest images have been grouped, conditional on the image-series model. -/
theorem image_tail (r : ℝ) (hr : 0 ≤ r) (hr1 : r < 1) :
    Summable (fun k : ℕ => r ^ ((k + 1) * (k + 2))) ∧
    (∑' k : ℕ, r ^ ((k + 1) * (k + 2))) ≤ r^2 / (1 - r^2) := by
  have hp (k : ℕ) : r ^ k ≤ 1 := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ]
      calc
        r^k * r ≤ r^k * 1 := mul_le_mul_of_nonneg_left hr1.le (pow_nonneg hr _)
        _ ≤ 1 := by simpa only [mul_one] using ih
  have hdom (k : ℕ) : r ^ ((k + 1) * (k + 2)) ≤ r^2 * (r^2)^k := by
    rw [show (k+1)*(k+2) = 2*(k+1)+(k+1)*k by ring, pow_add, pow_mul r 2, pow_succ]
    calc
      (r^2)^k * r^2 * r^((k+1)*k) ≤ (r^2)^k * r^2 * 1 :=
        mul_le_mul_of_nonneg_left (hp _) (by positivity)
      _ = r^2 * (r^2)^k := by ring
  have hlt : |r^2| < 1 := by
    rw [abs_of_nonneg (sq_nonneg r)]
    nlinarith [mul_nonneg hr (sub_nonneg.mpr hr1.le)]
  have hs := summable_geometric_of_abs_lt_one hlt
  have hg : Summable (fun k : ℕ => r^2 * (r^2)^k) := hs.mul_left _
  have ht : Summable (fun k : ℕ => r ^ ((k + 1) * (k + 2))) :=
    Summable.of_nonneg_of_le (fun _ => pow_nonneg hr _) hdom hg
  refine ⟨ht, ?_⟩
  calc
    _ ≤ ∑' k : ℕ, r^2 * (r^2)^k := Summable.tsum_le_tsum hdom ht hg
    _ = _ := by
      rw [hs.tsum_mul_left]
      rw [tsum_geometric_of_abs_lt_one hlt, div_eq_mul_inv]

end LaserFlashD09

#print axioms LaserFlashD09.image_tail
