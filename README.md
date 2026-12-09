# yuruphys

**Strict logic, relaxed physics.** A Lean-based experimental workspace for
checking formal and conditional physics calculations while making unresolved
physical or analytic assumptions explicit.

## Design

- Keep Lean's trusted kernel unchanged. No global physics axioms or admitted proofs.
- Interpret every named physical rule as an ordinary Lean proposition.
- Carry assumptions through derivations and discharge them when justified.
- Distinguish exact formal algebra, conditional implications, analytic
  realization, and controlled approximation. Never infer analytic convergence
  merely from formal perturbation theory.
- Reuse existing Lean/Mathlib/Physlib infrastructure where appropriate.

The first milestone is a small assumption-context API and a zero-dimensional
quartic-theory example. This is an experimental project, not a claim of
constructive QFT or a new proof calculus.

See [design notes](docs/DESIGN.md) once the initial prototype is merged.
