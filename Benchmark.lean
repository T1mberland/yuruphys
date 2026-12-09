import YuruPhys
import Mathlib.Tactic

/-!
Matched proof-body comparisons, on the same statements and shared model
definitions. The direct versions use Mathlib and low-level shared facts;
the API versions use the existing domain-specific wrapper. This is not
a benchmark of independent agents or a comparison with all of Mathlib
from scratch. Both sides must be kernel checked and premise audited.
-/

open Polynomial Filter MeasureTheory TopologicalSpace
open YuruPhys.Perturbation
open scoped Distributions

namespace YuruPhys.Benchmark

-- Pendulum: the actual one-order cancellation step.
theorem directPendulum (p q : ℝ[X])
    (h : EqMod 3 (X * p) (X * q)) : EqMod 2 p q := by
  -- BEGIN direct:pendulum
  obtain ⟨r, hr⟩ := h
  have hf : X * p = X * (q + X ^ 2 * r) := by
    rw [hr]
    ring
  refine ⟨r, Polynomial.ext ?_⟩
  intro k
  simpa only [Polynomial.coeff_X_mul] using
    congrArg (fun z : ℝ[X] => z.coeff (k + 1)) hf
  -- END

theorem apiPendulum (p q : ℝ[X])
    (h : EqMod 3 (X * p) (X * q)) : EqMod 2 p q := by
  -- BEGIN api:pendulum
  exact EqMod.cancelX (n := 2) h
  -- END

-- Impulse: extract the coefficient of a genuine delta distribution.
section Impulse
open YuruPhys.Classical.Impulse

theorem directImpulse (t0 a b : ℝ)
    (h : a • delta t0 = b • delta t0) : a = b := by
  -- BEGIN direct:impulse
  let bump : ContDiffBump t0 := ⟨1, 2, by norm_num, by norm_num⟩
  let φ : TimeTest := ⟨bump, bump.contDiff, bump.hasCompactSupport, by
    change tsupport (bump : ℝ → ℝ) ⊆ Set.univ
    exact Set.subset_univ _⟩
  have hφ : φ t0 = 1 := by
    change bump t0 = 1
    apply bump.one_of_mem_closedBall
    change dist t0 t0 ≤ bump.rIn
    simpa using bump.rIn_pos.le
  have hpair := congrArg (fun T : TimeDistribution => T φ) h
  change a * φ t0 = b * φ t0 at hpair
  simpa only [hφ, mul_one] using hpair
  -- END

theorem apiImpulse (t0 a b : ℝ)
    (h : a • delta t0 = b • delta t0) : a = b := by
  -- BEGIN api:impulse
  exact deltaCoefficient t0 a b h
  -- END

end Impulse

-- Equipartition: keep all integral and normalization hypotheses.
-- Both versions share the exact differentiation lemma flux_hasDerivAt.
section Equipartition
open YuruPhys.Classical.Equipartition

theorem directEquipartition (β m V : ℝ) (betaPositive : 0 < β)
    (massPositive : 0 < m)
    (weightIntegrable : Integrable (weight β m V))
    (energyIntegrable : Integrable (energyWeight β m V))
    (normalizationNonzero : partition β m V ≠ 0)
    (boundaryZero : (∫ p, deriv (flux β m V) p) = 0) :
    meanKinetic β m V = 1 / (2 * β) := by
  -- BEGIN direct:equipartition
  have hd : (∫ p, deriv (flux β m V) p) = ∫ p, fluxDerivative β m V p := by
    apply integral_congr_ae
    exact Filter.Eventually.of_forall
      (fun p => (flux_hasDerivAt β m V p massPositive).deriv)
  rw [boundaryZero] at hd
  unfold fluxDerivative at hd
  rw [integral_sub weightIntegrable (energyIntegrable.const_mul (2 * β)),
    integral_const_mul] at hd
  change 0 = partition β m V - (2 * β) * energyIntegral β m V at hd
  unfold meanKinetic
  have hb : β ≠ 0 := ne_of_gt betaPositive
  field_simp [normalizationNonzero, hb]
  linarith
  -- END

theorem apiEquipartition (β m V : ℝ) (betaPositive : 0 < β)
    (massPositive : 0 < m)
    (weightIntegrable : Integrable (weight β m V))
    (energyIntegrable : Integrable (energyWeight β m V))
    (normalizationNonzero : partition β m V ≠ 0)
    (boundaryZero : (∫ p, deriv (flux β m V) p) = 0) :
    meanKinetic β m V = 1 / (2 * β) := by
  -- BEGIN api:equipartition
  exact equipartition β m V betaPositive massPositive weightIntegrable
    energyIntegrable normalizationNonzero boundaryZero
  -- END

end Equipartition

-- Continuum: fourth-order remainder, cancel the square of spacing.
theorem directContinuum (p q : ℝ[X])
    (h : EqMod 4 (X ^ 2 * p) (X ^ 2 * q)) : EqMod 2 p q := by
  -- BEGIN direct:continuum
  obtain ⟨r, hr⟩ := h
  have hf : X ^ 2 * p = X ^ 2 * (q + X ^ 2 * r) := by
    rw [hr]
    ring
  refine ⟨r, Polynomial.ext ?_⟩
  intro k
  simpa only [Polynomial.coeff_X_pow_mul] using
    congrArg (fun z : ℝ[X] => z.coeff (k + 2)) hf
  -- END

theorem apiContinuum (p q : ℝ[X])
    (h : EqMod 4 (X ^ 2 * p) (X ^ 2 * q)) : EqMod 2 p q := by
  -- BEGIN api:continuum
  rw [pow_two, mul_assoc, mul_assoc] at h
  exact EqMod.cancelX (n := 2) (EqMod.cancelX (n := 3) h)
  -- END

-- Quartic series: ordinary nonsummability. Both versions share the
-- exact recurrence/ratio facts, not an analytic summation assumption.
section Divergent
open YuruPhys.Classical.DivergentPartition

theorem directDivergent (g : ℝ) (nonzero : g ≠ 0) :
    ¬ Summable (term g) := by
  -- BEGIN direct:divergent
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
  -- END

theorem apiDivergent (g : ℝ) (nonzero : g ≠ 0) :
    ¬ Summable (term g) := by
  -- BEGIN api:divergent
  exact divergent g nonzero
  -- END

end Divergent

-- Cross-domain misuse is ill-typed: a formal polynomial congruence
-- is not a real equality, and a distribution is not a real function.
example (p q : ℝ[X]) (h : EqMod 2 p q) : True := by
  fail_if_success have bad : p = q := h
  trivial

example (t : ℝ) : True := by
  fail_if_success have bad : ℝ → ℝ := Classical.Impulse.delta t
  trivial

example : True := by
  fail_if_success have bad : ℝ → ℝ := Classical.DivergentPartition.formalSeries
  trivial

-- A fresh short calculation using the API: an initially retained
-- fourth-order error loses one order in each of two cancellations.
-- Keep the intermediate precision explicit; do not apply exact equality.
example (p q : ℝ[X]) (h : EqMod 4 (X * (X * p)) (X * (X * q))) :
    EqMod 2 p q := by
  have first : EqMod 3 (X * p) (X * q) := EqMod.cancelX h
  fail_if_success exact (show EqMod 4 (X * p) (X * q) from first)
  exact EqMod.cancelX first

end YuruPhys.Benchmark

#phys_report YuruPhys.Benchmark.directPendulum domain "matched pendulum proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.apiPendulum domain "matched pendulum proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.directImpulse domain "matched impulse proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.apiImpulse domain "matched impulse proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.directEquipartition domain "matched equipartition proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.apiEquipartition domain "matched equipartition proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.directContinuum domain "matched continuum proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.apiContinuum domain "matched continuum proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.directDivergent domain "matched divergent proof-body benchmark" source "Benchmark.lean"
#phys_report YuruPhys.Benchmark.apiDivergent domain "matched divergent proof-body benchmark" source "Benchmark.lean"
