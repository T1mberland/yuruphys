import YuruPhys
import Mathlib.Tactic.NormNum

open YuruPhys.Classical.Impulse

namespace YuruPhys.Tests.Impulse

-- A real time cannot be used as a distribution's test function.
example (t0 : ℝ) : True := by
  fail_if_success have bad : ℝ := delta t0 t0
  trivial

-- Ordinary multiplication/squaring of distributions is not available.
example (t0 : ℝ) : True := by
  fail_if_success have bad : TimeDistribution := delta t0 * delta t0
  fail_if_success have bad : TimeDistribution := delta t0 ^ (2 : ℕ)
  trivial

-- Division by an ordinary time-dependent function is not a distribution rule.
example (t0 : ℝ) : True := by
  fail_if_success have bad : TimeDistribution := delta t0 / (fun t : ℝ => t - t0)
  trivial

-- The zero-mass case cannot justify solving the jump equation by division.
example : (0 : ℝ) * (1 - 0) = 0 ∧ (1 : ℝ) ≠ 0 + 0 / 0 := by norm_num

-- A sign error gives a false velocity jump for a nonzero impulse.
example : ¬ ((2 : ℝ) * (3 - 1) = -4) := by norm_num

-- Exact endpoint-energy calculation in a concrete example.
example : kineticEnergy 2 3 - kineticEnergy 2 1 = (4 : ℝ) * (3 + 1) / 2 := by
  apply energyChangeOfJump
  norm_num

-- An incorrectly reversed energy sign is not a valid rule.
example : kineticEnergy 2 3 - kineticEnergy 2 1 ≠ -(4 : ℝ) * (3 + 1) / 2 := by
  norm_num [kineticEnergy]

end YuruPhys.Tests.Impulse
