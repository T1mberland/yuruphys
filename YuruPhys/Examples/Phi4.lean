import YuruPhys.Kernel

/-!
Zero-dimensional quartic field theory. The conditional formal first-order
coefficient identity is not an analytic asymptotic expansion theorem.
-/

namespace YuruPhys.Phi4

/-- A first-order jet a + b*g, with integer coefficients. -/
structure Jet1 where
  c0 : Int
  c1 : Int
  deriving Repr, DecidableEq

namespace Jet1

def one : Jet1 := ⟨1, 0⟩
def add (a b : Jet1) : Jet1 := ⟨a.c0 + b.c0, a.c1 + b.c1⟩
def timesG (a : Jet1) : Jet1 := ⟨0, a.c0⟩
def scale (n : Int) (a : Jet1) : Jet1 := ⟨n * a.c0, n * a.c1⟩

end Jet1

abbrev Moments := Nat → Jet1

inductive Rule where
  | normalization
  | schwingerDyson
  deriving Repr, DecidableEq

/-- Interpret named obligations in a specific model of formal moments. -/
def meaning (m : Moments) : Rule → Prop
  | .normalization => m 0 = Jet1.one
  | .schwingerDyson => ∀ n : Nat,
      Jet1.add (m (n + 2)) (Jet1.timesG (m (n + 4))) =
        Jet1.scale (Int.ofNat (n + 1)) (m n)

def TwoPoint (m : Moments) : Prop := (m 2).c0 = 1 ∧ (m 2).c1 = -3

theorem twoPoint (m : Moments) :
    Checked (meaning m) [.normalization, .schwingerDyson] (TwoPoint m) := by
  intro h
  have hnorm : m 0 = Jet1.one := h .normalization (by simp)
  have hsd : ∀ n : Nat,
      Jet1.add (m (n + 2)) (Jet1.timesG (m (n + 4))) =
        Jet1.scale (Int.ofNat (n + 1)) (m n) := h .schwingerDyson (by simp)
  have h00 : (m 0).c0 = 1 := congrArg Jet1.c0 hnorm
  have h01 : (m 0).c1 = 0 := congrArg Jet1.c1 hnorm
  have h20 : (m 2).c0 + 0 = 1 * (m 0).c0 := congrArg Jet1.c0 (hsd 0)
  have h40 : (m 4).c0 + 0 = 3 * (m 2).c0 := congrArg Jet1.c0 (hsd 2)
  have h21 : (m 2).c1 + (m 4).c0 = 1 * (m 0).c1 :=
    congrArg Jet1.c1 (hsd 0)
  change (m 2).c0 = 1 ∧ (m 2).c1 = -3
  constructor <;> omega

theorem twoPointOfIdentities (m : Moments)
    (hn : meaning m .normalization) (hs : meaning m .schwingerDyson) :
    TwoPoint m := by
  exact Checked.close (Checked.dischargeHead hs (Checked.dischargeHead hn (twoPoint m)))

end YuruPhys.Phi4
