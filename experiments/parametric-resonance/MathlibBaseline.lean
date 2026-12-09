import Mathlib

namespace HoldoutMathieu

/-- Compare the two nominal edges with the true ones, assuming analytic bounds. -/
theorem nominal_edges (q lower upper : ℝ) (hq : 0 < q) (hq1 : q ≤ 1)
    (hlo : |lower - (1 - q - q ^ 2 / 8)| ≤ q ^ 2 / 16)
    (hhi : |upper - (1 + q - q ^ 2 / 8)| ≤ q ^ 2 / 16) :
    lower < 1 - q ∧ (1 - q < upper ∧ upper < 1 + q) := by
  have hlo' := (abs_le.mp hlo).2
  have hhiL := (abs_le.mp hhi).1
  have hhiR := (abs_le.mp hhi).2
  have hq2 : 0 < q ^ 2 := pow_pos hq 2
  have hqsmall : q ^ 2 ≤ q := by
    have hprod := mul_nonneg hq.le (sub_nonneg.mpr hq1)
    nlinarith only [hprod]
  constructor
  · linarith only [hlo', hq2]
  constructor
  · linarith only [hhiL, hqsmall, hq]
  · linarith only [hhiR, hq2]

end HoldoutMathieu
