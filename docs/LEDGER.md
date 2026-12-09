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

## Optional: expand a named statement for review

If a theorem type is a named predicate such as `StartupScope startup`,
the default command lists the literal outer binders. It can thus report
zero even if expanding the named statement exposes conditions. Run:

    #phys_report_unfold MyProject.startup_scope via MyProject.StartupScope domain "resonator startup" source "note.md"

Give the fully qualified name of the outer definition after `via`.
Only that definition is unfolded, one step. If it is not the head of
the actual theorem type, the command reports an error instead of guessing.
The original theorem type is kept and the JSON policy is marked
`conservative_one_named_outer_definition`. The command does not further
expand the conclusion (such as a negation), search inside structures or
arbitrary embedded propositions, or verify the assumptions. Use one reporting mode per
declaration in a single report stream; the renderer rejects duplicates.
Existing reports and the production suite keep the literal policy. The
regression suite checks that a named scope can expose a premise and that
an explicit False premise is still flagged after expansion. It also checks
that a negated conclusion remains a conclusion rather than turning into an
apparent physical premise.

The [resonator reproduction](https://github.com/T1mberland/yuruphys/actions/runs/48402306874/job/148655040500)
shows 0 premises in the literal named statement, 5 in the explicit
statement, and 5 after opt-in reduction.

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
