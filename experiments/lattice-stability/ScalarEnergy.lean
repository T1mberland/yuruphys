import Mathlib

namespace LatticeStability

theorem euler_energy_step (x y λ : ℝ) :
    (x + λ * y)^2 + (y - λ * x)^2 = (1 + λ^2) * (x^2 + y^2) := by
  ring

theorem leapfrog_energy_step (x y λ : ℝ) :
    let z := (2 - λ^2) * y - x
    y^2 + z^2 - (2 - λ^2) * y * z = x^2 + y^2 - (2 - λ^2) * x * y := by
  dsimp
  ring

theorem leapfrog_half_cfl_coercive (x y : ℝ) :
    (x^2 + y^2) / 2 ≤ x^2 + y^2 - x*y := by
  nlinarith only [sq_nonneg (x-y)]

end LatticeStability
