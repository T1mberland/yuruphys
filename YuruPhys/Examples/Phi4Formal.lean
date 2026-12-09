import YuruPhys.Examples.Phi4

/-!
An all-orders formal moment model for the zero-dimensional quartic theory.
An array m k n represents the coefficient of g^k in the n-th normalized
moment. It does not assert that a power series converges or represents an
integral. All coefficients are integers in this particular model.
-/

namespace YuruPhys.Phi4.Formal

abbrev Coefficients := Nat → Nat → Int

/-- The two initial even-moment normalizations at order zero and positive orders. -/
def Normalized (m : Coefficients) : Prop :=
  m 0 0 = 1 ∧ ∀ k : Nat, m (k + 1) 0 = 0

/-- Coefficientwise Schwinger–Dyson relation, at order zero and every higher order. -/
def SD (m : Coefficients) : Prop :=
  (∀ n : Nat, m 0 (n + 2) = Int.ofNat (n + 1) * m 0 n) ∧
  (∀ k n : Nat, m (k + 1) (n + 2) + m k (n + 4) =
    Int.ofNat (n + 1) * m (k + 1) n)

def formalMeaning (m : Coefficients) : Rule → Prop
  | .normalization => Normalized m
  | .schwingerDyson => SD m

/-- Gaussian moments, with zero odd moments. -/
def gaussian : Nat → Int
  | 0 => 1
  | 1 => 0
  | n + 2 => Int.ofNat (n + 1) * gaussian n

/-- Compute a new coefficient row from the preceding order, choosing
    the normalized zeroth moment and vanishing first moment. -/
def nextRow (prev : Nat → Int) : Nat → Int
  | 0 => 0
  | 1 => 0
  | n + 2 => Int.ofNat (n + 1) * nextRow prev n - prev (n + 4)

/-- Recursion on perturbation order outside recursion on moment index. -/
def coeff : Coefficients
  | 0 => gaussian
  | k + 1 => nextRow (coeff k)

theorem coeff_normalized : Normalized coeff := by
  constructor
  · simp only [coeff, gaussian]
  · intro k
    simp only [coeff, nextRow]

theorem coeff_sd_zero (n : Nat) :
    coeff 0 (n + 2) = Int.ofNat (n + 1) * coeff 0 n := by
  simp only [coeff, gaussian]

theorem coeff_sd_succ (k n : Nat) :
    coeff (k + 1) (n + 2) + coeff k (n + 4) =
      Int.ofNat (n + 1) * coeff (k + 1) n := by
  simp only [coeff, nextRow]
  omega

theorem coeff_sd : SD coeff := ⟨coeff_sd_zero, coeff_sd_succ⟩

/-- A witness that the two named formal assumptions hold simultaneously. -/
theorem formalHolds :
    Holds (formalMeaning coeff) [.normalization, .schwingerDyson] := by
  intro r _
  cases r with
  | normalization => exact coeff_normalized
  | schwingerDyson => exact coeff_sd

/-- The normalized recurrence determines all even coefficients uniquely.
    Odd coefficients are not fixed by these two assumptions alone. -/
theorem even_unique (m : Coefficients) (hn : Normalized m) (hs : SD m) :
    ∀ k j : Nat, m k (2 * j) = coeff k (2 * j) := by
  intro k
  induction k with
  | zero =>
    intro j
    induction j with
    | zero =>
      simpa only [Nat.mul_zero, coeff, gaussian] using hn.1
    | succ j ih =>
      rw [show 2 * (j + 1) = 2 * j + 2 by omega,
        hs.1 (2 * j), coeff_sd_zero, ih]
  | succ k ih =>
    intro j
    induction j with
    | zero =>
      simpa only [Nat.mul_zero, coeff, nextRow] using hn.2 k
    | succ j hj =>
      have hL := hs.2 k (2 * j)
      have hR := coeff_sd_succ k (2 * j)
      have hprev : m k (2 * j + 4) = coeff k (2 * j + 4) := by
        simpa only [show 2 * (j + 2) = 2 * j + 4 by omega] using ih (j + 2)
      rw [hj, hprev] at hL
      rw [show 2 * (j + 1) = 2 * j + 2 by omega]
      omega

theorem checked_even_unique (m : Coefficients) :
    Checked (formalMeaning m) [.normalization, .schwingerDyson]
      (∀ k j : Nat, m k (2 * j) = coeff k (2 * j)) := by
  intro h
  exact even_unique m (h .normalization (by simp)) (h .schwingerDyson (by simp))

/-- The first-order projection to the original pilot's jet model. -/
def firstJet (m : Coefficients) : Moments := fun n => ⟨m 0 n, m 1 n⟩

theorem firstJet_holds (m : Coefficients) (hn : Normalized m) (hs : SD m) :
    Holds (meaning (firstJet m)) [.normalization, .schwingerDyson] := by
  intro r _
  cases r with
  | normalization =>
    change Jet1.mk (m 0 0) (m 1 0) = Jet1.one
    simp only [Jet1.one, hn.1, hn.2 0]
  | schwingerDyson =>
    change ∀ n : Nat,
      Jet1.add (firstJet m (n + 2)) (Jet1.timesG (firstJet m (n + 4))) =
        Jet1.scale (Int.ofNat (n + 1)) (firstJet m n)
    intro n
    change Jet1.mk (m 0 (n + 2) + 0) (m 1 (n + 2) + m 0 (n + 4)) =
      Jet1.mk (Int.ofNat (n + 1) * m 0 n) (Int.ofNat (n + 1) * m 1 n)
    rw [Int.add_zero, hs.1 n, hs.2 0 n]

/-- The original two assumptions are nonvacuous as well. -/
theorem firstJet_witness :
    Holds (meaning (firstJet coeff)) [.normalization, .schwingerDyson] :=
  firstJet_holds coeff coeff_normalized coeff_sd

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem twoPoint_coefficients :
    [coeff 0 2, coeff 1 2, coeff 2 2, coeff 3 2, coeff 4 2] =
      [1, -3, 24, -297, 4896] := by decide

/-- Every model of the formal assumptions has these five two-point coefficients. -/
theorem checked_twoPoint_coefficients (m : Coefficients) :
    Checked (formalMeaning m) [.normalization, .schwingerDyson]
      ([m 0 2, m 1 2, m 2 2, m 3 2, m 4 2] = [1, -3, 24, -297, 4896]) := by
  intro h
  have hu (k : Nat) : m k 2 = coeff k 2 :=
    checked_even_unique m h k 1
  simp only [hu, twoPoint_coefficients]

end YuruPhys.Phi4.Formal
