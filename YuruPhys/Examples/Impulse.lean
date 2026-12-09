import Mathlib.Analysis.Distribution.Distribution
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Classical impulsive force

Reuse genuine Mathlib distributions on the real time axis. Pairings accept
smooth compactly supported test functions, not scalar times. Ordinary
velocity functions are embedded through the locally integrable function map.

The step-velocity boundary integral identity is an explicit local premise,
not a newly established analytic theorem. No product of distributions is
introduced. The calculation of kinetic energy uses endpoint values.
-/

open TopologicalSpace MeasureTheory
open scoped Distributions

namespace YuruPhys.Classical.Impulse

noncomputable section

abbrev TimeTest := 𝓓((⊤ : Opens ℝ), ℝ)
abbrev TimeDistribution := 𝓓'((⊤ : Opens ℝ), ℝ)

def delta (t0 : ℝ) : TimeDistribution := Distribution.delta t0

def testDerivative (φ : TimeTest) : TimeTest :=
  TestFunction.lineDerivCLM ℝ (1 : ℝ) φ

def derivative (T : TimeDistribution) : TimeDistribution :=
  Distribution.lineDerivCLM (1 : ℝ) T

theorem delta_pair (t0 : ℝ) (φ : TimeTest) : delta t0 φ = φ t0 :=
  Distribution.delta_apply t0 φ

theorem derivative_pair (T : TimeDistribution) (φ : TimeTest) :
    derivative T φ = -T (testDerivative φ) :=
  Distribution.lineDerivCLM_apply

/-- A normalized probe exists: take a genuine smooth bump equal to one
at the impulse time. This is not a model existence premise. -/
theorem normalizedProbe (t0 : ℝ) : ∃ φ : TimeTest, φ t0 = 1 := by
  let b : ContDiffBump t0 := ⟨1, 2, by norm_num, by norm_num⟩
  let φ : TimeTest := ⟨b, b.contDiff, b.hasCompactSupport, by
    change tsupport (b : ℝ → ℝ) ⊆ Set.univ
    exact Set.subset_univ _⟩
  refine ⟨φ, ?_⟩
  change b t0 = 1
  apply b.one_of_mem_closedBall
  change dist t0 t0 ≤ b.rIn
  simpa using b.rIn_pos.le

/-- Equality of two scalar multiples of delta implies equality of scalars,
by evaluating against a normalized smooth test function. -/
theorem deltaCoefficient (t0 a b : ℝ)
    (h : a • delta t0 = b • delta t0) : a = b := by
  obtain ⟨φ, hφ⟩ := normalizedProbe t0
  have hpair := congrArg (fun T : TimeDistribution => T φ) h
  change a * φ t0 = b * φ t0 at hpair
  simpa only [hφ, mul_one] using hpair

theorem delta_not_zero (t0 : ℝ) : delta t0 ≠ 0 := by
  intro h
  obtain ⟨φ, hφ⟩ := normalizedProbe t0
  have hp := congrArg (fun T : TimeDistribution => T φ) h
  change φ t0 = 0 at hp
  rw [hφ] at hp
  exact one_ne_zero hp

/-- Idealized velocity with constant one-sided values, no other forces.
Its value exactly at t0 is irrelevant to the distribution. -/
def stepVelocity (t0 vMinus vPlus : ℝ) (t : ℝ) : ℝ :=
  if t < t0 then vMinus else vPlus

def velocityDistribution (t0 vMinus vPlus : ℝ) : TimeDistribution :=
  Distribution.ofFun (⊤ : Opens ℝ) (stepVelocity t0 vMinus vPlus) volume ⊤

/-- The usual boundary identity from integrating the derivative of a test
function on the two sides of t0 is explicitly supplied. The weak derivative
has the opposite sign. Local integrability is required for ofFun_apply,
avoiding the default zero distribution outside its valid domain. -/
theorem jumpDerivative (t0 vMinus vPlus : ℝ)
    (regularity : LocallyIntegrableOn (stepVelocity t0 vMinus vPlus)
      (Set.univ : Set ℝ) volume)
    (boundary : ∀ φ : TimeTest,
      (∫ t, (testDerivative φ) t * stepVelocity t0 vMinus vPlus t ∂volume) =
        (vMinus - vPlus) * φ t0) :
    derivative (velocityDistribution t0 vMinus vPlus) =
      (vPlus - vMinus) • delta t0 := by
  ext φ
  rw [derivative_pair]
  have hpair : velocityDistribution t0 vMinus vPlus (testDerivative φ) =
      (∫ t, (testDerivative φ) t * stepVelocity t0 vMinus vPlus t ∂volume) := by
    unfold velocityDistribution
    have h := Distribution.ofFun_apply (φ := testDerivative φ) regularity
    simpa only [smul_eq_mul] using h
  rw [hpair, boundary]
  change -((vMinus - vPlus) * φ t0) = (vPlus - vMinus) * φ t0
  ring

/-- Newton's equation for an ideal impulse, interpreted in distributions.
Derive the jump without ever evaluating delta at a scalar time. -/
theorem momentumJump (t0 m J vMinus vPlus : ℝ)
    (regularity : LocallyIntegrableOn (stepVelocity t0 vMinus vPlus)
      (Set.univ : Set ℝ) volume)
    (boundary : ∀ φ : TimeTest,
      (∫ t, (testDerivative φ) t * stepVelocity t0 vMinus vPlus t ∂volume) =
        (vMinus - vPlus) * φ t0)
    (newton : m • derivative (velocityDistribution t0 vMinus vPlus) =
      J • delta t0) :
    m * (vPlus - vMinus) = J := by
  have hjump := jumpDerivative t0 vMinus vPlus regularity boundary
  rw [hjump, smul_smul] at newton
  exact deltaCoefficient t0 _ _ newton

/-- Solving the jump relation requires nonzero mass; physical mass is positive. -/
theorem velocityAfterOfJump (m J vMinus vPlus : ℝ)
    (massPositive : 0 < m)
    (jump : m * (vPlus - vMinus) = J) :
    vPlus = vMinus + J / m := by
  have hd : vPlus - vMinus = J / m := by
    apply (eq_div_iff (ne_of_gt massPositive)).2
    simpa only [mul_comm] using jump
  calc
    vPlus = vMinus + (vPlus - vMinus) := by ring
    _ = vMinus + J / m := by rw [hd]

def kineticEnergy (m v : ℝ) : ℝ := m * v ^ 2 / 2

/-- No product of a discontinuous velocity with a delta is needed.
The kinetic energy difference follows from the endpoint jump algebra. -/
theorem energyChangeOfJump (m J vMinus vPlus : ℝ)
    (jump : m * (vPlus - vMinus) = J) :
    kineticEnergy m vPlus - kineticEnergy m vMinus =
      J * (vPlus + vMinus) / 2 := by
  calc
    kineticEnergy m vPlus - kineticEnergy m vMinus =
        (m * (vPlus - vMinus)) * (vPlus + vMinus) / 2 := by
      unfold kineticEnergy
      ring
    _ = J * (vPlus + vMinus) / 2 := by rw [jump]

theorem kineticEnergyChange (t0 m J vMinus vPlus : ℝ)
    (regularity : LocallyIntegrableOn (stepVelocity t0 vMinus vPlus)
      (Set.univ : Set ℝ) volume)
    (boundary : ∀ φ : TimeTest,
      (∫ t, (testDerivative φ) t * stepVelocity t0 vMinus vPlus t ∂volume) =
        (vMinus - vPlus) * φ t0)
    (newton : m • derivative (velocityDistribution t0 vMinus vPlus) =
      J • delta t0) :
    kineticEnergy m vPlus - kineticEnergy m vMinus =
      J * (vPlus + vMinus) / 2 :=
  energyChangeOfJump m J vMinus vPlus
    (momentumJump t0 m J vMinus vPlus regularity boundary newton)

end
end YuruPhys.Classical.Impulse
