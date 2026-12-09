import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic
import YuruPhys.Reporting.Ledger

namespace ResonatorD11

noncomputable def startup (g s w d : ℝ) : ℝ :=
  1 - Real.exp (-s) * (Real.cos d - g/w * Real.sin d)

def StartupScope (readout : ℝ → ℝ → ℝ → ℝ → ℝ) : Prop :=
  ∀ g s w d : ℝ, 0 ≤ g → 0 ≤ s → 1/2 ≤ w → 0 ≤ d → d ≤ g*s →
    |readout g s w d - (1 - Real.exp (-s))| ≤
      Real.exp (-s) * (g^2*(s^2/2+2*s))

private theorem cos_defect_le (d : ℝ) :
    |1 - Real.cos d| ≤ d^2/2 := by
  rw [abs_of_nonneg (sub_nonneg.mpr (Real.cos_le_one d))]
  have hd : Real.cos d = 2 * Real.cos (d/2)^2 - 1 := by
    conv_lhs => rw [show d = 2*(d/2) by ring]
    exact Real.cos_two_mul _
  have hs : Real.sin (d/2)^2 ≤ (d/2)^2 := sq_le_sq.mpr Real.abs_sin_le_abs
  nlinarith [Real.sin_sq_add_cos_sq (d/2)]

/-- Conditional on the explicit stroboscopic readout formula. -/
theorem startup_scope : StartupScope startup := by
  intro g s w d hg hs hw hd hds
  have hw' : 0 < w := by linarith
  have hq : 0 ≤ g/w := div_nonneg hg hw'.le
  have hq2 : g/w ≤ 2*g := by
    apply (div_le_iff₀ hw').2
    nlinarith [mul_nonneg hg (sub_nonneg.mpr hw)]
  have hsine : |Real.sin d| ≤ d := by
    simpa only [abs_of_nonneg hd] using (Real.abs_sin_le_abs (x := d))
  have hdsq : d^2 ≤ (g*s)^2 := by
    apply sq_le_sq.mpr
    rw [abs_of_nonneg hd, abs_of_nonneg (mul_nonneg hg hs)]
    exact hds
  have hterm : (g/w)*d ≤ (2*g)*(g*s) :=
    (mul_le_mul_of_nonneg_right hq2 hd).trans
      (mul_le_mul_of_nonneg_left hds (by positivity))
  have hh : |1 - Real.cos d + g/w*Real.sin d| ≤ g^2*(s^2/2+2*s) := by
    have ht := abs_add_le (1-Real.cos d) (g/w*Real.sin d)
    rw [abs_mul, abs_of_nonneg hq] at ht
    have hb := cos_defect_le d
    have hc := mul_le_mul_of_nonneg_left hsine hq
    nlinarith
  unfold startup
  rw [show
    1 - Real.exp (-s) * (Real.cos d - g/w*Real.sin d) - (1-Real.exp (-s)) =
      Real.exp (-s)*(1-Real.cos d+g/w*Real.sin d) by ring,
    abs_mul, abs_of_pos (Real.exp_pos _)]
  exact mul_le_mul_of_nonneg_left hh (Real.exp_pos _).le

/-- The steady-state value 1 cannot substitute for the startup curve. -/
theorem steady_not_startup : ¬ StartupScope (fun _ _ _ _ => 1) := by
  intro h
  have hb := h (1/4) 0 1 0 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  norm_num [Real.exp_zero] at hb

/-- Same statement, unfolded as explicit binders for reporting. -/
theorem startup_scope_explicit (g s w d : ℝ) (hg : 0 ≤ g) (hs : 0 ≤ s)
    (hw : 1/2 ≤ w) (hd : 0 ≤ d) (hds : d ≤ g*s) :
    |startup g s w d - (1 - Real.exp (-s))| ≤
      Real.exp (-s) * (g^2*(s^2/2+2*s)) :=
  startup_scope g s w d hg hs hw hd hds

-- Earn the claim by ordinary Lean's type check in both presentations.
example : StartupScope startup := startup_scope_explicit

def WrappedNegative : Prop := ¬ StartupScope (fun _ _ _ _ => 1)
theorem wrapped_negative : WrappedNegative := steady_not_startup

end ResonatorD11

#print axioms ResonatorD11.startup_scope
#print axioms ResonatorD11.steady_not_startup
#phys_report ResonatorD11.startup_scope domain "positive damping startup; wrapped scope" source "experiments/resonator-startup-d11/REVIEW.md"
#phys_report ResonatorD11.startup_scope_explicit domain "positive damping startup; expanded scope" source "experiments/resonator-startup-d11/REVIEW.md"
#phys_report_unfold ResonatorD11.startup_scope via ResonatorD11.StartupScope domain "positive damping startup; opt-in unfolded scope" source "experiments/resonator-startup-d11/REVIEW.md"
#phys_report_unfold ResonatorD11.wrapped_negative via ResonatorD11.WrappedNegative domain "negative conclusion preservation test" source "experiments/resonator-startup-d11/REVIEW.md"

/-- error: requested outer definition ResonatorD11.StartupScope does not match theorem type
  ResonatorD11.WrappedNegative -/
#guard_msgs in
#phys_report_unfold ResonatorD11.wrapped_negative via ResonatorD11.StartupScope domain "" source ""
