# Research design

## Goal

Make physics-style reasoning machine-checkable without first solving every
analytic existence or convergence problem. Keep the trusted Lean kernel strict;
relax the requirements on the physical premises, not the validity of deduction.

## Semantic boundary

- Exact formal computation: identities in a specified algebraic model.
- Conditional computation: a theorem whose explicit context implies its conclusion.
- Analytic realization: a separate bridge from formal objects to analytic ones.
- Approximation: a theorem with a stated remainder or a named, unresolved premise.
- Heuristic suggestion: research text, not a verified theorem.

The first API is only ordinary implication indexed by a list of named rules.
It tracks a conservative context, not actual minimal dependencies. Global
Lean axioms and other theorem parameters must be inspected separately.
The audit checks designated declarations, not all declarations. A contradictory
context proves anything, so compatibility or model witnesses are important.
Do not introduce global physical axioms, admitted proofs, or rules that turn
unverified heuristic claims into unconditional Lean propositions.

## Pilot: 0D quartic theory

For S(x) = x²/2 + gx⁴/4, the two named assumptions are m₀ = 1 and
m_(n+2) + g m_(n+4) = (n+1)m_n. In a first-order integer jet calculus
these imply m₂ = 1 − 3g modulo g². The analytic realization of the identities
and the remainder estimate are not established here. Python independently
expands normalized Gaussian moments over exact rational coefficients.

## Roadmap

The [practical-first roadmap](https://github.com/T1mberland/yuruphys/issues/4)
is the source of truth. C1 covers the checked-step tactic and premise ledger,
using the existing Ward example as an algebraic regression. C2 covers small-angle
pendulum, impulse, equipartition, mass-spring continuum limit, and divergent
classical partition-function expansions. C3 is the first release gate. Further
QFT work is deferred until after that gate. Foundational model witnesses are optional and not
required for conditional calculations. Reuse Mathlib and Physlib where useful.

This roadmap is provisional; first establish the practical difference from
plain Lean implications and existing Physlib/QFT formalizations.

## Related work

- [Physlib](https://github.com/leanprover-community/physlib)
- [Cadabra](https://cadabra.science/)
- [Lean axioms](https://lean-lang.org/doc/reference/latest/Axioms/)

These links are starting points, not an exhaustive novelty survey.
