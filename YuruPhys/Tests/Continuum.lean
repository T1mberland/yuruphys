import YuruPhys
import Mathlib.Tactic

open Polynomial
open YuruPhys.Perturbation
open YuruPhys.Classical.Continuum

namespace YuruPhys.Tests.Continuum

-- Fourth-order precision drops to second order under cancellation of X^2.
example : EqMod 4 ((X : ℝ[X]) ^ 4) 0 := ⟨1, by simp⟩
example : EqMod 2 ((X : ℝ[X]) ^ 2) 0 := ⟨1, by simp⟩
example : ¬ EqMod 4 ((X : ℝ[X]) ^ 2) 0 := by
  intro h
  have hc := EqMod.coeff_eq (k := 2) h (by decide : 2 < 4)
  norm_num [Polynomial.coeff_X_pow] at hc

-- Correct scaling for a=2, rho=T=1 and the sampled displacement
-- (up,u,um)=(4,0,0). The wrong denominator a instead of a^2 fails.
example : (1 : ℝ) * 1 = 1 * centeredDifference 2 4 0 0 := by
  apply latticeScaling 2 1 1 4 0 0 1 <;> norm_num

example : (1 : ℝ) * 1 ≠ 1 * ((4 - 2 * 0 + 0) / 2) := by norm_num

-- The sampled quartic u(x)=x^4 at x=0, a=1 has a nonzero residual.
-- Taylor remainders of size a^4 do not imply an exact wave equation.
example : |centeredDifference 1 1 0 1 - 0| ≤ 2 * 1 * (1 : ℝ) ^ 2 := by
  apply centeredError 1 0 0 0 0 1 1 1 <;>
    norm_num [plusValue, minusValue]

example : centeredDifference 1 1 0 1 ≠ 0 := by
  norm_num [centeredDifference]

-- Cannot apply the bound without both Taylor remainder obligations.
example (a u ux uxx uxxx up um B : ℝ) (ha : 0 < a)
    (hp : |up - plusValue a u ux uxx uxxx| ≤ B * a ^ 4)
    (hm : |um - minusValue a u ux uxx uxxx| ≤ B * a ^ 4) :
    |centeredDifference a up u um - uxx| ≤ 2 * B * a ^ 2 := by
  fail_if_success exact centeredError a u ux uxx uxxx up um B ha hp
  exact centeredError a u ux uxx uxxx up um B ha hp hm

-- Uniformly small functions need not have small derivatives.
example (a : ℝ) (ha : a ≠ 0) :
    deriv (oscillatory a) 0 ≠ deriv (fun _ : ℝ => (0 : ℝ)) 0 := by
  rw [oscillatoryDerivative a ha]
  simp

end YuruPhys.Tests.Continuum
