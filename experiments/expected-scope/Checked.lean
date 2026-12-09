import YuruPhys

namespace ExpectedScope

/-- Reviewer-owned goals, specified separately from the candidate proof. -/
def Pointwise (err : ℝ → ℝ → ℝ) : Prop :=
  ∀ t : ℝ, 0 < t → t ≤ 2 → ∃ C : ℝ,
    ∀ ε : ℝ, 0 < ε → ε ≤ 1 → |err ε t| ≤ C * ε ^ 2

def Uniform (err : ℝ → ℝ → ℝ) : Prop :=
  ∃ C : ℝ, ∀ ε : ℝ, 0 < ε → ε ≤ 1 →
    ∀ t : ℝ, 0 ≤ t → t ≤ 2 → |err ε t| ≤ C * ε ^ 2

noncomputable def bad (ε t : ℝ) : ℝ := ε ^ 2 / t
def good (ε _ : ℝ) : ℝ := ε ^ 2

theorem pointwise_bad : Pointwise bad := by
  intro t ht _
  refine ⟨t⁻¹, ?_⟩
  intro ε _ _
  unfold bad
  rw [abs_of_nonneg (div_nonneg (sq_nonneg ε) ht.le), div_eq_mul_inv, mul_comm]

theorem uniform_good : Uniform good := by
  refine ⟨1, ?_⟩
  intro ε _ _ t _ _
  simp [good, abs_of_nonneg (sq_nonneg ε)]

-- The ordinary Lean ascription is the check; the ledger still reports both.
example : Uniform good := uniform_good

#phys_report ExpectedScope.pointwise_bad domain "approximation" source "experiments/expected-scope/README.md"
#phys_report ExpectedScope.uniform_good domain "approximation" source "experiments/expected-scope/README.md"

end ExpectedScope
