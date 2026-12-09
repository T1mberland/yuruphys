# Agent guidelines

- Work on branches; use issues for research questions and PRs for implementations.
- Keep the Lean kernel strict. Do not use `sorry`, `admit`, new global axioms,
  or unsafe shortcuts to claim a physics result.
- A named rule must have an explicit proposition as its interpretation.
- Distinguish formal, conditional, analytic and approximate conclusions.
  State exactly which model and assumptions are in scope.
- Never infer analytic convergence or an error bound from a formal series alone.
- Review nonvacuity/compatibility of assumptions; add witnesses when feasible.
- Run `lake build`, the axiom audit and Python reference tests. Report failures
  or unavailable tools explicitly. Extend the audit when adding public results.
- Keep PRs small and document what is genuinely new versus existing libraries.
