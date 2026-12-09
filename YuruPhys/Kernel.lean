import Lean

/-! Explicit assumption contexts; no global physics axioms. -/

namespace YuruPhys

/-- All named assumptions in a context hold under a model interpretation. -/
def Holds {Rule : Type} (meaning : Rule → Prop) (rules : List Rule) : Prop :=
  ∀ r, r ∈ rules → meaning r

/-- Conditional certificate; the context is conservative, not necessarily minimal. -/
def Checked {Rule : Type} (meaning : Rule → Prop) (rules : List Rule)
    (P : Prop) : Prop := Holds meaning rules → P

namespace Checked

variable {Rule : Type} {meaning : Rule → Prop}
variable {rs ss : List Rule} {P Q : Prop}

theorem pure (hp : P) : Checked meaning [] P := fun _ => hp

theorem assume (r : Rule) : Checked meaning [r] (meaning r) := by
  intro h
  exact h r (by simp)

theorem map (h : Checked meaning rs P) (f : P → Q) : Checked meaning rs Q :=
  fun hs => f (h hs)

theorem combine (hp : Checked meaning rs P) (hq : Checked meaning ss Q) :
    Checked meaning (rs ++ ss) (P ∧ Q) := by
  intro hs
  exact ⟨hp (fun r hr => hs r (List.mem_append.mpr (Or.inl hr))),
    hq (fun r hr => hs r (List.mem_append.mpr (Or.inr hr)))⟩

theorem dischargeHead {r : Rule} (hr : meaning r)
    (h : Checked meaning (r :: rs) P) : Checked meaning rs P := by
  intro hs
  apply h
  intro s hmem
  rcases List.mem_cons.mp hmem with heq | htail
  · subst s
    exact hr
  · exact hs s htail

theorem close (h : Checked meaning [] P) : P := by
  apply h
  intro r hr
  simp at hr

end Checked
end YuruPhys
