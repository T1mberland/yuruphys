import YuruPhys.Perturbation.EqMod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# One-dimensional mass-spring continuum limit

Separate the finite formal Taylor calculation from real, pointwise
remainder bounds. The sampled lattice equation and Taylor rules remain
named premises. A residual tending to zero is not a convergence theorem
for lattice solutions. The last example shows why one cannot automatically
interchange limits with spatial differentiation.
-/

open Polynomial
open YuruPhys.Perturbation

namespace YuruPhys.Classical.Continuum

noncomputable section

/-- Third-order Taylor polynomials in the named lattice spacing X. -/
def plusTaylor (u ux uxx uxxx : ℝ) : ℝ[X] :=
  C u + X * C ux + X ^ 2 * C (uxx / 2) + X ^ 3 * C (uxxx / 6)

def minusTaylor (u ux uxx uxxx : ℝ) : ℝ[X] :=
  C u - X * C ux + X ^ 2 * C (uxx / 2) - X ^ 3 * C (uxxx / 6)

theorem taylorCancellation (u ux uxx uxxx : ℝ) :
    plusTaylor u ux uxx uxxx - 2 * C u + minusTaylor u ux uxx uxxx =
      X ^ 2 * C uxx := by
  have hh : (C (uxx / 2) : ℝ[X]) + C (uxx / 2) = C uxx := by
    rw [← map_add]
    congr 1 <;> ring
  calc
    _ = X ^ 2 * (C (uxx / 2) + C (uxx / 2)) := by
      unfold plusTaylor minusTaylor
      ring
    _ = X ^ 2 * C uxx := by rw [hh]

/-- The odd Taylor terms cancel; the fourth-order remainder is retained. -/
theorem centeredFormal (u ux uxx uxxx : ℝ) (up um : ℝ[X])
    (taylorPlus : EqMod 4 up (plusTaylor u ux uxx uxxx))
    (taylorMinus : EqMod 4 um (minusTaylor u ux uxx uxxx)) :
    EqMod 4 (up - 2 * C u + um) (X ^ 2 * C uxx) := by
  have h := EqMod.add
    (EqMod.add taylorPlus (EqMod.refl 4 (-(2 * C u)))) taylorMinus
  have hc : EqMod 4 (up - 2 * C u + um)
      (plusTaylor u ux uxx uxxx - 2 * C u + minusTaylor u ux uxx uxxx) := by
    simpa only [sub_eq_add_neg] using h
  rw [taylorCancellation] at hc
  exact hc

/-- In the formal lattice equation cleared of its spacing denominator,
cancel X twice. Fourth-order precision becomes second-order precision. -/
theorem formalWave (rho T u ux uxx uxxx : ℝ) (up um utt : ℝ[X])
    (taylorPlus : EqMod 4 up (plusTaylor u ux uxx uxxx))
    (taylorMinus : EqMod 4 um (minusTaylor u ux uxx uxxx))
    (lattice : EqMod 4 (X ^ 2 * (C rho * utt))
      (C T * (up - 2 * C u + um))) :
    EqMod 2 (C rho * utt) (C T * C uxx) := by
  have hc := centeredFormal u ux uxx uxxx up um taylorPlus taylorMinus
  have hmul := EqMod.mul (EqMod.refl 4 (C T)) hc
  have h := EqMod.trans lattice hmul
  have hl : X ^ 2 * (C rho * utt) = X * (X * (C rho * utt)) := by ring
  have hr : (C T : ℝ[X]) * (X ^ 2 * C uxx) = X * (X * (C T * C uxx)) := by ring
  rw [hl, hr] at h
  exact EqMod.cancelX (n := 2) (EqMod.cancelX (n := 3) h)

theorem formalLeading (rho T u ux uxx uxxx : ℝ) (up um utt : ℝ[X])
    (taylorPlus : EqMod 4 up (plusTaylor u ux uxx uxxx))
    (taylorMinus : EqMod 4 um (minusTaylor u ux uxx uxxx))
    (lattice : EqMod 4 (X ^ 2 * (C rho * utt))
      (C T * (up - 2 * C u + um))) :
    rho * utt.coeff 0 = T * uxx := by
  have h := formalWave rho T u ux uxx uxxx up um utt taylorPlus taylorMinus lattice
  simpa using EqMod.coeff_eq (k := 0) h (by decide : 0 < 2)

def centeredDifference (a up u um : ℝ) : ℝ :=
  (up - 2 * u + um) / a ^ 2

/-- Site mass rho*a and spring constant T/a yield exactly this scaling.
No continuum approximation has been taken yet. -/
theorem latticeScaling (a rho T up u um utt : ℝ)
    (spacingPositive : 0 < a)
    (lattice : (rho * a) * utt = (T / a) * (up - 2 * u + um)) :
    rho * utt = T * centeredDifference a up u um := by
  have ha : a ≠ 0 := ne_of_gt spacingPositive
  unfold centeredDifference
  rw [← mul_div_assoc]
  apply (eq_div_iff (pow_ne_zero 2 ha)).2
  calc
    rho * utt * a ^ 2 = ((rho * a) * utt) * a := by ring
    _ = ((T / a) * (up - 2 * u + um)) * a := by rw [lattice]
    _ = T * (up - 2 * u + um) := by field_simp [ha]

def plusValue (a u ux uxx uxxx : ℝ) : ℝ :=
  u + a * ux + a ^ 2 * uxx / 2 + a ^ 3 * uxxx / 6

def minusValue (a u ux uxx uxxx : ℝ) : ℝ :=
  u - a * ux + a ^ 2 * uxx / 2 - a ^ 3 * uxxx / 6

/-- A true real error bound, not a promotion of EqMod into analytic big-O.
Both signed Taylor remainder bounds are explicit assumptions. -/
theorem centeredError (a u ux uxx uxxx up um B : ℝ)
    (spacingPositive : 0 < a)
    (taylorPlus : |up - plusValue a u ux uxx uxxx| ≤ B * a ^ 4)
    (taylorMinus : |um - minusValue a u ux uxx uxxx| ≤ B * a ^ 4) :
    |centeredDifference a up u um - uxx| ≤ 2 * B * a ^ 2 := by
  have ha : a ≠ 0 := ne_of_gt spacingPositive
  have heq : centeredDifference a up u um - uxx =
      ((up - plusValue a u ux uxx uxxx) +
        (um - minusValue a u ux uxx uxxx)) / a ^ 2 := by
    unfold centeredDifference plusValue minusValue
    field_simp [ha] <;> ring
  have hnum : |(up - plusValue a u ux uxx uxxx) +
      (um - minusValue a u ux uxx uxxx)| ≤ 2 * B * a ^ 4 := by
    calc
      _ ≤ |up - plusValue a u ux uxx uxxx| +
          |um - minusValue a u ux uxx uxxx| := abs_add_le _ _
      _ ≤ B * a ^ 4 + B * a ^ 4 := add_le_add taylorPlus taylorMinus
      _ = 2 * B * a ^ 4 := by ring
  calc
    |centeredDifference a up u um - uxx| =
        |(up - plusValue a u ux uxx uxxx) +
          (um - minusValue a u ux uxx uxxx)| / a ^ 2 := by
      rw [heq, abs_div, abs_of_nonneg (sq_nonneg a)]
    _ ≤ (2 * B * a ^ 4) / a ^ 2 :=
      div_le_div_of_nonneg_right hnum (sq_nonneg a)
    _ = 2 * B * a ^ 2 := by field_simp [ha] <;> ring

/-- The lattice equation's residual in the wave PDE, at one sample. -/
theorem waveResidual (a rho T u ux uxx uxxx up um utt B : ℝ)
    (spacingPositive : 0 < a) (tensionNonnegative : 0 ≤ T)
    (taylorPlus : |up - plusValue a u ux uxx uxxx| ≤ B * a ^ 4)
    (taylorMinus : |um - minusValue a u ux uxx uxxx| ≤ B * a ^ 4)
    (lattice : (rho * a) * utt = (T / a) * (up - 2 * u + um)) :
    |rho * utt - T * uxx| ≤ 2 * T * B * a ^ 2 := by
  have hscale := latticeScaling a rho T up u um utt spacingPositive lattice
  have herr := centeredError a u ux uxx uxxx up um B spacingPositive taylorPlus taylorMinus
  calc
    |rho * utt - T * uxx| = T * |centeredDifference a up u um - uxx| := by
      rw [hscale, ← mul_sub, abs_mul, abs_of_nonneg tensionNonnegative]
    _ ≤ T * (2 * B * a ^ 2) := mul_le_mul_of_nonneg_left herr tensionNonnegative
    _ = 2 * T * B * a ^ 2 := by ring

/-- Interpret the previous estimate for a sampled smooth interpolant
U(time, position). Regularity premises make the derivative interpretation
explicit; the two quantitative Taylor remainder assumptions are still
needed. We do not prove them from C^3 regularity, nor claim convergence
of an arbitrary family of lattice trajectories. -/
theorem sampledWaveResidual (U : ℝ → ℝ → ℝ) (t x a rho T B : ℝ)
    (spacingPositive : 0 < a) (tensionNonnegative : 0 ≤ T)
    (spaceRegularity : ContDiff ℝ 3 (U t))
    (timeRegularity : ContDiff ℝ 2 (fun s => U s x))
    (taylorPlus : |U t (x + a) - plusValue a (U t x)
      (deriv (U t) x) (deriv (deriv (U t)) x)
      (deriv (deriv (deriv (U t))) x)| ≤ B * a ^ 4)
    (taylorMinus : |U t (x - a) - minusValue a (U t x)
      (deriv (U t) x) (deriv (deriv (U t)) x)
      (deriv (deriv (deriv (U t))) x)| ≤ B * a ^ 4)
    (lattice : (rho * a) * deriv (deriv (fun s => U s x)) t =
      (T / a) * (U t (x + a) - 2 * U t x + U t (x - a))) :
    |rho * deriv (deriv (fun s => U s x)) t -
      T * deriv (deriv (U t)) x| ≤ 2 * T * B * a ^ 2 :=
  waveResidual a rho T (U t x) (deriv (U t) x)
    (deriv (deriv (U t)) x) (deriv (deriv (deriv (U t))) x)
    (U t (x + a)) (U t (x - a)) (deriv (deriv (fun s => U s x)) t) B
    spacingPositive tensionNonnegative taylorPlus taylorMinus lattice

theorem waveSpeed (rho T : ℝ) (densityPositive : 0 < rho) (tensionPositive : 0 < T) :
    0 < Real.sqrt (T / rho) ∧ Real.sqrt (T / rho) ^ 2 = T / rho :=
  ⟨Real.sqrt_pos.2 (div_pos tensionPositive densityPositive),
    Real.sq_sqrt (le_of_lt (div_pos tensionPositive densityPositive))⟩

/-- A standard obstruction to exchanging differentiation with limits. -/
def oscillatory (a x : ℝ) : ℝ := a * Real.sin (x / a)

theorem oscillatoryBound (a x : ℝ) : |oscillatory a x| ≤ |a| := by
  unfold oscillatory
  rw [abs_mul]
  calc
    |a| * |Real.sin (x / a)| ≤ |a| * 1 :=
      mul_le_mul_of_nonneg_left (Real.abs_sin_le_one _) (abs_nonneg _)
    _ = |a| := by ring

/-- Uniform convergence in x as nonzero a tends to zero, expressed
directly by the epsilon-delta property. -/
theorem oscillatoryUniform :
    ∀ e : ℝ, 0 < e → ∃ d : ℝ, 0 < d ∧
      ∀ a : ℝ, 0 < |a| → |a| < d → ∀ x : ℝ, |oscillatory a x| < e := by
  intro e he
  refine ⟨e, he, ?_⟩
  intro a _ ha x
  exact lt_of_le_of_lt (oscillatoryBound a x) ha

theorem oscillatoryDerivative (a : ℝ) (nonzero : a ≠ 0) :
    deriv (oscillatory a) 0 = 1 := by
  have h := (((hasDerivAt_id' (0 : ℝ)).div_const a).sin).const_mul a
  have hval : a * (Real.cos (0 / a) * (1 / a)) = 1 := by
    simp [nonzero]
  rw [hval] at h
  exact h.deriv

/-- Arbitrarily small nonzero spacing gives a uniformly small function
but a derivative at zero that differs from the derivative of the limit.
This is a precise obstruction, not a convergence theorem for the chain. -/
theorem derivativeLimitCounterexample :
    (∀ e : ℝ, 0 < e → ∃ d : ℝ, 0 < d ∧
      ∀ a : ℝ, 0 < |a| → |a| < d → ∀ x : ℝ, |oscillatory a x| < e) ∧
    (∀ a : ℝ, a ≠ 0 → deriv (oscillatory a) 0 = 1) ∧
    deriv (fun _ : ℝ => (0 : ℝ)) 0 = 0 :=
  ⟨oscillatoryUniform, oscillatoryDerivative, by simp⟩

end
end YuruPhys.Classical.Continuum
