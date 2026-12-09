import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

/-!
# Equipartition with explicit boundary terms

One momentum coordinate, at a fixed configuration (the potential energy
V is constant with respect to momentum). The weight and integrals are
genuine real functions and Bochner integrals. We prove the product/chain
rule and integral algebra, but leave integrability, nonzero normalization
and the infinite-domain boundary cancellation as separately named premises.
No global physical axioms or construction of a full canonical ensemble.
-/

open MeasureTheory
open scoped Interval

namespace YuruPhys.Classical.Equipartition

noncomputable section

def kinetic (m p : ℝ) : ℝ := p ^ 2 / (2 * m)

def hamiltonian (m V p : ℝ) : ℝ := kinetic m p + V

def weight (β m V p : ℝ) : ℝ :=
  Real.exp (-β * hamiltonian m V p)

def energyWeight (β m V p : ℝ) : ℝ :=
  kinetic m p * weight β m V p

def flux (β m V p : ℝ) : ℝ :=
  p * weight β m V p

def fluxDerivative (β m V p : ℝ) : ℝ :=
  weight β m V p - (2 * β) * energyWeight β m V p

def partition (β m V : ℝ) : ℝ := ∫ p, weight β m V p

def energyIntegral (β m V : ℝ) : ℝ := ∫ p, energyWeight β m V p

def meanKinetic (β m V : ℝ) : ℝ :=
  energyIntegral β m V / partition β m V

/-- Product and chain rules, not an assumed formal differentiation law. -/
theorem flux_hasDerivAt (β m V p : ℝ) (massPositive : 0 < m) :
    HasDerivAt (flux β m V) (fluxDerivative β m V p) p := by
  have hm : m ≠ 0 := ne_of_gt massPositive
  have hpow : HasDerivAt (fun x : ℝ => x ^ 2) (2 * p) p := by
    simpa using (hasDerivAt_id' p).pow 2
  have hcancel : 2 * p / (2 * m) = p / m := by
    field_simp <;> ring
  have hH : HasDerivAt (hamiltonian m V) (p / m) p := by
    rw [← hcancel]
    exact (hpow.div_const (2 * m)).add_const V
  have hw : HasDerivAt (weight β m V)
      (weight β m V p * (-β * (p / m))) p :=
    (hH.const_mul (-β)).exp
  have hp : HasDerivAt (flux β m V)
      (1 * weight β m V p + p * (weight β m V p * (-β * (p / m)))) p :=
    (hasDerivAt_id' p).mul hw
  have heq : 1 * weight β m V p + p * (weight β m V p * (-β * (p / m))) =
      fluxDerivative β m V p := by
    unfold fluxDerivative energyWeight kinetic
    field_simp <;> ring
  rw [← heq]
  exact hp

/-- Keep the full integral of the derivative: it need not vanish on a
different integration domain or under different boundary conditions. -/
theorem boundaryBalance (β m V : ℝ) (massPositive : 0 < m)
    (weightIntegrable : Integrable (weight β m V))
    (energyIntegrable : Integrable (energyWeight β m V)) :
    (∫ p, deriv (flux β m V) p) =
      partition β m V - (2 * β) * energyIntegral β m V := by
  calc
    (∫ p, deriv (flux β m V) p) = ∫ p, fluxDerivative β m V p := by
      apply integral_congr_ae
      exact Filter.Eventually.of_forall
        (fun p => (flux_hasDerivAt β m V p massPositive).deriv)
    _ = partition β m V - (2 * β) * energyIntegral β m V := by
      unfold fluxDerivative partition energyIntegral
      rw [integral_sub weightIntegrable (energyIntegrable.const_mul (2 * β)),
        integral_const_mul]

/-- The boundary-corrected expectation. B is the actual derivative
integral, rather than an unconditionally discarded term. -/
theorem equipartitionWithBoundary (β m V : ℝ) (betaPositive : 0 < β)
    (massPositive : 0 < m)
    (weightIntegrable : Integrable (weight β m V))
    (energyIntegrable : Integrable (energyWeight β m V))
    (normalizationNonzero : partition β m V ≠ 0) :
    meanKinetic β m V =
      (1 - (∫ p, deriv (flux β m V) p) / partition β m V) / (2 * β) := by
  have h := boundaryBalance β m V massPositive weightIntegrable energyIntegrable
  rw [h]
  unfold meanKinetic
  have hb : β ≠ 0 := ne_of_gt betaPositive
  field_simp <;> ring

/-- The textbook result, conditional on the explicitly stated analytic
hypotheses. In particular, the infinite-domain boundary term is not
discarded by a universal simplification rule. -/
theorem equipartition (β m V : ℝ) (betaPositive : 0 < β)
    (massPositive : 0 < m)
    (weightIntegrable : Integrable (weight β m V))
    (energyIntegrable : Integrable (energyWeight β m V))
    (normalizationNonzero : partition β m V ≠ 0)
    (boundaryZero : (∫ p, deriv (flux β m V) p) = 0) :
    meanKinetic β m V = 1 / (2 * β) := by
  rw [equipartitionWithBoundary β m V betaPositive massPositive
    weightIntegrable energyIntegrable normalizationNonzero, boundaryZero]
  simp

/-- Even with the smooth canonical weight, the same total derivative
has a nonzero boundary integral on [0,1]. The FTC proves it, without
assuming a boundary formula. -/
theorem finiteBoundary :
    0 < (∫ p in (0 : ℝ)..1, fluxDerivative 1 1 0 p) := by
  have hcont : Continuous (fluxDerivative 1 1 0) := by
    unfold fluxDerivative energyWeight weight hamiltonian kinetic
    fun_prop
  have hFTC :
      (∫ p in (0 : ℝ)..1, fluxDerivative 1 1 0 p) =
        flux 1 1 0 1 - flux 1 1 0 0 :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun p _ => flux_hasDerivAt 1 1 0 p (by norm_num))
      (hcont.intervalIntegrable 0 1)
  rw [hFTC]
  simp only [flux, one_mul, zero_mul, sub_zero]
  exact Real.exp_pos _

/-- An algebraic counterexample to silently canceling a zero partition
function: the relation Z = 2βI holds but the normalized identity fails. -/
theorem zeroNormalizationNotEnough :
    ∃ Z I β : ℝ, 0 < β ∧ Z = (2 * β) * I ∧
      Z = 0 ∧ I / Z ≠ 1 / (2 * β) := by
  refine ⟨0, 0, 1, ?_⟩
  norm_num

end
end YuruPhys.Classical.Equipartition
