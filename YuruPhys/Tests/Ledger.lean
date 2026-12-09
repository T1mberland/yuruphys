import YuruPhys

namespace YuruPhys.LedgerTests

theorem exactAlgebra (x : Int) : x + 0 = x := by simp

-- Conservative reporting must keep even the unused premise.
theorem unusedRule (x : Int) (_extra : x = 1) : x + 0 = x := by simp

-- Explicitly selected rewriting can succeed in a contradictory context.
-- The report must flag the context rather than label the result unconditional.
theorem directConflict (x : Int) (_zero : x = 0) (one : x = 1) :
    x = 1 := by phys_step [one]

theorem reversedConflict (x : Nat) (_zero : 0 = x) (one : x = 1) :
    x = 1 := one

theorem closedConflict (bad : (0 : Int) = 1) : (0 : Int) = 1 := bad

theorem falsePremise (bad : False) : (0 : Int) = 1 := bad.elim

-- The deliberately limited detector is not a general solver. The report
-- must say not_assessed here, never "consistent".
theorem indirectConflict (x y : Int) (_xy : x = y) (_y0 : y = 0)
    (x1 : x = 1) : x = 1 := x1

-- Reusing the same literal with the same expression is not a conflict.
theorem duplicateValue (x : Int) (_same : x = -2) (h : -2 = x) :
    x = -2 := h.symm

def WrappedAlgebra : Prop := ∀ x : Int, x = 1 → x + 0 = x

theorem wrappedLiteral : WrappedAlgebra := unusedRule
theorem unfoldedLiteral : WrappedAlgebra := unusedRule

def WrappedFalse : Prop := False → (0 : Int) = 1

theorem unfoldedFalse : WrappedFalse := falsePremise

def WrappedNegation : Prop := ¬ ((0 : Int) = 1)

theorem unfoldedNegation : WrappedNegation := by
  show ¬ ((0 : Int) = 1)
  decide

end YuruPhys.LedgerTests

#phys_report YuruPhys.LedgerTests.exactAlgebra domain "regression" source ""
#phys_report YuruPhys.LedgerTests.unusedRule domain "regression" source ""
#phys_report YuruPhys.LedgerTests.directConflict domain "regression" source ""
#phys_report YuruPhys.LedgerTests.reversedConflict domain "regression" source ""
#phys_report YuruPhys.LedgerTests.closedConflict domain "regression" source ""
#phys_report YuruPhys.LedgerTests.falsePremise domain "regression" source ""
#phys_report YuruPhys.LedgerTests.indirectConflict domain "regression" source ""
#phys_report YuruPhys.LedgerTests.duplicateValue domain "regression" source ""
#phys_report YuruPhys.LedgerTests.wrappedLiteral domain "regression" source ""
#phys_report_unfold YuruPhys.LedgerTests.unfoldedLiteral via YuruPhys.LedgerTests.WrappedAlgebra domain "regression" source ""
#phys_report_unfold YuruPhys.LedgerTests.unfoldedFalse via YuruPhys.LedgerTests.WrappedFalse domain "regression" source ""
#phys_report_unfold YuruPhys.LedgerTests.unfoldedNegation via YuruPhys.LedgerTests.WrappedNegation domain "regression" source ""

/-- error: requested outer definition YuruPhys.LedgerTests.WrappedAlgebra does not match theorem type
  YuruPhys.LedgerTests.WrappedNegation -/
#guard_msgs in
#phys_report_unfold YuruPhys.LedgerTests.unfoldedNegation via YuruPhys.LedgerTests.WrappedAlgebra domain "" source ""
