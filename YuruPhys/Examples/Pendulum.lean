import YuruPhys.Perturbation.EqMod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum

/-!
# Small-angle pendulum

Two distinct checks: formal precision bookkeeping in a polynomial ring,
and actual real residual bounds using Mathlib's sine inequality.
Neither proves that a nonlinear pendulum trajectory is close to a
particular linear solution, nor that its nonlinear period is exact.
-/

open Polynomial Filter
open YuruPhys.Perturbation

namespace YuruPhys.Classical.Pendulum

section Formal

variable {R : Type*} [CommRing R]

/-- Take theta = X*q. The sin Taylor rule and the time-acceleration
scaling are explicit premises; the equation is valid to third order.
Canceling X leaves only second-order precision. -/
theorem formalLinearized (c : R) (q qDD sinTheta thetaDD : R[X])
    (taylor : EqMod 3 sinTheta (X * q))
    (acceleration : thetaDD = X * qDD)
    (equation : EqMod 3 (thetaDD + C c * sinTheta) 0) :
    EqMod 2 (qDD + C c * q) 0 := by
  have h : EqMod 3 (thetaDD + C c * sinTheta)
      (X * qDD + C c * (X * q)) :=
    EqMod.add (EqMod.ofEq 3 acceleration)
      (EqMod.mul (EqMod.refl 3 (C c)) taylor)
  have factor : X * qDD + C c * (X * q) = X * (qDD + C c * q) := by
    ring
  rw [factor] at h
  have scaled := EqMod.trans (EqMod.symm h) equation
  apply EqMod.cancelX (n := 2)
  simpa only [mul_zero] using scaled

/-- The zeroth coefficients obey the linearized equation, not the full
nonlinear real trajectory. Interpret qDD coefficientwise in time. -/
theorem formalLeading (c : R) (q qDD sinTheta thetaDD : R[X])
    (taylor : EqMod 3 sinTheta (X * q))
    (acceleration : thetaDD = X * qDD)
    (equation : EqMod 3 (thetaDD + C c * sinTheta) 0) :
    qDD.coeff 0 + c * q.coeff 0 = 0 := by
  have h := formalLinearized c q qDD sinTheta thetaDD taylor acceleration equation
  simpa using EqMod.coeff_eq (k := 0) h (by decide : 0 < 2)

end Formal

/-- Exact scaling of the velocity/acceleration derivatives by a
time-independent epsilon. The two derivative statements are explicit. -/
theorem scaledTimeDerivatives (e : ℝ) (q v a : ℝ → ℝ)
    (velocity : ∀ t : ℝ, HasDerivAt q (v t) t)
    (acceleration : ∀ t : ℝ, HasDerivAt v (a t) t) :
    (∀ t : ℝ, HasDerivAt (fun s => e * q s) (e * v t) t) ∧
    (∀ t : ℝ, HasDerivAt (fun s => e * v s) (e * a t) t) :=
  ⟨fun t => (velocity t).const_mul e,
   fun t => (acceleration t).const_mul e⟩

/-- A generic *conditional* pointwise Taylor bound. Real division requires
epsilon nonzero and multiplication of inequalities requires c nonnegative. -/
theorem residualOfBound (e q qDD c B : ℝ)
    (nonzero : e ≠ 0) (nonnegative : 0 ≤ c)
    (equation : e * qDD + c * Real.sin (e * q) = 0)
    (taylorBound : |e * q - Real.sin (e * q)| ≤ B * |e| ^ 3) :
    |qDD + c * q| ≤ c * B * |e| ^ 2 := by
  have scaled : e * (qDD + c * q) = c * (e * q - Real.sin (e * q)) := by
    calc
      e * (qDD + c * q) =
          (e * qDD + c * Real.sin (e * q)) +
            c * (e * q - Real.sin (e * q)) := by ring
      _ = c * (e * q - Real.sin (e * q)) := by rw [equation, zero_add]
  have bound : |e| * |qDD + c * q| ≤ |e| * (c * B * |e| ^ 2) := by
    calc
      |e| * |qDD + c * q| = |e * (qDD + c * q)| := (abs_mul _ _).symm
      _ = c * |e * q - Real.sin (e * q)| := by
        rw [scaled, abs_mul, abs_of_nonneg nonnegative]
      _ ≤ c * (B * |e| ^ 3) := mul_le_mul_of_nonneg_left taylorBound nonnegative
      _ = |e| * (c * B * |e| ^ 2) := by ring
  exact le_of_mul_le_mul_left bound (abs_pos.mpr nonzero)

/-- The sine approximation is available as a proved bound in Mathlib.
It need not be assumed as a physical axiom. -/
theorem sinTaylorBound (e q : ℝ) :
    |e * q - Real.sin (e * q)| ≤ (|q| ^ 3 / 6) * |e| ^ 3 := by
  calc
    |e * q - Real.sin (e * q)| ≤ |e * q| ^ 3 / 6 :=
      Real.abs_sub_sin_le _
    _ = (|q| ^ 3 / 6) * |e| ^ 3 := by rw [abs_mul, mul_pow] <;> ring

/-- A single uniform amplitude bound Q suffices for the actual residual
estimate. The exact scaled nonlinear equation remains a premise. -/
theorem residualBounded (e q qDD c Q : ℝ)
    (nonzero : e ≠ 0) (nonnegative : 0 ≤ c)
    (amplitudeBound : |q| ≤ Q)
    (equation : e * qDD + c * Real.sin (e * q) = 0) :
    |qDD + c * q| ≤ c * (Q ^ 3 / 6) * |e| ^ 2 := by
  have hcube := pow_le_pow_left₀ (abs_nonneg q) amplitudeBound 3
  have hTaylor : |e * q - Real.sin (e * q)| ≤ (Q ^ 3 / 6) * |e| ^ 3 := by
    calc
      _ ≤ (|q| ^ 3 / 6) * |e| ^ 3 := sinTaylorBound e q
      _ ≤ (Q ^ 3 / 6) * |e| ^ 3 :=
        mul_le_mul_of_nonneg_right
          (div_le_div_of_nonneg_right hcube (by norm_num : (0 : ℝ) ≤ 6))
          (pow_nonneg (abs_nonneg e) 3)
  exact residualOfBound e q qDD c (Q ^ 3 / 6) nonzero nonnegative equation hTaylor

/-- Genuine asymptotic big-O, with one amplitude bound in the chosen filter.
The intended small-angle filter is the punctured neighborhood of zero.
For uniformity over time, the premises must also hold uniformly in time.
No solution-stability or convergence estimate is inferred. -/
theorem residualBigO (l : Filter ℝ) (q qDD : ℝ → ℝ) (c Q : ℝ)
    (nonnegative : 0 ≤ c)
    (family : ∀ᶠ e in l, e ≠ 0 ∧ |q e| ≤ Q ∧
      e * qDD e + c * Real.sin (e * q e) = 0) :
    Asymptotics.IsBigO l (fun e => qDD e + c * q e) (fun e => e ^ 2) := by
  refine Asymptotics.isBigO_iff.mpr ⟨c * (Q ^ 3 / 6), ?_⟩
  filter_upwards [family] with e h
  rcases h with ⟨hne, hq, heq⟩
  simpa only [Real.norm_eq_abs, abs_pow] using
    residualBounded e (q e) (qDD e) c Q hne nonnegative hq heq

/-- The positive frequency parameter of the *leading linear* equation.
This is not a period theorem for a finite-amplitude nonlinear pendulum. -/
theorem linearFrequency (g L : ℝ) (gravity : 0 < g) (length : 0 < L) :
    0 < Real.sqrt (g / L) ∧ Real.sqrt (g / L) ^ 2 = g / L :=
  ⟨Real.sqrt_pos.2 (div_pos gravity length),
   Real.sq_sqrt (le_of_lt (div_pos gravity length))⟩

/-- A small-angle approximation must not be promoted to an exact identity. -/
theorem sine_not_identity : Real.sin 1 ≠ (1 : ℝ) :=
  ne_of_lt (Real.sin_lt (by norm_num : (0 : ℝ) < 1))

end YuruPhys.Classical.Pendulum
