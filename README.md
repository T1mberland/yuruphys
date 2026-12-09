# yuruphys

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
The all-orders formal model in `YuruPhys/Examples/Phi4Formal.lean`
constructs a normalized solution of the recurrence, proves uniqueness of
even coefficients, and computes m₂ through order four. It projects back
to the first-order pilot. The Python oracle independently computes normalized
Gaussian moments and cross-checks the recurrence.

This is **not** a constructive QFT or a proof of convergence/asymptotics.
Lean 4.28.0 is pinned; no Mathlib dependency yet. The initial pilot has
passed CI; the all-orders extension must pass its own CI.

## Run

```sh
lake build
set -o pipefail
lake env lean Audit.lean | tee audit.log
python3 scripts/check_axioms.py < audit.log
python3 -m unittest discover -s tests -v
```

See [design notes](docs/DESIGN.md) for scope, limitations and milestones.
