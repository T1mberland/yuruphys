# D02: the observation window is part of an approximation

A first attempt at auditing just the disputed step, rather than
formalizing the entire ODE. This is a targeted benchmark with an
answer key, not a blind comparison of agents or a claim of new physics.

For εx″ + x′ + x = 0, x(0)=1, x′(0)=v (v=0 or −1), the first-order slow
formula is exp(−t)[1+ε(v+1−t)]. With release from rest, it is missing
−ε exp(−t/ε) even though all of the slow coefficients are correct.
This changes the order of the error at t=ε, and shifts the required
observation delay to ε log(1/ε) up to an O(ε) correction.
With v=−1 the fast contribution is already second order.

The exact characteristic-root solution is used in the numerical control.
The certificate starts from an explicit composite-error bound: deriving
that bound for the actual ODE is **not** verified by these lemmas.
The Mathlib-only statements check sufficiency, necessity at the left
endpoint, a moving-time negative control, and the prepared positive
control. The ledger reports exactly where the composite bound is
assumed rather than proved. This experiment does not add a library API.

## Matched verification

[CI on the tested commit](https://github.com/T1mberland/yuruphys/actions/runs/48293704640/job/148267494644) passed both the ordinary Mathlib proof and the same proof with the yuruphys report enabled. The report labels the argument as conditional, lists the unresolved composite-error bound, and does not claim that the premises are consistent or independently verified.

| ε | Rest: slow-only error at t=ε divided by ε | Rest: sampled maximum composite error divided by ε² | Prepared: sampled maximum slow-only error divided by ε² |
|---:|---:|---:|---:|
| .04 | .30884 | 2.36298 | .76667 |
| .01 | .35273 | 2.74966 | .90426 |
| .0025 | .36407 | 2.91385 | .96587 |

The table checks the exact root formula at finitely many times; it is not a proof of a uniform bound. Ordinary Lean already checks all the implications. The extra value demonstrated here is a report that exposes what the derivation still owes, not a stronger theorem or automatic discovery of the initial layer. No library changes are warranted by this run alone.
