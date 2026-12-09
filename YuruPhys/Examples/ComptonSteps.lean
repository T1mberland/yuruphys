import YuruPhys.Tactic.PhysStep
import YuruPhys.Examples.ComptonWard

namespace YuruPhys.QED

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- Incoming Ward calculation, with each step's physical premises selected. -/
theorem wardIncomingSteps (bra : V →ₗ[R] R) (u : V)
    (K F Ss Su Din Dout Ds Du : V →ₗ[R] V)
    (momentumS : K = Ds - Din)
    (momentumU : K = Dout - Du)
    (inverseS : ∀ v : V, Ss (Ds v) = v)
    (inverseU : ∀ v : V, Du (Su v) = v)
    (diracIn : Din u = 0)
    (diracOut : ∀ v : V, bra (Dout v) = 0) :
    amplitude bra u K F Ss Su = 0 := by
  have hs : sChannel bra u K F Ss = bra (F u) := by
    phys_step [sChannel, momentumS, inverseS, diracIn]
  have hu : uChannel bra u K F Su = -bra (F u) := by
    phys_step [uChannel, momentumU, inverseU, diracOut]
  calc
    amplitude bra u K F Ss Su = bra (F u) + -bra (F u) := by
      phys_step [amplitude, hs, hu]
    _ = 0 := by phys_step []

/-- Outgoing Ward calculation, with the opposite inverse sides. -/
theorem wardOutgoingSteps (bra : V →ₗ[R] R) (u : V)
    (E K Ss Su Din Dout Ds Du : V →ₗ[R] V)
    (momentumS : K = Ds - Dout)
    (momentumU : K = Din - Du)
    (inverseS : ∀ v : V, Ds (Ss v) = v)
    (inverseU : ∀ v : V, Su (Du v) = v)
    (diracIn : Din u = 0)
    (diracOut : ∀ v : V, bra (Dout v) = 0) :
    amplitude bra u E K Ss Su = 0 := by
  have hs : sChannel bra u E K Ss = bra (E u) := by
    phys_step [sChannel, momentumS, inverseS, diracOut]
  have hu : uChannel bra u E K Su = -bra (E u) := by
    phys_step [uChannel, momentumU, inverseU, diracIn]
  calc
    amplitude bra u E K Ss Su = bra (E u) + -bra (E u) := by
      phys_step [amplitude, hs, hu]
    _ = 0 := by phys_step []

end YuruPhys.QED

namespace YuruPhys.Formal

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- An unresolved formal integration-by-parts rule is a named local premise.
    This verifies the following algebra, not the integration rule or the
    existence of a path integral. -/
theorem formalIBPStep (expect : V →ₗ[R] R) (deriv drift : V →ₗ[R] V)
    (f : V) (formalIBP : ∀ x : V, expect (deriv x - drift x) = 0) :
    expect (deriv f) = expect (drift f) := by
  calc
    expect (deriv f) = expect (deriv f - drift f) + expect (drift f) := by
      phys_step []
    _ = expect (drift f) := by phys_step [formalIBP]

end YuruPhys.Formal
