import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic

/-!
# Divergent perturbation theory for a classical quartic partition function

Formal coefficients and their ordinary nonsummability are exact algebraic
and analytic results. Relating them to the actual normalized partition
integral requires named Gaussian moment and finite Taylor remainder
premises. There is no infinite sum/integral exchange and no resummation
operation in this interface.
-/

open Filter MeasureTheory
open scoped BigOperators

namespace YuruPhys.Classical.DivergentPartition

noncomputable section

/-- Magnitude ratio of successive normalized Gaussian quartic coefficients. -/
def ratio (n : ℕ) : ℝ :=
  (4 * (n : ℝ) + 1) * (4 * (n : ℝ) + 3) / (4 * ((n : ℝ) + 1))

theorem ratio_pos (n : ℕ) : 0 < ratio n := by
  unfold ratio
  positivity

theorem ratio_ge (n : ℕ) : 4 * (n : ℝ) ≤ ratio n := by
  unfold ratio
  apply (le_div_iff₀ (by positivity : 0 < 4 * ((n : ℝ) + 1))).2
  nlinarith

/-- Signed formal coefficients, independent of any convergent sum. -/
def coefficient : ℕ → ℝ
  | 0 => 1
  | n + 1 => -ratio n * coefficient n

theorem coefficient_ne_zero (n : ℕ) : coefficient n ≠ 0 := by
  induction n with
  | zero => simp [coefficient]
  | succ n ih =>
    rw [coefficient]
    exact mul_ne_zero (neg_ne_zero.mpr (ne_of_gt (ratio_pos n))) ih

/-- If M_j is the normalized Gaussian moment of x^(2j), the
formal Taylor coefficient is (-1)^n M_(2n)/(4^n n!). -/
def momentCoefficient (M : ℕ → ℝ) (n : ℕ) : ℝ :=
  (-1 : ℝ) ^ n * M (2 * n) / (4 ^ n * (n.factorial : ℝ))

private theorem momentCoefficient_succ (M : ℕ → ℝ)
    (recurrence : ∀ j : ℕ, M (j + 1) = (2 * (j : ℝ) + 1) * M j)
    (n : ℕ) :
    momentCoefficient M (n + 1) = -ratio n * momentCoefficient M n := by
  have hM : M (2 * (n + 1)) =
      (4 * (n : ℝ) + 3) * (4 * (n : ℝ) + 1) * M (2 * n) := by
    calc
      M (2 * (n + 1)) = M ((2 * n + 1) + 1) := by
        congr 1 <;> omega
      _ = (2 * ((2 * n + 1 : ℕ) : ℝ) + 1) *
          ((2 * ((2 * n : ℕ) : ℝ) + 1) * M (2 * n)) := by
        rw [recurrence (2 * n + 1), recurrence (2 * n)]
      _ = _ := by push_cast; ring
  have hfac : (n.factorial : ℝ) ≠ 0 := by
    exact_mod_cast Nat.factorial_ne_zero n
  have hn : (n : ℝ) + 1 ≠ 0 := by positivity
  simp only [momentCoefficient, ratio, hM, Nat.factorial_succ,
    Nat.cast_mul, Nat.cast_add, Nat.cast_one, pow_succ]
  field_simp [hfac, hn] <;> ring

/-- The coefficient calculation uses the named moment normalization and
recurrence, not the equality of an integral with an infinite series. -/
theorem coefficientFromMoments (M : ℕ → ℝ)
    (normalization : M 0 = 1)
    (recurrence : ∀ j : ℕ, M (j + 1) = (2 * (j : ℝ) + 1) * M j)
    (n : ℕ) :
    momentCoefficient M n = coefficient n := by
  induction n with
  | zero => simp [momentCoefficient, coefficient, normalization]
  | succ n ih => rw [momentCoefficient_succ M recurrence, coefficient, ih]

theorem firstCoefficients :
    coefficient 0 = 1 ∧ coefficient 1 = -(3/4) ∧
    coefficient 2 = 105/32 ∧ coefficient 3 = -(3465/128) ∧
    coefficient 4 = 675675/2048 := by
  norm_num [coefficient, ratio]

/-- An actual formal power series, not an analytically evaluated function. -/
def formalSeries : PowerSeries ℝ := PowerSeries.mk coefficient

def truncation (N : ℕ) : Polynomial ℝ := PowerSeries.trunc N formalSeries

theorem truncation_coeff (N n : ℕ) (withinOrder : n < N) :
    (truncation N).coeff n = coefficient n := by
  simp [truncation, formalSeries, PowerSeries.coeff_trunc, withinOrder]

def term (g : ℝ) (n : ℕ) : ℝ := coefficient n * g ^ n

theorem term_norm_succ (g : ℝ) (n : ℕ) :
    ‖term g (n + 1)‖ = (ratio n * |g|) * ‖term g n‖ := by
  simp only [term, coefficient, Real.norm_eq_abs, abs_mul, abs_neg,
    abs_of_pos (ratio_pos n), abs_pow, pow_succ]
  ring

/-- The ordinary numeric series is divergent at every nonzero real g.
This is stronger than a formal or numerical observation of factorial growth. -/
theorem divergent (g : ℝ) (nonzero : g ≠ 0) : ¬ Summable (term g) := by
  have hg : 0 < |g| := abs_pos.mpr nonzero
  obtain ⟨N, hN⟩ := exists_nat_ge (2 / |g|)
  have hN' : 2 ≤ (N : ℝ) * |g| := (div_le_iff₀ hg).mp hN
  apply not_summable_of_ratio_norm_eventually_ge (r := (2 : ℝ)) (by norm_num)
  · apply frequently_atTop.mpr
    intro n
    refine ⟨n, le_rfl, ?_⟩
    exact ne_of_gt (norm_pos_iff.mpr (mul_ne_zero
      (coefficient_ne_zero n) (pow_ne_zero n nonzero)))
  · apply eventually_atTop.mpr
    refine ⟨N, ?_⟩
    intro n hn
    have hcast : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hlarge : (N : ℝ) ≤ ratio n := by
      have hn0 : (0 : ℝ) ≤ (n : ℝ) := by positivity
      linarith [ratio_ge n]
    have htwo : 2 ≤ ratio n * |g| :=
      hN'.trans (mul_le_mul_of_nonneg_right hlarge hg.le)
    rw [term_norm_succ]
    exact mul_le_mul_of_nonneg_right htwo (norm_nonneg _)

-- Actual functions and integrals, kept separate from formalSeries.
def gaussianWeight (x : ℝ) : ℝ := Real.exp (-(x ^ 2) / 2)

def boltzmann (g x : ℝ) : ℝ :=
  Real.exp (-(x ^ 2) / 2 - g * x ^ 4 / 4)

def Z0 : ℝ := ∫ x, gaussianWeight x

def normalizedPartition (g : ℝ) : ℝ := (∫ x, boltzmann g x) / Z0

def gaussianMoment (j : ℕ) : ℝ :=
  (∫ x, x ^ (2 * j) * gaussianWeight x) / Z0

def weightedTerm (g : ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  ((-1 : ℝ) ^ n * g ^ n / (4 ^ n * (n.factorial : ℝ))) *
    (x ^ (2 * (2 * n)) * gaussianWeight x)

def finiteWeight (N : ℕ) (g x : ℝ) : ℝ :=
  ∑ n ∈ Finset.range N, weightedTerm g n x

def partialSum (N : ℕ) (g : ℝ) : ℝ :=
  ∑ n ∈ Finset.range N, term g n

/-- Integrate one term, using the Gaussian moment premises.
This identity is finite and does not require convergence of a series. -/
theorem normalizedTermIntegral (g : ℝ) (n : ℕ)
    (normalization : gaussianMoment 0 = 1)
    (recurrence : ∀ j : ℕ, gaussianMoment (j + 1) =
      (2 * (j : ℝ) + 1) * gaussianMoment j) :
    (∫ x, weightedTerm g n x) / Z0 = term g n := by
  unfold weightedTerm
  rw [integral_const_mul, mul_div_assoc]
  change ((-1 : ℝ) ^ n * g ^ n / (4 ^ n * (n.factorial : ℝ))) *
    gaussianMoment (2 * n) = term g n
  unfold term
  rw [← coefficientFromMoments gaussianMoment normalization recurrence n]
  unfold momentCoefficient
  ring

/-- Only a finite sum is interchanged with integration, with each
integrability obligation recorded. -/
theorem finiteIntegral (N : ℕ) (g : ℝ)
    (normalization : gaussianMoment 0 = 1)
    (recurrence : ∀ j : ℕ, gaussianMoment (j + 1) =
      (2 * (j : ℝ) + 1) * gaussianMoment j)
    (termsIntegrable : ∀ n ∈ Finset.range N, Integrable (weightedTerm g n)) :
    (∫ x, finiteWeight N g x) / Z0 = partialSum N g := by
  unfold finiteWeight partialSum
  rw [integral_finsetSum (Finset.range N) termsIntegrable, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro n _
  exact normalizedTermIntegral g n normalization recurrence

/-- A finite analytic approximation follows if the integrated absolute
Taylor remainder is explicitly controlled. This is not inferred from
formal coefficients. Positive Z0 is needed for normalization. -/
theorem finiteApproximation (N : ℕ) (g B : ℝ)
    (normalization : gaussianMoment 0 = 1)
    (recurrence : ∀ j : ℕ, gaussianMoment (j + 1) =
      (2 * (j : ℝ) + 1) * gaussianMoment j)
    (normalizationPositive : 0 < Z0)
    (weightIntegrable : Integrable (boltzmann g))
    (termsIntegrable : ∀ n ∈ Finset.range N, Integrable (weightedTerm g n))
    (integratedRemainder : (∫ x, |boltzmann g x - finiteWeight N g x|) ≤
      Z0 * (B * |g| ^ N)) :
    |normalizedPartition g - partialSum N g| ≤ B * |g| ^ N := by
  have hfinite := finiteIntegral N g normalization recurrence termsIntegrable
  have hint : Integrable (finiteWeight N g) := by
    unfold finiteWeight
    exact integrable_finsetSum (Finset.range N) termsIntegrable
  have heq : normalizedPartition g - partialSum N g =
      (∫ x, boltzmann g x - finiteWeight N g x) / Z0 := by
    rw [← hfinite, normalizedPartition, ← sub_div, ← integral_sub weightIntegrable hint]
  have hbound : |∫ x, boltzmann g x - finiteWeight N g x| ≤
      Z0 * (B * |g| ^ N) :=
    abs_integral_le_integral_abs.trans integratedRemainder
  rw [heq, abs_div, abs_of_pos normalizationPositive]
  apply (div_le_iff₀ normalizationPositive).2
  simpa only [mul_comm] using hbound

/-- One bound B for a family, not an independently chosen B at each g,
yields an analytic big-O claim. The intended filter is g→0 from above.
There is no inference of an infinite convergent series. -/
theorem finiteBigO (N : ℕ) (l : Filter ℝ) (B : ℝ)
    (normalization : gaussianMoment 0 = 1)
    (recurrence : ∀ j : ℕ, gaussianMoment (j + 1) =
      (2 * (j : ℝ) + 1) * gaussianMoment j)
    (analyticPremises : 0 < Z0 ∧ ∀ᶠ g in l,
      Integrable (boltzmann g) ∧
      (∀ n ∈ Finset.range N, Integrable (weightedTerm g n)) ∧
      (∫ x, |boltzmann g x - finiteWeight N g x|) ≤ Z0 * (B * |g| ^ N)) :
    Asymptotics.IsBigO l (fun g => normalizedPartition g - partialSum N g)
      (fun g => g ^ N) := by
  refine Asymptotics.isBigO_iff.mpr ⟨B, ?_⟩
  filter_upwards [analyticPremises.2] with g h
  rcases h with ⟨hw, ht, hr⟩
  simpa only [Real.norm_eq_abs, abs_pow] using
    finiteApproximation N g B normalization recurrence analyticPremises.1 hw ht hr

end
end YuruPhys.Classical.DivergentPartition
