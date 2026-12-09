# Holdout D01: first-order Duffing resonance cancellation

A small evaluation artifact, not a new physics API or a new result. The
problem is the Poincaré–Lindstedt exercise 7.6.19 in Strogatz,
*Nonlinear Dynamics and Chaos*, 2nd edition. The initial experiment uses
public baseline `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`.

The CAS baseline derives the residual from the ansatz and identifies the
missing frequency correction. The Lean baseline starts at the
first-order residual, proves the unique cancellation for nonzero
amplitude, and rejects zero frequency correction. It neither proves
analytic error estimates nor asserts existence of a corrected trajectory.
No independent, timed comparison of AI solvers was performed.

Reproduce from the repository root (`sympy` is optional, for CAS only):

    python3 experiments/duffing/cas_baseline.py
    lake env lean experiments/duffing/FirstAttempt.lean
    lake env lean experiments/duffing/MathlibBaseline.lean

`FirstAttempt.lean` is the unchanged trial, not a gate that must succeed.
On branch CI its trace is printed before checking the Mathlib baseline.
No yuruphys feature is added by this experiment.
