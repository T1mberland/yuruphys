# Agent guidelines

- Work on branches; use issues for research questions and PRs for implementations.
- Keep the Lean kernel strict. Do not use `sorry`, `admit`, new global axioms,
  or unsafe shortcuts to claim a physics result.
- A named rule must have an explicit proposition as its interpretation.
- Distinguish formal, conditional, analytic and approximate conclusions.
  State exactly which model and assumptions are in scope.
- Never infer analytic convergence or an error bound from a formal series alone.
- Keep physical premises explicit; do not require model existence or
  foundational formalization for a conditional calculation. Flag inconsistent
  or overly strong assumptions when identified.
- Follow roadmap #4 one issue/PR at a time; merge after green CI and statement
  review. Each feature must serve a real worked physics example.
- Run `lake build`, the axiom audit and Python reference tests. Report failures
  or unavailable tools explicitly. Extend the audit when adding public results.
- Keep PRs small and document what is genuinely new versus existing libraries.

- Prefer the latest matching stable Lean/Mathlib release; pin both and all
  transitive dependencies. Upgrade deliberately in a PR with green CI.

- Before further QFT work, finish the classical-first roadmap in #4.
  Generate premise reports from the actual theorem types. Do not claim
  consistency merely from a checked implication or absence of a conflict diagnostic.

- Use docs/AGENT_QUICKSTART.md for new derivations and the complete
  `bash scripts/verify_classical.sh` gate. Benchmark comparisons must
  preserve exact statements and disclose shared definitions/lemmas;
  never infer performance from source-line counts alone.
