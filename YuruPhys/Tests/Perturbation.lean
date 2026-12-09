import YuruPhys
import Mathlib.Tactic.NormNum

open Polynomial
open YuruPhys.Perturbation
open YuruPhys.Classical.Pendulum

namespace YuruPhys.Tests.Perturbation

-- Cubic remainders may be discarded at precision 3.
example : EqMod 3 ((X : ℤ[X]) ^ 3) 0 := ⟨1, by simp⟩

-- The same precision is not valid after division by X.
example : ¬ EqMod 3 ((X : ℤ[X]) ^ 2) 0 := by
  intro bad
  have h := EqMod.coeff_eq (k := 2) bad (by decide : 2 < 3)
  norm_num [Polynomial.coeff_X_pow] at h

-- Division by X does yield precision 2.
example : EqMod 2 ((X : ℤ[X]) ^ 2) 0 := ⟨1, by simp⟩

-- Substitution of a non-small expression is not generally allowed.
example : EqMod 1 (X : ℤ[X]) 0 := ⟨1, by simp⟩

example : ¬ EqMod 1 ((X : ℤ[X]).comp 1) ((0 : ℤ[X]).comp 1) := by
  intro bad
  have h := EqMod.coeff_eq (k := 0) bad (by decide : 0 < 1)
  norm_num at h

-- A concrete checked finite-order expansion using the reusable rules.
example : EqMod 3 ((1 + (X : ℤ[X])) ^ 2) (1 + 2 * X + X ^ 2) := by
  apply EqMod.ofEq
  ring

example : EqMod 2 ((1 + (X : ℤ[X])) ^ 2) (1 + 2 * X) := by
  refine ⟨1, ?_⟩
  ring

-- Applying the order-loss rule cannot silently produce a stronger claim.
example (p q : ℤ[X]) (h : EqMod 3 (X * p) (X * q)) : EqMod 2 p q := by
  fail_if_success exact (show EqMod 3 p q from EqMod.cancelX (n := 2) h)
  exact EqMod.cancelX (n := 2) h

-- The exact sine identity is false. This is a proved counterexample.
example : ¬ ∀ x : ℝ, Real.sin x = x := by
  intro h
  exact sine_not_identity (h 1)

end YuruPhys.Tests.Perturbation
