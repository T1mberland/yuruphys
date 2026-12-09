import YuruPhys
import Mathlib.Tactic

open MeasureTheory
open YuruPhys.Classical.DivergentPartition

namespace YuruPhys.Tests.DivergentPartition

-- Correct and incorrect coefficients.
example : coefficient 2 = 105/32 := by norm_num [coefficient, ratio]
example : coefficient 2 ≠ -105/32 := by norm_num [coefficient, ratio]

example : (truncation 3).coeff 2 = 105/32 := by
  rw [truncation_coeff 3 2 (by decide)]
  norm_num [coefficient, ratio]

-- The infinite numeric series does not converge, even for small positive g.
example : ¬ Summable (term (1/100 : ℝ)) :=
  divergent _ (by norm_num)

-- An ordinary HasSum claim requires summability, which is false here.
example (g s : ℝ) (hg : g ≠ 0) : ¬ HasSum (term g) s := by
  intro hs
  exact divergent g hg hs.summable

-- Truncated formal coefficients cannot by themselves supply the analytic
-- remainder obligation, or a resummation prescription.
example (N : ℕ) (g B : ℝ)
    (hn : gaussianMoment 0 = 1)
    (hm : ∀ j : ℕ, gaussianMoment (j + 1) =
      (2 * (j : ℝ) + 1) * gaussianMoment j)
    (hz : 0 < Z0)
    (hw : Integrable (boltzmann g))
    (ht : ∀ n ∈ Finset.range N, Integrable (weightedTerm g n))
    (hr : (∫ x, |boltzmann g x - finiteWeight N g x|) ≤
      Z0 * (B * |g| ^ N)) :
    |normalizedPartition g - partialSum N g| ≤ B * |g| ^ N := by
  fail_if_success exact finiteApproximation N g B hn hm hz hw ht
  exact finiteApproximation N g B hn hm hz hw ht hr

end YuruPhys.Tests.DivergentPartition
