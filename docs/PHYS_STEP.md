# Checked physics steps (M1.2)

`phys_step [rules...]` checks a single equality (or an applicable
proposition) using a fixed, small list of standard algebraic simp lemmas
and the explicitly selected rewrite rules. It is a thin macro for
`simp only [...]; done`, not a new logic or a symbolic physics engine.
It does not automatically use all local hypotheses or invent premises.
Standard Lean error diagnostics show the unsolved goal at the failing step.
Explicitly named local premises are ordinary theorem parameters.

## Compton example: before and after

The M1.1 incoming s-channel proof expanded both terms by hand:

    calc
      sChannel bra u K F Ss =
          bra (F (Ss (Ds u))) - bra (F (Ss (Din u))) := by
        simp [sChannel, hk, map_sub]
      _ = bra (F u) := by simp [hs, hin]

The same channel can now be checked in one step, retaining the original
typed hypotheses:

    have hs : sChannel bra u K F Ss = bra (F u) := by
      phys_step [sChannel, momentumS, inverseS, diracIn]

For the u-channel use momentumU, inverseU and diracOut instead.
The final calc block combines the two separately checked contributions.
This avoids using both incompatible rewrite orientations for K at once:
their equalities are not contradictory, but each is useful in a different
channel. The original expanded proof remains available in ComptonWard.lean.
Both new proofs retain the exact original six physical hypotheses.

## Unresolved physical assumptions

For a formal expectation, declare an integration-by-parts premise with its
precise type, e.g.

    formalIBP : ∀ x : V, expect (deriv x - drift x) = 0

The example formalIBPStep then checks the conclusion
expect (deriv f) = expect (drift f). No integral has been constructed and
the premise is not automatically true. Its exact statement is visible in
the theorem signature. Neither a global axiom nor a proof admission is used.
A structured automatic premise ledger is the next task (#7).

## Consistency and trust boundary

A local contradictory context entails any proposition in Lean. Restricting
the simplifier reduces accidental use of unrelated premises, but cannot
ensure that selected rewrite rules are consistent. For instance, an
explicit rule 0 = 1 can justify false equalities. Do not treat a successful
conditional proof as evidence that a set of physics premises is consistent.
Assumption consistency is not assessed by this tactic. The #7 roadmap
requires explicit statuses and limited conflict diagnostics.

The regression file includes a wrong-sign calculation and a deliberate
False-premise example to test that an unselected contradiction is not
automatically used by the tactic. Ordinary Lean remains available; there
is no claimed paraconsistent logic or general non-explosion guarantee.

## Run

    lake build
    lake env lean Audit.lean
    lake env lean YuruPhys/Tests/PhysStep.lean

The implementation is in YuruPhys/Tactic/PhysStep.lean; the worked examples
are in YuruPhys/Examples/ComptonSteps.lean and regression tests are in
YuruPhys/Tests/PhysStep.lean. The first draft awaits CI verification.
