# Does a checked approximation match the requested one?

A small follow-up to the damped-oscillator observation-window example. A
correct pointwise estimate for an error of the form ε²/t, at each t>0,
does not establish a uniform estimate on 0≤t≤2: use t=ε. The existing
report should correctly accept the pointwise proof as a theorem, but it
has no knowledge of a separate requested type and cannot by itself
reject the pointwise theorem as the wrong deliverable.

Test two certificates against a reviewer-owned expected type, kept
separate from the solver's result. The plain Lean ascription
`example : Uniform good := uniform_good` is the positive control. A
matching check for the pointwise substitute should fail despite its
successful standalone report. Read the error, not just the exit code.

No new parser, library code, or dependencies. This is a deliberately
seeded mismatch based on D02, not evidence that an independent AI made
the same mistake. It tests definitional type checking, not an equivalence
checker: legitimately different formulations may require a separate
proved bridge, and a poorly specified expected type is still poorly
specified.

## Verified outcome

[CI succeeded](https://github.com/T1mberland/yuruphys/actions/runs/48313004003/job/148334872617) on the tested commit. Both the pointwise and uniform witnesses were kernel-checked and accepted by the ledger as the statements they actually prove. The positive uniform type check succeeded. With the unchanged uniform target for the pointwise witness, Lean reported `Type mismatch`, actual type `ExpectedScope.Pointwise ExpectedScope.bad`, expected type `ExpectedScope.Uniform ExpectedScope.bad`. The full CI gate accepts that rejection as the required negative control.

The difference is not stronger proof automation: the reviewer owns the expected proposition, vanilla Lean compares against it, and the report shows the candidate's explicit premises. Preserve the raw Lean output alongside rendered reports; the first test run had a noncomputable Real-division definition, whose unrelated diagnostic was obscured by piping directly to the renderer.
