import YuruPhys
import Mathlib.Tactic

open MeasureTheory
open YuruPhys.Classical.Equipartition
open scoped Interval

namespace YuruPhys.Tests.Equipartition

-- A vanishing total derivative is not automatic, even for the
-- same smooth Boltzmann weight integrated over a finite interval.
example : (∫ p in (0 : ℝ)..1, fluxDerivative 1 1 0 p) ≠ 0 :=
  ne_of_gt finiteBoundary

-- Zero normalization invalidates division, despite the balance equation.
example : (0 : ℝ) = (2 * 1) * 0 ∧
    (0 : ℝ) / 0 ≠ 1 / (2 * 1) := by norm_num

-- The checker cannot apply equipartition without the boundary premise.
example (β m V : ℝ) (hb : 0 < β) (hm : 0 < m)
    (hw : Integrable (weight β m V))
    (he : Integrable (energyWeight β m V))
    (hz : partition β m V ≠ 0)
    (boundary : (∫ p, deriv (flux β m V) p) = 0) :
    meanKinetic β m V = 1 / (2 * β) := by
  fail_if_success exact equipartition β m V hb hm hw he hz
  exact equipartition β m V hb hm hw he hz boundary

-- The classic factor-of-two error does not survive even the algebraic
-- balance with positive inverse temperature and nonzero normalization.
example (β I Z : ℝ) (hb : 0 < β) (hz : Z ≠ 0)
    (h : Z = (2 * β) * I) : I / Z ≠ 1 / β := by
  intro bad
  have hbad := (div_eq_div_iff hz (ne_of_gt hb)).mp bad
  have hzero : Z = 0 := by nlinarith [h, hbad]
  exact hz hzero

end YuruPhys.Tests.Equipartition
