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
