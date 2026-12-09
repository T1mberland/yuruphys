import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

namespace RCThermalNoiseD10

noncomputable def initialFactor (x : ℝ) : ℝ := ((1 - Real.exp (-x)) / x)^2

/-- Short windows retain an order-one fraction of the initial variance. -/
theorem initialFactor_lower (x : ℝ) (hx : 0 < x) (hx1 : x ≤ 1) :
    1/4 ≤ initialFactor x := by
  have he : 1 + x ≤ Real.exp x := by
    simpa [add_comm] using Real.add_one_le_exp x
  have hm : 0 ≤ 1 - x/2 := by linarith
  have hpoly : 1 ≤ (1 - x/2)*(1 + x) := by
    nlinarith [mul_nonneg hx.le (sub_nonneg.mpr hx1)]
  have hneg : Real.exp (-x) ≤ 1 - x/2 := by
    rw [Real.exp_neg, ← one_div]
    exact (div_le_iff₀ (Real.exp_pos x)).2
      (hpoly.trans (mul_le_mul_of_nonneg_left he hm))
  have hratio : 1/2 ≤ (1 - Real.exp (-x)) / x := by
    apply (le_div_iff₀ hx).2
    linarith
  unfold initialFactor
  nlinarith [mul_nonneg (sub_nonneg.mpr hratio)
    (show 0 ≤ (1 - Real.exp (-x)) / x + 1/2 by linarith)]

/-- The nonnegative driven part can have any form. If the model also carries
positive initial variance, no finite linear bound holds on any short window. -/
theorem no_short_window_linear_bound (driven : ℝ → ℝ)
    (hdrive : ∀ x, 0 < x → 0 ≤ driven x)
    (a C e : ℝ) (ha : 0 < a) (he : 0 < e) :
    ∃ x : ℝ, 0 < x ∧ x < e ∧ C*x < driven x + a*initialFactor x := by
  let B : ℝ := |C| + 1
  have hB : 0 < B := by dsimp [B]; positivity
  let x : ℝ := min (min 1 (e/2)) (a/(8*B))
  have hx : 0 < x := by dsimp [x]; positivity
  have hx1 : x ≤ 1 := (min_le_left _ _).trans (min_le_left _ _)
  have hxe : x ≤ e/2 := (min_le_left _ _).trans (min_le_right _ _)
  have hxa : x ≤ a/(8*B) := min_le_right _ _
  have hCx : C*x ≤ B*x := by
    apply mul_le_mul_of_nonneg_right _ hx.le
    dsimp [B]
    linarith [le_abs_self C]
  have hBx : B*x ≤ a/8 := by
    have hh := (le_div_iff₀ (by positivity : 0 < 8*B)).1 hxa
    nlinarith
  have hlo : a*(1/4) ≤ a*initialFactor x :=
    mul_le_mul_of_nonneg_left (initialFactor_lower x hx hx1) ha.le
  exact ⟨x, hx, by linarith, by linarith [hCx, hBx, hlo, hdrive x hx]⟩

end RCThermalNoiseD10

#print axioms RCThermalNoiseD10.no_short_window_linear_bound
