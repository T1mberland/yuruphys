# Agent quickstart: checked physics derivations

Goal: verify the deduction without hiding mathematical or physical
assumptions. Start from a textbook derivation, not an invented theorem
that merely assumes its desired conclusion.

1. Read the relevant worked example and the exact statements in
   YuruPhys/Examples. Identify the parameter, domain, and intended
   conclusion (exact equality, formal order, actual residual, weak
   identity, asymptotic statement). These are not interchangeable.
2. Translate into ordinary Lean propositions. Give unresolved physical
   and analytic rules meaningful local binder names and actual types.
   Keep integrability, nonzero denominators, boundary and remainder
   requirements explicit. Prefer already proved Mathlib/yuruphys facts
   over new hypotheses.
3. Use the appropriate scoped rule: EqMod for formal truncation and
   order loss, genuine distributions for delta, ordinary real integrals
   for normalization. Use phys_step only for its supported restricted
   algebraic fragment; ordinary Lean tactics are still available.
4. Verify each intermediate result. On failure inspect the actual goal
   and the allowed rule. Repair a sign, precision, missing justified
   hypothesis or domain mismatch; never use admission, global physical
   axioms, or strengthen the premise to the conclusion just to pass CI.
5. Add a #phys_report command for the fully qualified theorem, with
   domain and source annotations. Run the report and audit. Distinguish
   kernel-checked inference from assumed premises and consistency
   assessment. Add an invalid-operation regression or explain why the
   checker cannot detect the specific error.
6. Run the release gate and report actual CI, exact assumptions,
   remaining obligations and unsupported claims. No green status until
   verified; no claim of physical validity merely from a green proof.

Example: after a formal pendulum calculation you have a third-order
congruence of X*p and X*q. Use EqMod.cancelX (n := 2) to obtain a
second-order congruence. Do not rewrite p=q or claim that an actual
real-valued trajectory converges. See Benchmark.lean for the matched
proof bodies and the separate cross-domain misuse tests.

## Copyable prompt for a new task

    Translate the supplied derivation into a typed Lean theorem.
    Keep the original physical model and scope. List every unproved
    premise by name and type. Use proved rules where available. Verify
    each step using the appropriate formal/analytic/weak domain.
    Preserve approximation orders and explicit side conditions.
    Produce a short checked script, premise report, and at least one
    negative test. Run CI; repair the proof or report the exact blocker
    without changing the theorem silently. Never use admissions or
    new global physical axioms. Distinguish proof status, premise
    status and consistency assessment. Report only measured metrics.

The agent may use ordinary Lean tactics in addition to the restricted
step tactic. This is not a separate trusted kernel or a guarantee
against all contradictions.
