import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.Tactic.Ring

/-!
Finite formal expressions in one parameter X. EqMod n p q means equality
of all coefficients below n (the difference is divisible by X^n). It is
not an analytic big-O assertion. The order is explicit in the proposition.
No cancellation of X at unchanged precision, nor arbitrary substitution.
-/

open Polynomial

namespace YuruPhys.Perturbation

variable {R : Type*} [CommRing R]

def EqMod (n : ℕ) (p q : R[X]) : Prop :=
  ∃ r : R[X], p = q + X ^ n * r

namespace EqMod

variable {n m k : ℕ} {p q s p' q' : R[X]}

theorem refl (n : ℕ) (p : R[X]) : EqMod n p p :=
  ⟨0, by simp⟩

theorem ofEq (n : ℕ) (h : p = q) : EqMod n p q := by
  subst p
  exact refl n q

theorem symm (h : EqMod n p q) : EqMod n q p := by
  obtain ⟨r, hr⟩ := h
  refine ⟨-r, ?_⟩
  rw [hr] <;> ring

theorem trans (h : EqMod n p q) (h' : EqMod n q s) : EqMod n p s := by
  obtain ⟨r, hr⟩ := h
  obtain ⟨t, ht⟩ := h'
  refine ⟨r + t, ?_⟩
  rw [hr, ht] <;> ring

theorem add (hp : EqMod n p p') (hq : EqMod n q q') :
    EqMod n (p + q) (p' + q') := by
  obtain ⟨r, hr⟩ := hp
  obtain ⟨t, ht⟩ := hq
  refine ⟨r + t, ?_⟩
  rw [hr, ht] <;> ring

theorem mul (hp : EqMod n p p') (hq : EqMod n q q') :
    EqMod n (p * q) (p' * q') := by
  obtain ⟨r, hr⟩ := hp
  obtain ⟨t, ht⟩ := hq
  refine ⟨p' * t + r * q' + X ^ n * r * t, ?_⟩
  rw [hr, ht] <;> ring

theorem coeff_eq (h : EqMod n p q) (hk : k < n) :
    p.coeff k = q.coeff k := by
  obtain ⟨r, hr⟩ := h
  rw [hr, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul',
    if_neg (Nat.not_le_of_gt hk), add_zero]

/-- The explicit remainder formulation is exactly equality of low coefficients. -/
theorem iff_coeff :
    EqMod n p q ↔ ∀ k < n, p.coeff k = q.coeff k := by
  constructor
  · intro h k hk
    exact coeff_eq h hk
  · intro h
    have hd : (X : R[X]) ^ n ∣ p - q := Polynomial.X_pow_dvd_iff.mpr
      (fun k hk => by rw [Polynomial.coeff_sub, h k hk, sub_self])
    obtain ⟨r, hr⟩ := hd
    refine ⟨r, ?_⟩
    calc
      p = (p - q) + q := by ring
      _ = q + X ^ n * r := by rw [hr] <;> ring

/-- Forget precision, never create it. -/
theorem weaken (h : EqMod n p q) (hm : m ≤ n) : EqMod m p q :=
  iff_coeff.mpr (fun k hk => coeff_eq h (lt_of_lt_of_le hk hm))

/-- Multiplication by the named small parameter raises precision by one. -/
theorem mulX (h : EqMod n p q) : EqMod (n + 1) (X * p) (X * q) := by
  obtain ⟨r, hr⟩ := h
  refine ⟨r, ?_⟩
  rw [hr, pow_succ] <;> ring

/-- Cancel the common formal parameter, losing exactly one guaranteed order.
No division by a real number is involved. X is injective even over a ring
with zero divisors, by the coefficient shift identity. -/
theorem cancelX (h : EqMod (n + 1) (X * p) (X * q)) : EqMod n p q := by
  obtain ⟨r, hr⟩ := h
  have hf : X * p = X * (q + X ^ n * r) := by
    calc
      X * p = X * q + X ^ (n + 1) * r := hr
      _ = X * (q + X ^ n * r) := by rw [pow_succ] <;> ring
  refine ⟨r, Polynomial.ext ?_⟩
  intro k
  simpa only [Polynomial.coeff_X_mul] using
    congrArg (fun z : R[X] => z.coeff (k + 1)) hf

/-- Substitution preserves the order only when the new expression has zero
constant term, here supplied by an explicit X-factor witness. -/
theorem comp (h : EqMod n p q) (hs : ∃ t : R[X], s = X * t) :
    EqMod n (p.comp s) (q.comp s) := by
  obtain ⟨r, hr⟩ := h
  obtain ⟨t, ht⟩ := hs
  refine ⟨t ^ n * r.comp s, ?_⟩
  calc
    p.comp s = (q + X ^ n * r).comp s :=
      congrArg (fun z : R[X] => z.comp s) hr
    _ = q.comp s + X ^ n * (t ^ n * r.comp s) := by
      rw [Polynomial.add_comp, Polynomial.mul_comp, Polynomial.pow_comp,
        Polynomial.X_comp, ht, mul_pow] <;> ring

/-- Coefficientwise operations (e.g. time derivatives of coefficient
functions) preserve precision if they act on each coefficient as stated.
This is not a theorem about differentiating an analytic remainder. -/
theorem coefficientwise (D : R → R) {dp dq : R[X]}
    (h : EqMod n p q)
    (hp : ∀ k : ℕ, dp.coeff k = D (p.coeff k))
    (hq : ∀ k : ℕ, dq.coeff k = D (q.coeff k)) :
    EqMod n dp dq := by
  apply iff_coeff.mpr
  intro k hk
  rw [hp, hq, coeff_eq h hk]

/-- A coefficientwise operator annihilating zero commutes with X-scaling.
In mechanics, time differentiation treats the expansion parameter as fixed. -/
theorem coefficientwise_mulX (D : R → R) (hzero : D 0 = 0)
    {dp dxp : R[X]}
    (hp : ∀ k : ℕ, dp.coeff k = D (p.coeff k))
    (hxp : ∀ k : ℕ, dxp.coeff k = D ((X * p).coeff k)) :
    dxp = X * dp := by
  apply Polynomial.ext
  intro k
  cases k with
  | zero => simp only [hxp, Polynomial.coeff_X_mul_zero, hzero]
  | succ k => simp only [hxp, Polynomial.coeff_X_mul, hp]

/-- Reuse Mathlib's formal-power-series truncation; no custom coefficient engine. -/
noncomputable def truncate (n : ℕ) (p : R[X]) : R[X] :=
  PowerSeries.trunc n (p : PowerSeries R)

theorem truncate_eqMod (n : ℕ) (p : R[X]) : EqMod n p (truncate n p) := by
  apply iff_coeff.mpr
  intro k hk
  simp [truncate, PowerSeries.coeff_trunc, hk]

end EqMod
end YuruPhys.Perturbation
