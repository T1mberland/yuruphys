# C3 — Classical benchmark and v0.1 release candidate

The five complete worked examples are in the library and their companion
documents: [pendulum](PENDULUM.md), [impulse](IMPULSE.md),
[equipartition](EQUIPARTITION.md), [continuum](CONTINUUM.md), and
[divergent partition](DIVERGENT_PARTITION.md).

## What is actually compared

Benchmark.lean contains five *matched representative obligations*, with
identical typed assumptions and conclusions on both sides. The direct
proofs use ordinary Lean tactics and Mathlib, with shared model definitions
and (where indicated) low-level facts. The API proofs use already proved
domain-specific yuruphys lemmas. This is a measurement of proof-site
boilerplate removed by reuse, **not** a fair comparison of building the
entire library from scratch, an independent AI-agent experiment, or a
measurement of wall-clock speed. No stronger claim is warranted.

| Representative obligation | Direct proof lines | API proof lines |
| --- | ---: | ---: |
| pendulum | 8 | 1 |
| impulse | 12 | 1 |
| equipartition | 13 | 2 |
| continuum | 8 | 2 |
| divergent | 20 | 1 |

Counted from the actual source markers; nonempty non-comment physical
lines of the proof bodies only, including continuations. Identical theorem
headers, imports, shared definitions and library construction are excluded.
The impulse direct proof constructs its own bump; equipartition shares
the derivative formula; divergence shares the proved coefficient/ratio
facts. The scripts do not count tactics as independent mathematical steps.
There are five paired positive obligations and three cross-domain negative
tests plus an order-loss calculation in Benchmark.lean. CI separately
checks the original per-example negative tests and contradiction ledger.

The paired reports must have identical theorem types, declared premises,
and conclusions. The metric script obtains premise counts from Lean rather
than inferring them from source lines. A missing analytic rule still needs
a named assumption on *both* sides. No missing-rule reduction, diagnostic
latency, agent completion rate or runtime speedup has been measured.
The typed rules do make the expected local obligation visible, but a
systematic comparison of failure localization is deferred.

## Scope and unresolved premises

| Example | Domain and conclusion | Unresolved premise examples / limits |
| --- | --- | --- |
| Pendulum | formal mod X^2; real residual / conditional big-O | formal Taylor and derivative identification; physical ODE, amplitude; no solution stability |
| Impulse | genuine distributions, step velocity | local integrability, boundary identity, Newton equation; no discontinuous multiplier prescription |
| Equipartition | real integrals at fixed configuration | integrability, nonzero Z, zero boundary; no full joint ensemble |
| Continuum | formal mod X^2; real O(a^2) residual | signed Taylor remainder, samples and lattice law; no solution convergence |
| Quartic | formal series with zero convergence radius; conditional finite big-O | Gaussian moments and integrated remainder; no ordinary sum or resummation |

All use the actual theorem-derived ledger. Declared outer proposition
binders are conservative, not minimal proof dependencies. A clean ledger
says consistency not assessed; direct integer/natural contradictions or
explicit False are detected within the limited fragment. It is not a
general checker for physical consistency. Formal congruence, actual
analytic estimates, and genuine distributions remain separate types and
propositions. Domain labels are descriptive, not an enforced ontology.

## Reproduce the release gate

    bash scripts/verify_classical.sh

This builds the library, audits designated axioms, runs all positive and
negative test sources, produces production and paired theorem JSON reports,
counts source lines, and runs the independent Python tests. CI executes
the same script after setting up Lean. Inspect its output rather than
inferring success from a README. The gate uses the current pinned
Lean/Mathlib 4.36.0 toolchain.

Outputs (local): reports.json, benchmark-reports.json, benchmark-metrics.json,
audit.log. The release candidate remains pending until the gate is green and
the statements reviewed. A tag/GitHub Release is a separate publish action.

## AI-assisted workflow

See [agent quickstart](AGENT_QUICKSTART.md). These examples are authored
proofs and reproducible regression fixtures, not a blinded trial with
independent agents. The next empirical step is to give the same new
unseen tasks and allowed premises to agents with/without the API, retain
their raw attempts and errors, and compare success, repairs and elapsed
time under matched tool/model settings. Do not claim those experiments
were run here.
