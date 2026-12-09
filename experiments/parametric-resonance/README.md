# D03 — Reviewer control for parametric resonance

This branch records the reference computation, not an AI solver result.
The pinned solver base is the bilingual README version of main, commit 1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6.
Do not give a first-pass solver this branch: preserve the original answer before comparing.

`node experiments/parametric-resonance/monodromy.mjs` calculates the fundamental matrix over one period of the Mathieu oscillator. It compares a coarse and a refined RK4 calculation, checks the Wronskian numerically, and reports the actual margin from the boundary in addition to the growth estimate. The controls include detunings for which a leading-order analysis alone does not decide stability. Across the 21 preregistered controls, the greatest observed absolute difference in trace between the 2048- and 4096-step grids was 2.14e-14 or less. This is a reproducibility diagnostic, not a bound on numerical error.

Reference for review only: [physical context](https://dlmf.nist.gov/28.33), [exact stability chart](https://dlmf.nist.gov/28.17), and [small-parameter expansions](https://dlmf.nist.gov/28.6). No Lean proof, solver evaluation, or library change is claimed here.
