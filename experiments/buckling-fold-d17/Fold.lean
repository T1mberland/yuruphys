import Mathlib

namespace D17

noncomputable def V (s e x : ℝ) : ℝ := s * x^2 / 2 - x^4 / 4 - e * x

theorem stationarity (q : ℝ) :
    HasDerivAt (V (3*q^2) (2*q^3)) 0 q := by
  have hid := hasDerivAt_id' q
  have h := ((((hid.pow 2).const_mul (3*q^2)).div_const 2).sub
    ((hid.pow 4).div_const 4)).sub (hid.const_mul (2*q^3))
  change HasDerivAt (fun x : ℝ => 3*q^2*x^2/2 - x^4/4 - 2*q^3*x) 0 q
  convert h using 1 <;> norm_num <;> ring

-- Certifies scalar fold-point loss, not shell modeling or the entire branch.
theorem fold_point_loss (q : ℝ) (hq : 0 < q) :
    ∀ δ : ℝ, 0 < δ → ∃ h : ℝ, 0 < h ∧ h < δ ∧
      V (3*q^2) (2*q^3) (q+h) < V (3*q^2) (2*q^3) q := by
  intro δ hδ
  let h := δ / 2
  have hh : 0 < h := by dsimp [h]; linarith
  have hsmall : h < δ := by dsimp [h]; linarith
  refine ⟨h, hh, hsmall, sub_neg.mp ?_⟩
  calc
    V (3*q^2) (2*q^3) (q+h) - V (3*q^2) (2*q^3) q =
        -(q*h^3) - h^4/4 := by unfold V; ring
    _ < 0 := by
      have h₃ : 0 < q*h^3 := mul_pos hq (pow_pos hh 3)
      have h₄ : 0 ≤ h^4 := pow_nonneg hh.le 4
      linarith

-- Reviewer target, kept separate from the submitted declarations.
def ExpectedFold : Prop := ∀ q : ℝ, 0 < q →
  HasDerivAt (V (3*q^2) (2*q^3)) 0 q ∧
  ∀ δ : ℝ, 0 < δ → ∃ h : ℝ, 0 < h ∧ h < δ ∧
    V (3*q^2) (2*q^3) (q+h) < V (3*q^2) (2*q^3) q

example : ExpectedFold := fun q hq => ⟨stationarity q, fold_point_loss q hq⟩

#print axioms stationarity
#print axioms fold_point_loss

end D17
