# Physics assumption ledger (C1 / M1.3)

The initial report is generated from the Lean environment, not from a
separate hand-maintained list of formula strings. It is not a new proof
system and does not establish physical correctness.

## Usage

After building the library, put a command in a Lean source file:

    import YuruPhys
    #phys_report YuruPhys.Formal.formalIBPStep domain "formal IBP" source "docs/PHYS_STEP.md"

Use a fully qualified theorem name. Domain and source are manually supplied
annotations, not verified provenance; use an empty source string if unknown.

    set -o pipefail
    lake env lean Reports.lean | python3 scripts/physics_report.py --suite production --json-out reports.json

The Lean command emits JSON lines. The Python reader produces human-readable
output and optionally saves the same data as JSON. For your own report file,
omit the suite option. Production validation rejects known contradictions and
unapproved axioms; the separate regression suite expects named conflict
fixtures to be detected.

## What the record means

- The full theorem type, all outer binders and the final conclusion are read
  from the elaborated theorem. Formula strings are Lean pretty-printed
  expressions, not a serialized AST or proof.
- Every outer proposition binder is conservatively listed as a declared
  premise, even if the proof ignores it. Non-proposition binders, including
  typeclass parameters and data, are recorded separately. This convention
  may classify a logical side condition as a premise; it is not an exact
  dependency analysis and does not unfold hidden assumptions inside arbitrary
  structures or predicates.
- Transitive global axiom dependencies come from Lean's collectAxioms. The
  allowlist is propext, Classical.choice and Quot.sound. No admitted proofs.
- Inference status, result status, premise status and consistency status are
  separate. "no_proposition_premises" means none in the outer binder telescope,
  not a blanket certificate of physical validity.
- The first diagnostic recognizes explicit False and direct equality of two
  distinct standard Nat/Int literals, or identical syntactic expressions
  equated to different standard Nat/Int literals (including reversed equality).
  It does not solve indirect conflicts, reason over arbitrary real/complex
  values, or check compatibility of arbitrary structures. A clean diagnostic
  returns "not_assessed", never "consistent". Known contradictions are
  deliberately not labeled successful conditional physical results.

## Regression tests

    lake env lean YuruPhys/Tests/Ledger.lean | python3 scripts/physics_report.py --suite regression

The suite includes a premise-free algebra result, an unused premise, direct and
reversed conflicts, a closed false equality, an explicit False premise, an
indirect contradiction which is outside this detector, and a repeated literal
which is not contradictory. One example shows that a selected contradictory
rewrite may still be accepted by phys_step. This is precisely why the
consistency status must be separate from the kernel check.

The production report includes both Ward identities, their relative-sign
counterexample, and a formal integration-by-parts example. Existing #6
wrong-step regressions remain in CI. Future classical benchmarks should
supply their own reports and exact domains/order/side conditions.

This is a conservative first version. It does not yet enforce domain tags,
extract minimal proof dependencies or provide general consistency/model
certificates. It does not replace reviewing the exact theorem statement.

## Check the requested claim separately

A green report says what the submitted theorem establishes. It does not
say that this is the theorem the reviewer requested. For a risky
approximation, freeze the goal before examining the candidate: write
down the data preparation, observation window, quantifier order for
error constants, and accepted analytic premises.

If the goal is already written in Lean, use an ordinary type
ascription in a reviewer-owned file:

```lean
-- `pointwise_or_uniform_offer` is the solver's declaration.
example : ExpectedApproximation := pointwise_or_uniform_offer
```

Then inspect the ledger for the candidate's exact explicit premises.
A proof valid at each fixed positive time is not automatically a proof
with one constant valid for all times in an interval; a moving time
such as `t = ε` can distinguish the two. If the statements really are
equivalent but presented differently, prove a bridge instead of
rewriting the expected goal to match the submission. Keep the raw
Lean diagnostics as well as the rendered report in CI logs.

[The small verification experiment](https://github.com/T1mberland/yuruphys/blob/5840225a9fef2d4d5e006b0756ceff5c5752302797ba2a1f330e4f16af2e733b/experiments/expected-scope/README.md#verified-outcome)
checks both a uniform positive control and a pointwise substitute
that passes the ledger but is rejected by the frozen target. This is
ordinary Lean, not a change to the kernel or a judgment that a
reviewer's physical assumptions hold.

### Choose the scope check that matters for the physics

| Case | A narrower claim that may be correct | What to require separately |
| --- | --- | --- |
| [Boundary layer](https://github.com/T1mberland/yuruphys/blob/d2c8e1788a314a9c62e729cad9f1c140129bfd4869c20d06a5b62cd281fcf539/experiments/boundary-layer/README.md#scope-review-the-requested-theorem-versus-the-checked-theorem) | Second-order error at each fixed positive time. | The same constant throughout the observation window, including times that depend on the small parameter. |
| [Lattice dynamics](https://github.com/T1mberland/yuruphys/blob/f8699ca68f217ae65074e28bc12e885b7df1102791ee545ee5ae81eeab52f6a9/experiments/lattice-stability/README.md) | A small residual when a smooth wave is sampled on a spatial grid. | Stability of the actual time-stepping rule for the chosen time step and modes. |
| [Impulse with drag](https://github.com/T1mberland/yuruphys/blob/e8dc9c5b668390ae7a6bac212cb5290342b9721a05004314e20f3125234d2a17/experiments/drag-impulse/README.md) | The external force has a fixed integral as the pulse shrinks. | The pulse duration divided by the momentum relaxation time tends to zero if the approximation neglects drag during the pulse. |
| [Critical-angle optics](https://github.com/T1mberland/yuruphys/blob/58e3df5fe920505ead570e2b94cb959875f7e9b7278ecc6d35948a0a8de343b9/experiments/fresnel-critical-d08/README.md#two-parameter-scope-regression-a-nearly-index-matched-interface) | A leading reflectance correction for a fixed refractive-index ratio. | State which material parameters are fixed. If the index ratio can tend to one, test offsets proportional to the distance from grazing. |
| [Laser flash](https://github.com/T1mberland/yuruphys/blob/be88eb0f92a8556ecb10b42260e95183b125bdbb5cc29fef332ea463c4fa2b33/experiments/laser-flash-d09/README.md) | A relative truncation bound for an exact positive image series, or an impulse response for zero pulse width. | Check that the model uses that series; pin the time origin and allowed pulse width. Test relative numerical accuracy separately when the signal is exponentially small. |

For exponentially small observables, ask for **both** the analytic error target and a numerical cross-check in a well-conditioned representation. A small absolute residual or a checked bound on an idealized series cannot validate relative accuracy on measured data.

These are reviewer checks, not general built-in diagnostics. The cited
experiments distinguish formal identities, analytical premises, and
numerical controls; in particular, a numerical control is not a Lean
proof of the continuous model.
