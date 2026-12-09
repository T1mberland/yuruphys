import Mathlib

namespace HoldoutBoundaryLayer

noncomputable def fast (ε t : ℝ) : ℝ := ε * Real.exp (-(t / ε))

/-- Promote a composite residual bound to a slow-only bound after the delay. -/
theorem delay_sufficient (x slow : ℝ → ℝ) (ε d T C K : ℝ) (he : 0 < ε)
    (hcomposite : ∀ t, d ≤ t → t ≤ T →
      |x t - slow t + fast ε t| ≤ K * ε ^ 2)
    (hdelay : Real.exp (-(d / ε)) ≤ C * ε) :
    ∀ t, d ≤ t → t ≤ T → |x t - slow t| ≤ (C + K) * ε ^ 2 := by
  intro t ht hT
  have hm := Real.exp_le_exp.mpr
    (div_le_div_of_nonneg_right (neg_le_neg ht) he.le)
  have hm' : Real.exp (-(t / ε)) ≤ C * ε := by
    calc
      Real.exp (-(t / ε)) ≤ Real.exp (-(d / ε)) := by
        simpa only [neg_div] using hm
      _ ≤ C * ε := hdelay
  have hnonneg : 0 ≤ fast ε t := mul_nonneg he.le (Real.exp_pos _).le
  have hf : fast ε t ≤ C * ε ^ 2 := by
    unfold fast
    calc
      ε * Real.exp (-(t / ε)) ≤ ε * (C * ε) := mul_le_mul_of_nonneg_left hm' he.le
      _ = C * ε ^ 2 := by ring
  have htri := abs_add_le (x t - slow t + fast ε t) (-fast ε t)
  rw [abs_neg, abs_of_nonneg hnonneg,
    show x t - slow t + fast ε t + -fast ε t = x t - slow t by ring] at htri
  nlinarith only [htri, hcomposite t ht hT, hf]

/-- The observation at the left endpoint already forces the delay constraint. -/
theorem delay_necessary (x slow : ℝ → ℝ) (ε d C K : ℝ) (he : 0 < ε)
    (hcomposite : |x d - slow d + fast ε d| ≤ K * ε ^ 2)
    (hslow : |x d - slow d| ≤ C * ε ^ 2) :
    Real.exp (-(d / ε)) ≤ (C + K) * ε := by
  have hnonneg : 0 ≤ fast ε d := mul_nonneg he.le (Real.exp_pos _).le
  have htri := abs_add_le (x d - slow d + fast ε d) (-(x d - slow d))
  rw [abs_neg, show x d - slow d + fast ε d + -(x d - slow d) = fast ε d by ring,
    abs_of_nonneg hnonneg] at htri
  have hf : fast ε d ≤ (C + K) * ε ^ 2 := by nlinarith only [htri, hcomposite, hslow]
  have hmul : Real.exp (-(d / ε)) * ε ≤ ((C + K) * ε) * ε := by
    calc
      Real.exp (-(d / ε)) * ε = fast ε d := by unfold fast; ring
      _ ≤ (C + K) * ε ^ 2 := hf
      _ = ((C + K) * ε) * ε := by ring
  exact le_of_mul_le_mul_right hmul he

/-- The negative control is a moving-time witness, not just t = 0. -/
theorem moving_time_rejects (x slow : ℝ → ℝ) (ε C K : ℝ) (he : 0 < ε)
    (hcomposite : |x ε - slow ε + fast ε ε| ≤ K * ε ^ 2)
    (hsmall : (C + K) * ε < Real.exp (-1)) :
    C * ε ^ 2 < |x ε - slow ε| := by
  by_contra! hslow
  have hh := delay_necessary x slow ε ε C K he hcomposite hslow
  rw [div_self (ne_of_gt he)] at hh
  exact (not_le_of_gt hsmall) hh

/-- A prepared family has no first-order fast term, and should be accepted. -/
theorem prepared_accepts (x slow fastResidual : ℝ → ℝ) (ε C K : ℝ)
    (hcomposite : ∀ t, |x t - slow t + fastResidual t| ≤ K * ε ^ 2)
    (hsmall : ∀ t, |fastResidual t| ≤ C * ε ^ 2) :
    ∀ t, |x t - slow t| ≤ (C + K) * ε ^ 2 := by
  intro t
  have htri := abs_add_le (x t - slow t + fastResidual t) (-fastResidual t)
  rw [abs_neg, show x t - slow t + fastResidual t + -fastResidual t = x t - slow t by ring]
    at htri
  nlinarith only [htri, hcomposite t, hsmall t]

end HoldoutBoundaryLayer
