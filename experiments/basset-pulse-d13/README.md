# D13 source and intended protocol

The linear unsteady model is adapted from the Basset–Boussinesq–Oseen setting studied experimentally by [Jaroslawski et al.](https://arxiv.org/abs/2408.12530). The two applied pulses are deliberately specified here, not data from that paper. Give a first solver only PROMPT.md, not this source note, a reference answer, or a suggested failure mode. This prompt is frozen before any recorded attempt. No separate solver run, no Lean proof, and no library change at this checkpoint.

Baseline yuruphys: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`. Distinguish numerical evidence, conditional checks, and a proof of an actual response of the imposed model. Only add a feature if the attempt reveals a reproducible failure not already covered by ordinary Lean or the current review procedures.
