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
The independent Python oracle checks higher-order coefficients.

This is **not** a constructive QFT or a proof of convergence/asymptotics.
Lean 4.28.0 is pinned; no Mathlib dependency yet. The draft has not been
locally compiled. CI is the first real Lean verification.

## Run

```sh
lake build
set -o pipefail
lake env lean Audit.lean | tee audit.log
python3 scripts/check_axioms.py < audit.log
python3 -m unittest discover -s tests -v
```

See [design notes](docs/DESIGN.md) for scope, limitations and milestones.
