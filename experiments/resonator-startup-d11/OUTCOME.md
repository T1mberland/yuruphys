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

## Timing tolerance: a genuinely moving premise

The startup-envelope check above uses exact stroboscopic sampling. To test
what is lost under timing error, let \(t=2\pi n+\phi\ge0\) and continue to
use \(s=\gamma t\), \(d=(1-w)t\). The exact phase-offset readout is
\[
y=\cos\phi-e^{-s}\big[\cos(\phi-d)+(\gamma/w)\sin(\phi-d)\big].
\]
From \(|\cos\phi-1|\le\phi^2/2\),
\(|\cos(\phi-d)-\cos\phi|\le|\phi|d+d^2/2\), and
\(|\sin(\phi-d)|\le|\phi|+d\), the error against the zero-phase envelope is
\[
|y-(1-e^{-s})|
   \le \tfrac12\phi^2+3\gamma|\phi|+3\gamma^2
\]
for \(0<\gamma\le1/2\) and all \(s\ge0\). So \(\phi=O(\gamma)\)
is sufficient for the earlier quadratic guarantee. Merely having
\(\phi\to0\) is not: choose sample indices with \(s\to1\) and
\(\phi=\sqrt{\gamma}\). Then
\((y-(1-e^{-s}))/\gamma\to-(1-e^{-1})/2\):
the quadratic \(\phi^2\) term dominates the smaller cross/tail terms.
Thus the scale condition has observable mathematical content, even with
exact arithmetic. The result below is an idealized timing check, not a
calibrated instrument model or an additional Lean claim.

```js
function phaseTest(g,phi) {
  const n=Math.round(1/(2*Math.PI*g)),t=2*Math.PI*n+phi;
  const s=g*t,w=Math.sqrt(1-g*g),d=s*g/(1+w);
  const response=Math.cos(phi)-Math.exp(-s)*(Math.cos(phi-d)+(g/w)*Math.sin(phi-d));
  const error=Math.abs(response+Math.expm1(-s));
  const ceiling=phi**2/2+3*g*Math.abs(phi)+3*g*g;
  if(error>ceiling+2e-15) throw Error("phase-jitter bound failed");
  return {g,phi,error,ceiling};
}
const near=[1e-2,1e-3,1e-4].map(g=>[phaseTest(g,g),phaseTest(g,Math.sqrt(g))]);
console.log(JSON.stringify(near,null,2));
```
