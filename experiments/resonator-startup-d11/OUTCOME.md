# D11 outcome: startup vs steady state

This is a root candidate plus a separate numerical/analytic check against the
frozen acceptance criteria. It is not an independent AI solver comparison.
The final paragraphs distinguish the Lean checks from the ODE calculation.

Let \(w=\sqrt{1-\gamma^2}\). The periodic particular solution is
\(-\cos(t)/(2\gamma)\). The homogeneous transient cancels its nonzero
initial displacement:
\[
q(t)=\frac{-\cos t+e^{-\gamma t}[\cos(wt)+(\gamma/w)\sin(wt)]}{2\gamma}.
\]
Differentiating the two summands separately verifies the forced and
homogeneous equations. At time zero the numerator vanishes and its
derivative is \(0-\gamma+\gamma=0\).

At \(t=2\pi n\), put \(s=\gamma t\) and \(d=(1-w)t=\gamma s/(1+w)\).
The reported value is
\[
y=1-e^{-s}[\cos d-(\gamma/w)\sin d].
\]
Thus \(y=1-e^{-s}+R\), with
\[
 |R|\le e^{-s}\{d^2/2+(\gamma/w)|d|\}
       \le \gamma^2 e^{-s}(s^2/2+2s) \qquad(0<\gamma\le 1/2).
\]
The last inequality uses \(w\ge 1/2\) and \(0\le d\le \gamma s\).
Since \(e^s\ge s^2/2\) and \(e^s\ge s\) for \(s\ge0\), the error
bound is at most \(3\gamma^2\) **uniformly over all sample indices**.
This is an accuracy claim for the startup envelope, not for the steady
value 1.

At fixed \(n\), the normalized readout tends to zero; if the sample
indices grow with \(2\pi n\gamma\to s_*>0\), the readout tends to
\(1-e^{-s_*}\). The error relative to the steady amplitude therefore tends
to 1 or to \(e^{-s_*}\), respectively. Absolute displacement error at the
sample times is \(|1-y|/(2\gamma)\), not \(|1-y|\).

The script evaluates both predictions and integrates the original ODE
by RK4 with two step sizes. For \(\gamma=0.001,n=3\), the normalized result
is approximately 0.018673, not 1; \(n=159\) gives 0.631762. The script
also tests the explicit envelope bound on all 16 cases. RK4 step refinement
is a cross-check, not a certified error bound or experimental validation.

## What the tools add

[Ordinary Lean CI](https://github.com/T1mberland/yuruphys/actions/runs/48386703740/job/148599055150)
checks the algebraic startup estimate given the stroboscopic formula and proves
that the constant steady value does not meet that same estimate. It does not
derive the ODE solution or source premises. A wrong final target is therefore
detectable without a new proof language.

The original [ledger comparison](https://github.com/T1mberland/yuruphys/actions/runs/48388628523/job/148605922077)
reveals a distinct issue: the definitionally equal wrapped and expanded statements
show zero and five explicit premises, respectively. This is a display gap, not
a kernel soundness issue. The [opt-in reproduction](https://github.com/T1mberland/yuruphys/actions/runs/48392475008/job/148619833426)
checks all three modes: legacy alias 0, explicit 5, opted-in alias 5. The small
[separate Draft #30](https://github.com/T1mberland/yuruphys/pull/30) carries the
new mode and regression tests. It does not infer physical assumptions or inspect
arbitrary inner propositions. No independent solver-accuracy comparison has
been run.

### Narrowed after adversarial review

The initial expanding implementation [also unfolded negation](https://github.com/T1mberland/yuruphys/actions/runs/48400305620/job/148647864864),
misleadingly listing the proposition being disproved as a physical premise.
The [narrow version](https://github.com/T1mberland/yuruphys/actions/runs/48402306874/job/148655040500)
requires an explicit outer definition name and unfolds only that definition.
It exposes the five conditions of the startup estimate, retains negation as
the conclusion of the negative theorem, and rejects a mismatched definition.
[Draft #30's usual CI](https://github.com/T1mberland/yuruphys/actions/runs/48404206965/job/148661866223)
also verifies the narrowed result. Main is not changed.
