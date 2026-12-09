import YuruPhys.Examples.ComptonSteps
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

namespace HoldoutDuffing

noncomputable def residual (a b c τ : ℝ) : ℝ :=
  -(c * a) * Real.cos τ - 8 * b * Real.cos (3 * τ) + (a * Real.cos τ)^3

theorem cos_cube (τ : ℝ) :
    4 * (Real.cos τ)^3 = Real.cos (3 * τ) + 3 * Real.cos τ := by
  rw [show (3 : ℝ) * τ = (τ + τ) + τ by ring,
    Real.cos_add, Real.cos_add, Real.sin_add]
  ring

theorem cancellation (a τ : ℝ) :
    residual a (a^3 / 32) (3 * a^2 / 4) τ = 0 := by
  unfold residual
  have h := cos_cube τ
  rw [show Real.cos (3 * τ) = 4 * (Real.cos τ)^3 - 3 * Real.cos τ by linarith]
  ring

end HoldoutDuffing
