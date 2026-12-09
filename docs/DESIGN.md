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

1. Compile the initial example in CI and audit the designated results.
2. General truncated power series and arbitrary-order coefficient recurrence;
   demonstrate a model witness for the formal identities.
3. Typed formal Gaussian integration, Wick contractions and functional
   differentiation. Reuse Physlib and Mathlib rather than duplicate their work.
4. Rule catalogs with mathematical meanings, side conditions, provenance
   and explicit analytic bridge obligations; add tactics and obligation reports.
5. Regulated scalar phi^4 one-loop calculation, with a stated regulator and
   renormalization prescription. Keep removal of the regulator separate.
6. Later: physics-friendly syntax, model witnesses and compatibility checks,
   automated statement audits and reusable manifests for AI agents.

This roadmap is provisional; first establish the practical difference from
plain Lean implications and existing Physlib/QFT formalizations.

## Related work

- [Physlib](https://github.com/leanprover-community/physlib)
- [Cadabra](https://cadabra.science/)
- [Lean axioms](https://lean-lang.org/doc/reference/latest/Axioms/)

These links are starting points, not an exhaustive novelty survey.
