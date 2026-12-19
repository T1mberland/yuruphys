import Mathlib.Tactic.Linarith
import YuruPhys
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import YuruPhys.Examples.ComptonSteps
import Mathlib.Tactic.NormNum

/-! Regression tests elaborated explicitly in CI. The final example explicitly
    demonstrates the limitation of a conditional proof, not a verified
    unconditional physical claim. -/

namespace YuruPhys.Tests

-- Positive test: a correct explicitly permitted equation.
example (x y : ℤ) (h : x = y) : x = y := by
  phys_step [h]

-- Wrong sign: a step must fail if the selected rule does not justify it.
example (x : ℤ) (h : x = 1) : x ≠ -1 := by
  intro wrong
  have hz : (1 : ℤ) = -1 := h.symm.trans wrong
  fail_if_success phys_step []
  norm_num at hz

-- In this deliberately contradictory context, the restricted tactic
-- must not automatically use an unrelated False premise. Ordinary Lean
-- can of course derive the goal from it when requested explicitly.
example (bad : False) : (0 : ℤ) = 1 := by
  fail_if_success phys_step []
  exact bad.elim

end YuruPhys.Tests


namespace YuruPhys.Tests.Thermoelectric

/-!
D52: The same thermoelectric device is measured once with no electrical
current and once with zero electrical driving force. Given the two linear
response laws, derive the heat coefficient of each measurement.

First pass (before source comparison): for reciprocal coupling L, eliminate
the electrical force x via x = -(L*y)/G. The open-circuit coefficient is
K-L²/G, while setting x=0 gives K. No spontaneous solver error was observed.
The checked algebra below names the two cross-coefficients independently.
Compare https://arxiv.org/pdf/chao-dyn/9912034 for the thermoelectric setup.
The linear response laws themselves are premises, not a device model proof.
-/

theorem openCircuit (G L12 L21 K x y Q : ℝ)
    (conducting : G ≠ 0)
    (zeroCurrent : G*x + L12*y = 0)
    (heatLaw : Q = L21*x + K*y) :
    Q = (K - L21*L12/G)*y := by
  have hx : x = -(L12*y)/G := by
    apply (eq_div_iff conducting).2
    linear_combination zeroCurrent
  rw [heatLaw, hx]
  field_simp <;> ring

theorem zeroElectricalForce (L21 K x y Q : ℝ)
    (zeroForce : x = 0) (heatLaw : Q = L21*x + K*y) :
    Q = K*y := by
  simpa [zeroForce] using heatLaw

-- Same passive reciprocal matrix [[2,1],[1,2]], same thermal drive y=1.
-- The incorrect identification Q = K*y fails at open circuit.
example : (2 : ℝ)*(-1/2) + 1*1 = 0 ∧
    (3/2 : ℝ) = 1*(-1/2) + 2*1 ∧ (3/2 : ℝ) ≠ 2*1 := by
  norm_num

end YuruPhys.Tests.Thermoelectric

#phys_report YuruPhys.Tests.Thermoelectric.openCircuit domain "conditional linear response" source "https://arxiv.org/abs/chao-dyn/9912034"
#phys_report YuruPhys.Tests.Thermoelectric.zeroElectricalForce domain "conditional linear response" source "https://arxiv.org/abs/chao-dyn/9912034"


namespace YuruPhys.Tests.EulerLangevin

/-!
D53 input: for the Euler–Maruyama step
  Xnew = (1-a*h)*X + sqrt(2*D*h)*ξ,
with independent centered unit-variance noise, determine when a stationary
finite variance is possible, and compare it to the continuous OU variance.
First pass before looking up references: stationarity gives
  v = (1-a*h)^2*v + 2*D*h.
At positive D and nonnegative v, 0<a*h<2 is forced, and on this interval
v = (D/a)/(1-a*h/2). For Gaussian noise the centered Gaussian with that
variance is invariant; the present check does not establish that fact or
derive the moment identity. No spontaneous failure in this trial.
Continuous reference: https://pmc.ncbi.nlm.nih.gov/articles/PMC3634602/#S4
-/

theorem stationaryVariance
    (a h D v : ℝ) (positiveDrift : 0 < a) (positiveStep : 0 < h)
    (positiveNoise : 0 < D) (nonnegativeVariance : 0 ≤ v)
    (momentBalance : v = (1-a*h)^2*v + 2*D*h) :
    a*h < 2 ∧ v = (2*D*h)/(a*h*(2-a*h)) := by
  have factor : a*h*(2-a*h)*v = 2*D*h := by
    linear_combination momentBalance
  have stepBound : a*h < 2 := by
    by_contra! hbad
    have hd : 2-a*h ≤ 0 := sub_nonpos.mpr hbad
    have hc : a*h*(2-a*h) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_pos positiveDrift positiveStep).le hd
    have hleft := mul_nonpos_of_nonpos_of_nonneg hc nonnegativeVariance
    have hright : 0 < 2*D*h := by positivity
    rw [factor] at hleft
    exact (not_lt_of_ge hleft) hright
  refine ⟨stepBound, (eq_div_iff (ne_of_gt (mul_pos
    (mul_pos positiveDrift positiveStep) (sub_pos.mpr stepBound)))).2 ?_⟩
  linear_combination factor

-- Seeded control: at a=1, h=2 there can still be a positive stationary
-- variance at zero noise. The strict noise premise cannot be weakened to ≥0.
example : (1 : ℝ) = (1-1*2)^2*1 + 2*0*2 ∧ ¬ (1 : ℝ)*2 < 2 := by
  norm_num

end YuruPhys.Tests.EulerLangevin

#phys_report YuruPhys.Tests.EulerLangevin.stationaryVariance domain "conditional Euler–Maruyama variance" source "https://pmc.ncbi.nlm.nih.gov/articles/PMC3634602/"


namespace YuruPhys.Tests.CapacitorWork

/-!
D54 input: an ideal voltage source holds V fixed during quasistatic motion
that changes capacitance from Ci to Cf. Does an increase in the field energy
mean the field does negative mechanical work?

First pass before consulting the source: the source supplies V*(Qf-Qi),
twice the field-energy increase. In the lossless balance the other half is
positive mechanical work when capacitance increases. In an isolated
fixed-charge motion the source term is zero instead. No spontaneous error
in this pass. The statements concern finite work, not a force formula or
a dissipative charging transient.
-/

theorem fixedVoltageWork
    (Ci Cf V fieldChange sourceWork mechanicalWork : ℝ)
    (sourceLaw : sourceWork = V*(Cf*V-Ci*V))
    (fieldEnergy : fieldChange = (Cf-Ci)*V^2/2)
    (losslessBalance : sourceWork = fieldChange + mechanicalWork) :
    mechanicalWork = (Cf-Ci)*V^2/2 := by
  rw [sourceLaw, fieldEnergy] at losslessBalance
  linear_combination -losslessBalance

theorem isolatedWork (fieldChange mechanicalWork : ℝ)
    (losslessIsolatedBalance : 0 = fieldChange + mechanicalWork) :
    mechanicalWork = -fieldChange := by
  linarith

-- Deliberately seeded contrast: applying the isolated accounting rule
-- at constant voltage would predict -1 rather than the actual +1.
example : (1 : ℝ) = (3-1)*1^2/2 ∧ (1 : ℝ) ≠ -((3-1)*1^2/2) := by
  norm_num

end YuruPhys.Tests.CapacitorWork

#phys_report YuruPhys.Tests.CapacitorWork.fixedVoltageWork domain "quasistatic lossless work balance" source "https://ocw.mit.edu/courses/6-013-electromagnetics-and-applications-spring-2009/MIT6_013S09_chap05.pdf#page=16"
#phys_report YuruPhys.Tests.CapacitorWork.isolatedWork domain "quasistatic lossless work balance" source "https://ocw.mit.edu/courses/6-013-electromagnetics-and-applications-spring-2009/MIT6_013S09_chap05.pdf#page=16"


namespace YuruPhys.Tests.TankFilling

-- Cv and Cp are molar; Cw is the total wall heat capacity.
-- Integrated energy laws are supplied premises, not derived here.
theorem gasOnlyTemperature
    (n Cv Cp R T0 Tf : ℝ)
    (positiveMoles : 0 < n)
    (positiveCv : 0 < Cv)
    (heatCapacity : Cp = Cv + R)
    (gasBalance : n*Cv*(Tf-T0) = n*R*T0) :
    Tf = (Cp*T0)/Cv := by
  have h : n*(Cv*(Tf-T0)-R*T0) = 0 := by
    linear_combination gasBalance
  have perMole : Cv*(Tf-T0)-R*T0 = 0 :=
    (mul_eq_zero.mp h).resolve_left (ne_of_gt positiveMoles)
  apply (eq_div_iff (ne_of_gt positiveCv)).2
  rw [heatCapacity]
  linear_combination perMole

theorem gasAndWallTemperature
    (n Cv Cp R Cw T0 Tw Tf : ℝ)
    (positiveGasCapacity : 0 < n*Cv)
    (nonnegativeWallCapacity : 0 ≤ Cw)
    (heatCapacity : Cp = Cv + R)
    (gasWallBalance : n*Cv*(Tf-T0) + Cw*(Tf-Tw) = n*R*T0) :
    Tf = (n*Cp*T0 + Cw*Tw)/(n*Cv + Cw) := by
  have denominator : 0 < n*Cv + Cw :=
    add_pos_of_pos_of_nonneg positiveGasCapacity nonnegativeWallCapacity
  apply (eq_div_iff (ne_of_gt denominator)).2
  rw [heatCapacity]
  linear_combination gasWallBalance

-- Seeded control: one mole, Cv=5, Cp=7, R=2, Cw=5, T0=Tw=300.
example : (1 : ℝ)*5*(420-300) = 1*2*300 ∧
    (1 : ℝ)*5*(360-300) + 5*(360-300) = 1*2*300 ∧
    (360 : ℝ) ≠ 420 := by
  norm_num

end YuruPhys.Tests.TankFilling

#phys_report YuruPhys.Tests.TankFilling.gasOnlyTemperature domain "conditional rigid tank filling, negligible wall storage" source "https://ocw.mit.edu/courses/16-050-thermal-energy-fall-2002/a2f64bb0278f96aa7bf807624ebaabc7_02_part0.pdf#page=12"
#phys_report YuruPhys.Tests.TankFilling.gasAndWallTemperature domain "conditional rigid tank filling, finite wall heat capacity" source "https://github.com/T1mberland/yuruphys/blob/f012b6bf2d7256613a78ab1bbdbcff33c1e4ea17d725706b9c6c48308bcdf85f/docs/V02_PRACTICAL_CHECKPOINT.md#d56-an-adiabatic-tank-can-still-exchange-energy-with-its-own-wall"


namespace YuruPhys.Tests.DryFriction

-- These are conditional statements about the list of candidate turning
-- points, not existence or uniqueness for the friction differential law.
theorem firstStaticThreshold
    (A d s : ℝ) (k : ℕ)
    (positiveSpacing : 0 < d)
    (staticDominatesKinetic : d ≤ s)
    (previousStillSliding : s < A - 2*(k : ℝ)*d)
    (inUpperThreshold : A - 2*((k+1 : ℕ) : ℝ)*d ≤ s) :
    |(-1 : ℝ)^(k+1) * (A - 2*((k+1 : ℕ) : ℝ)*d)| ≤ s ∧
    (∀ j : ℕ, j < k+1 → s < |(-1 : ℝ)^j * (A - 2*(j : ℝ)*d)|) := by
  have hAbs (i : ℕ) :
      |(-1 : ℝ)^i * (A - 2*(i : ℝ)*d)| = |A - 2*(i : ℝ)*d| := by
    simp [abs_mul, abs_pow]
  constructor
  · rw [hAbs]
    refine abs_le.mpr ⟨?_, inUpperThreshold⟩
    push_cast
    nlinarith only [previousStillSliding, staticDominatesKinetic]
  · intro j hj
    have hjk : (j : ℝ) ≤ (k : ℝ) := by
      exact_mod_cast (Nat.lt_succ_iff.mp hj)
    have comparison := mul_nonneg (sub_nonneg.mpr hjk) positiveSpacing.le
    have raw : s < A - 2*(j : ℝ)*d := by
      nlinarith only [comparison, previousStillSliding]
    rw [hAbs]
    exact raw.trans_le (le_abs_self _)

-- Seeded exact threshold: equality means stick, not take another leg.
example : |(-1 : ℝ)^1 * (5 - 2*1*1)| ≤ 3 ∧
    ¬ (3 : ℝ) < |(-1 : ℝ)^1 * (5 - 2*1*1)| := by
  norm_num

end YuruPhys.Tests.DryFriction

#phys_report YuruPhys.Tests.DryFriction.firstStaticThreshold domain "conditional dry-friction turning-point threshold" source "https://github.com/T1mberland/yuruphys/blob/32749be88caafba0b111447cb7d2910c002afeceef15cd18bd0972c22a67e29d/docs/V02_PRACTICAL_CHECKPOINT.md#d57-dry-friction-stopping-time-jumps-at-the-static-threshold"
