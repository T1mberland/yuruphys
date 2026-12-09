import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic.NormNum

/-!
# Compton scattering: the two tree-level Ward identities

Abstract linear maps keep the factor order of the usual QED amplitudes.
Momentum identities, on-shell equations and propagator inverse relations
are explicit local premises. No construction of a QED model is needed.
See docs/COMPTON.md for the momentum and sign conventions.
-/

namespace YuruPhys.QED

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- Stripped s-channel amplitude: bar(u') E' S_s E u. -/
def sChannel (bra : V →ₗ[R] R) (u : V) (E F Ss : V →ₗ[R] V) : R :=
  bra (F (Ss (E u)))

/-- Stripped u-channel amplitude: bar(u') E S_u E' u. -/
def uChannel (bra : V →ₗ[R] R) (u : V) (E F Su : V →ₗ[R] V) : R :=
  bra (E (Su (F u)))

def amplitude (bra : V →ₗ[R] R) (u : V) (E F Ss Su : V →ₗ[R] V) : R :=
  sChannel bra u E F Ss + uChannel bra u E F Su

/-- Incoming polarization replacement in the s-channel. -/
theorem incoming_s (bra : V →ₗ[R] R) (u : V)
    (K F Ss Ds Din : V →ₗ[R] V)
    (hk : K = Ds - Din)
    (hs : ∀ v : V, Ss (Ds v) = v)
    (hin : Din u = 0) :
    sChannel bra u K F Ss = bra (F u) := by
  calc
    sChannel bra u K F Ss =
        bra (F (Ss (Ds u))) - bra (F (Ss (Din u))) := by
      simp [sChannel, hk, map_sub]
    _ = bra (F u) := by simp [hs, hin]

/-- Incoming polarization replacement in the u-channel. -/
theorem incoming_u (bra : V →ₗ[R] R) (u : V)
    (K F Su Dout Du : V →ₗ[R] V)
    (hk : K = Dout - Du)
    (hu : ∀ v : V, Du (Su v) = v)
    (hout : ∀ v : V, bra (Dout v) = 0) :
    uChannel bra u K F Su = -bra (F u) := by
  calc
    uChannel bra u K F Su =
        bra (Dout (Su (F u))) - bra (Du (Su (F u))) := by
      simp [uChannel, hk, map_sub]
    _ = -bra (F u) := by simp [hu, hout]

/-- Outgoing polarization replacement in the s-channel. -/
theorem outgoing_s (bra : V →ₗ[R] R) (u : V)
    (E K Ss Ds Dout : V →ₗ[R] V)
    (hk : K = Ds - Dout)
    (hs : ∀ v : V, Ds (Ss v) = v)
    (hout : ∀ v : V, bra (Dout v) = 0) :
    sChannel bra u E K Ss = bra (E u) := by
  calc
    sChannel bra u E K Ss =
        bra (Ds (Ss (E u))) - bra (Dout (Ss (E u))) := by
      simp [sChannel, hk, map_sub]
    _ = bra (E u) := by simp [hs, hout]

/-- Outgoing polarization replacement in the u-channel. -/
theorem outgoing_u (bra : V →ₗ[R] R) (u : V)
    (E K Su Din Du : V →ₗ[R] V)
    (hk : K = Din - Du)
    (hu : ∀ v : V, Su (Du v) = v)
    (hin : Din u = 0) :
    uChannel bra u E K Su = -bra (E u) := by
  calc
    uChannel bra u E K Su =
        bra (E (Su (Din u))) - bra (E (Su (Du u))) := by
      simp [uChannel, hk, map_sub]
    _ = -bra (E u) := by simp [hu, hin]

/-- Ward identity with the incoming polarization replaced by its momentum. -/
theorem wardIncoming (bra : V →ₗ[R] R) (u : V)
    (K F Ss Su Din Dout Ds Du : V →ₗ[R] V)
    (momentumS : K = Ds - Din)
    (momentumU : K = Dout - Du)
    (inverseS : ∀ v : V, Ss (Ds v) = v)
    (inverseU : ∀ v : V, Du (Su v) = v)
    (diracIn : Din u = 0)
    (diracOut : ∀ v : V, bra (Dout v) = 0) :
    amplitude bra u K F Ss Su = 0 := by
  unfold amplitude
  rw [incoming_s bra u K F Ss Ds Din momentumS inverseS diracIn,
      incoming_u bra u K F Su Dout Du momentumU inverseU diracOut]
  simp

/-- Ward identity with the outgoing polarization replaced by its momentum. -/
theorem wardOutgoing (bra : V →ₗ[R] R) (u : V)
    (E K Ss Su Din Dout Ds Du : V →ₗ[R] V)
    (momentumS : K = Ds - Dout)
    (momentumU : K = Din - Du)
    (inverseS : ∀ v : V, Ds (Ss v) = v)
    (inverseU : ∀ v : V, Su (Du v) = v)
    (diracIn : Din u = 0)
    (diracOut : ∀ v : V, bra (Dout v) = 0) :
    amplitude bra u E K Ss Su = 0 := by
  unfold amplitude
  rw [outgoing_s bra u E K Ss Ds Dout momentumS inverseS diracOut,
      outgoing_u bra u E K Su Din Du momentumU inverseU diracIn]
  simp

/-- A wrong relative sign is not a consequence of the original incoming
    premises: there is a one-dimensional integer counterexample.
    This is only an algebraic regression test, not a physical QED model. -/
theorem wrongSign_counterexample :
    ∃ (bra : ℤ →ₗ[ℤ] ℤ) (u : ℤ)
      (K F Ss Su Din Dout Ds Du : ℤ →ₗ[ℤ] ℤ),
      K = Ds - Din ∧ K = Dout - Du ∧
      (∀ v : ℤ, Ss (Ds v) = v) ∧ (∀ v : ℤ, Du (Su v) = v) ∧
      Din u = 0 ∧ (∀ v : ℤ, bra (Dout v) = 0) ∧
      amplitude bra u K F Ss Su = 0 ∧
      sChannel bra u K F Ss - uChannel bra u K F Su = 2 := by
  let I : ℤ →ₗ[ℤ] ℤ := LinearMap.id
  refine ⟨I, 1, I, I, I, -I, 0, 0, I, -I, ?_⟩
  norm_num [I, amplitude, sChannel, uChannel]

end YuruPhys.QED
