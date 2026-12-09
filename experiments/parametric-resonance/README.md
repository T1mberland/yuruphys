# D03 — Reviewer control for parametric resonance

This branch records the reference computation, not an AI solver result.
The pinned solver base is the bilingual README version of main, commit 1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6.
Do not give a first-pass solver this branch: preserve the original answer before comparing.

`node experiments/parametric-resonance/monodromy.mjs` calculates the fundamental matrix over one period of the Mathieu oscillator. It compares a coarse and a refined RK4 calculation, checks the Wronskian numerically, and reports the actual margin from the boundary in addition to the growth estimate. The controls include detunings for which a leading-order analysis alone does not decide stability. Across the 21 preregistered controls, the greatest observed absolute difference in trace between the 2048- and 4096-step grids was 2.14e-14 or less. This is a reproducibility diagnostic, not a bound on numerical error.

Reference for review only: [physical context](https://dlmf.nist.gov/28.33), [exact stability chart](https://dlmf.nist.gov/28.17), and [small-parameter expansions](https://dlmf.nist.gov/28.6). No independent solver evaluation or library change is claimed here.

## Reviewer derivation: separate the time and detuning claims

This is a reviewer derivation made after seeing the numerical control, not the first pass of an independent solver.

Write the solution vector as \((y,y')^\top=R(t)w(t)\), with \(R(t)=\bigl(\begin{smallmatrix}\cos t&\sin t\\-\sin t&\cos t\end{smallmatrix}\bigr)\). Then \(w'=qB(t)w\), where \(B=R(-t)\bigl(\begin{smallmatrix}0&0\\-d+2\cos2t&0\end{smallmatrix}\bigr)R(t)\). Over \(0\le t\le\pi\),
\[
 \pi^{-1}\!\int_0^\pi B(t)\,dt
 = A_d
 = \tfrac12\begin{pmatrix}0&d+1\\1-d&0\end{pmatrix}.
\]
For \(d\) in a fixed bounded set, the Volterra series bounds the sum of order \(2\) and above by \(\tfrac12 (\pi q L)^2 e^{\pi q L}\) in operator norm, where \(L=|d|+2\). So the exact physical monodromy is \(-I-\pi q A_d+O(q^2)\), uniformly on that set. For real \(d\) separated from \(\{-1,1\}\), apply the quadratic discriminant to \((-F-I)/q\), where \(F\) is the monodromy. On the interior that gives a positive exponential rate \(q\sqrt{1-d^2}/2+O(q^2)\) per unit time, except for initial vectors in the contracting line. On the exterior, the conjugate multipliers have modulus 1 because \(\det F=1\) (Wronskian); distinct multipliers give bounded motion for fixed \(q,d\). The exact multiplier statement is for arbitrary numbers of periods. Replacing the exponent by its leading term introduces an \(O(q^2t)\) error in the logarithm of the multiplier on the growing mode; it is not a uniform-in-all-time relative trajectory estimate.

The leading matrix cannot decide \(d=\pm1\). For the edge location, use \(L_q=-\partial_t^2+2q\cos(2t)\) on the antiperiodic subspace over a period. In each parity sector the unperturbed eigenvalue \(1\) is simple, isolated by gap \(8\). Multiplication by \(2\cos2t\) sends \(\cos t\) to \(\cos t+\cos3t\) and \(\sin t\) to \(-\sin t+\sin3t\). Ordinary simple-eigenvalue perturbation therefore gives \(1\pm q-q^2/8+O(q^3)\): the only second-order coupling is to eigenvalue \(9\) with unit matrix element in the normalized basis. This also agrees with the NIST characteristic-value expansions. The first open instability interval lies between these two antiperiodic branches. In the \(d\) coordinate both edges shift by \(-q/8+O(q^2)\), so for sufficiently small positive \(q\), \(d=-1\) is inside but \(d=+1\) is outside. This does not classify a point within the \(O(q^2)\) uncertainty of an edge expressed in \(d\); at the actual edge, a vanishing exponential rate is not itself boundedness.

For review, record separately: (1) width/shift of the interval, (2) growth versus boundedness away from and near the edges, (3) whether the error is for one period, a logarithmic growth rate, or a trajectory on a specified time range. These analytic arguments are not Lean-verified. A finite-dimensional sign certificate would still owe the analytic remainder estimates and the identification of the first gap.

## Matched verification result

[CI](https://github.com/T1mberland/yuruphys/actions/runs/48302235871/job/148297299637) passed the ordinary Mathlib certificate, the byte-identical proof with the existing report enabled, and all 21 numerical controls. The theorem checks the ordering of two test parameters relative to the true edges **if** both supplied spectral-edge remainders are bounded by `q^2/16`. The ledger lists those two inequalities as unverified and does not assess consistency. It does not prove the edge expansions, identify the spectrum with the first gap, or certify the growth estimate over a time window. The same algebra already works in Mathlib, so this control does not justify a new tactic or library feature.
