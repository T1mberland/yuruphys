import YuruPhys.Examples.ComptonSteps
import Mathlib.Tactic.NormNum

/-! Regression tests elaborated explicitly in CI. The final example explicitly
    demonstrates the limitation of a conditional proof, not a verified
    unconditional physical claim. -/

namespace YuruPhys.Tests

-- Positive test: a correct explicitly permitted equation.
example (x y : ℤ) (h : x = y) : x = y := by
  phys_step [h]

-- Wrong sign: a step must fail if the selected rule does not justify it.
example (x : ℤ) (h : x = 1) : x ≠ -1 := by
  intro wrong
  have hz : (1 : ℤ) = -1 := h.symm.trans wrong
  fail_if_success phys_step []
  norm_num at hz

-- In this deliberately contradictory context, the restricted tactic
-- must not automatically use an unrelated False premise. Ordinary Lean
-- can of course derive the goal from it when requested explicitly.
example (bad : False) : (0 : ℤ) = 1 := by
  fail_if_success phys_step []
  exact bad.elim

end YuruPhys.Tests
