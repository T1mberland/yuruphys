import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

namespace HoldoutDuffing

noncomputable def residual (a b c τ : ℝ) : ℝ :=
  -(c * a) * Real.cos τ - 8 * b * Real.cos (3 * τ) + (a * Real.cos τ)^3

theorem cos_cube (τ : ℝ) :
    4 * (Real.cos τ)^3 = Real.cos (3 * τ) + 3 * Real.cos τ := by
  rw [Real.cos_three_mul]
  ring

theorem cancellation (a τ : ℝ) :
    residual a (a^3 / 32) (3 * a^2 / 4) τ = 0 := by
  unfold residual
  have h := cos_cube τ
  rw [show Real.cos (3 * τ) = 4 * (Real.cos τ)^3 - 3 * Real.cos τ by linarith]
  ring

theorem cancellation_iff (a b c : ℝ) (ha : a ≠ 0) :
    (∀ τ, residual a b c τ = 0) ↔ b = a^3 / 32 ∧ c = 3 * a^2 / 4 := by
  constructor
  · intro h
    have h₀ := h 0
    have h₁ := h (Real.pi / 3)
    have harg : (3 : ℝ) * (Real.pi / 3) = Real.pi := by ring
    simp [residual] at h₀
    rw [residual, harg, Real.cos_pi, Real.cos_pi_div_three] at h₁
    have hb : b = a^3 / 32 := by nlinarith only [h₀, h₁]
    have hc : a * (c - 3 * a^2 / 4) = 0 := by nlinarith only [h₀, hb]
    exact ⟨hb, sub_eq_zero.mp ((mul_eq_zero.mp hc).resolve_left ha)⟩
  · rintro ⟨rfl, rfl⟩ τ
    exact cancellation a τ

theorem fixed_frequency_fails (a b : ℝ) (ha : a ≠ 0) :
    ¬ (∀ τ, residual a b 0 τ = 0) := by
  intro h
  have hc := ((cancellation_iff a b 0 ha).mp h).2
  nlinarith [sq_pos_of_ne_zero ha]

end HoldoutDuffing
