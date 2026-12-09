# yuruphys

English | [日本語](README.ja.md)

**Strict logic, relaxed physics.**

An experimental Lean 4 workspace for auditing formal and conditional
physics calculations before their analytic foundations are established.

The Lean kernel remains unchanged. Every named physical assumption is an
ordinary proposition. A certificate proves an implication from those
assumptions, never an unconditional claim.

## First prototype

The assumption-context API and zero-dimensional quartic theory example
are in `YuruPhys/`. The example derives the formal coefficient identity
m₂ = 1 − 3g mod g² from normalization and the Schwinger–Dyson recurrence.
The independent Python oracle checks higher-order coefficients.

This is **not** a constructive QFT or a proof of convergence/asymptotics.
Lean and Mathlib are pinned at v4.36.0. The initial pilot passed CI.

## Practical physics examples

- [Compton scattering Ward identities](docs/COMPTON.md): both external
  polarization replacements, using only explicit local physical premises
  and standard linear algebra. The relative-sign error has an algebraic
  counterexample. See CI for the verification status of each revision.
- [Checked calculation steps](docs/PHYS_STEP.md): use selected local rules
  and a fixed algebraic basis to verify each step. Premise consistency is
  not established by this tactic.
- [Assumption ledger](docs/LEDGER.md): report actual Lean theorem premises,
  global axioms and limited direct-conflict diagnostics; no general consistency
  guarantee. The first release targets classical physics before further QFT.
- [Small-angle pendulum](docs/PENDULUM.md): order-aware formal
  truncation, a separate analytic residual bound, and negative tests
  for invalid cancellation, substitution and exact sine equality.
- [Classical impulse](docs/IMPULSE.md): genuine distributions, weak
  derivative and conditional boundary rule; endpoint energy calculation
  without undefined products of singular quantities.
- [Classical equipartition](docs/EQUIPARTITION.md): real integrals,
  explicit boundary cancellation and nonzero normalization, plus a
  finite-interval counterexample to silently dropping the boundary term.
- [Mass-spring continuum limit](docs/CONTINUUM.md): formal Taylor
  cancellation, a real wave-equation residual bound, and a counterexample
  to interchanging uniform limits with derivatives.
- [Divergent classical partition series](docs/DIVERGENT_PARTITION.md):
  formal coefficients and a nonsummability proof, separate from finite
  real-integral remainder estimates and asymptotic claims.
- Follow [the practical-first roadmap](https://github.com/T1mberland/yuruphys/issues/4)
  one issue at a time. Analytic/model existence work is optional.

## Classical release candidate

See the [matched proof-body benchmark](docs/CLASSICAL_BENCHMARK.md) and
[AI-agent quickstart](docs/AGENT_QUICKSTART.md). The five examples are
conditional/typed demonstrations, not a claim of complete physical foundations.

## Run

```sh
lake exe cache get
bash scripts/verify_classical.sh
```

The gate is equivalent to the individual checks below, plus the paired benchmark:

```sh
lake build
set -o pipefail
lake env lean Audit.lean | tee audit.log
python3 scripts/check_axioms.py < audit.log
lake env lean YuruPhys/Tests/PhysStep.lean
lake env lean YuruPhys/Tests/Perturbation.lean
lake env lean YuruPhys/Tests/Impulse.lean
lake env lean YuruPhys/Tests/Equipartition.lean
lake env lean YuruPhys/Tests/Continuum.lean
lake env lean YuruPhys/Tests/DivergentPartition.lean
lake env lean Reports.lean | python3 scripts/physics_report.py --suite production --json-out reports.json
lake env lean YuruPhys/Tests/Ledger.lean | python3 scripts/physics_report.py --suite regression
lake env lean Benchmark.lean | python3 scripts/physics_report.py --json-out benchmark-reports.json
python3 scripts/benchmark_metrics.py --reports benchmark-reports.json --json-out benchmark-metrics.json
python3 -m unittest discover -s tests -v
```

See [design notes](docs/DESIGN.md) for scope, limitations and milestones.
