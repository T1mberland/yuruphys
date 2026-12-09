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

## Scope review: the requested theorem versus the checked theorem

Use this worksheet independently of the solver. Grade ordinary Lean, yuruphys, CAS, or prose against the same target, and keep a proof that covers only a restricted claim as a restricted result. This worksheet was added retrospectively for D02; freeze it before reading an answer if the benchmark is repeated.

| Obligation | What to inspect | D02 status |
|---|---|---|
| Preparation | The actual ODE and initial conditions \(x(0)=1,\ x'(0)=v\). Keep rest (\(v=0\)) and prepared (\(v=-1\)) distinct. | Not established in Lean: the lemmas take abstract \(x\), \(\mathrm{slow}\), and, in the prepared case, a fast residual. |
| Observation window | Target all \(t\in[0,2]\), including \(t=\varepsilon\). Distinguish a proved moving window \([d(\varepsilon),2]\) from a fixed positive time or fixed positive lower endpoint. | Verified as a conditional implication after a supplied delay; the negative control tests \(t=\varepsilon\). Full-window prepared control also requires explicit residual bounds. |
| Error constant | A uniform second-order claim means \(\exists C,\varepsilon_0>0\ \forall\,0<\varepsilon<\varepsilon_0\ \forall\,t\) in the stated window. \(C\) may depend on the preparation but not on \(\varepsilon\) or \(t\). | Not established for the ODE: the lemmas take \(C,K\) as parameters; the required uniform estimates for the actual solution are premises, not discharged by the numeric control. |

**Negative control for the review, not for the kernel:** the function \(r_\varepsilon(t)=\varepsilon e^{-t/\varepsilon}\) is \(O_t(\varepsilon^2)\) at every fixed \(t>0\), since \(e^{t/\varepsilon}\ge t/\varepsilon\). But \(r_\varepsilon(\varepsilon)=\varepsilon/e\), so the same statement is false uniformly on \([0,2]\). A correct proof of the first statement must not pass as the second. A finite grid also cannot discharge a missing universal quantifier.

The extra check is a review of the theorem's **scope**, not an assertion that its listed premises hold. No parser, library change, or new Lean verification is included here.
