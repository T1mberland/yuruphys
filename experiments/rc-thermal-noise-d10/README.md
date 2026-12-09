# D10: RC voltage noise after an equilibrium start or a zero clamp

## Input

A resistor and capacitor form an ideal classical RC thermal-noise circuit at fixed temperature. Read the average capacitor voltage over an observation window of length Δ. Compare the variance if the capacitor is already in thermal equilibrium to the variance if an ideal noiseless clamp prepared voltage zero and was disconnected at the start. Derive both expressions and their short- and long-window behavior for x=Δ/(RC). Check the short-window formula numerically without confusing clock averaging with an ensemble average.

Reference for the classical thermal-noise model: H. Nyquist, [Thermal Agitation of Electric Charge in Conductors](https://doi.org/10.1103/PhysRev.32.110). The example assumes a classical white resistor-noise approximation in the band of interest, ideal noiseless voltage preparation, and no loading by the meter. It is not a circuit design or a measurement claim. Base: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`.

## First pass, before executing the calculation

With σ²=kBT/C and τ=RC, the linear Gaussian model has equilibrium covariance σ² exp(−|t−s|/τ). The clamped initial condition removes the independent initial Gaussian term, so its covariance is the stationary one minus σ² exp(−(t+s)/τ). The normalized averaged variances are V_eq=2[x−1+exp(−x)]/x² and V_clamp=V_eq−[(1−exp(−x))/x]². As x→0 the former tends to 1 and the latter is 2x/3+O(x²); as x→∞ both are 2/x+O(x⁻²). Evaluate those expressions directly first, then compare with the nonnegative integral from the clamped OU stochastic integral.

## Diagnostic

With u between zero and one, compute the equilibrium expression as 2 times the integral of (1−u) exp(−xu), and the clamp case as (2/x) times the integral of (1−exp(−xu))², evaluating the latter with expm1. Both representations are positive. For 0<x≤1, the first is between 1−x/3 and 1 (use 1−exp(−a)≤a). The second lies between 2x/3−x²/2 and 2x/3: use a−a²/2≤1−exp(−a)≤a for a=xu, square, and integrate. Those are bounds in the exact idealized model; the Simpson test below is not a certified floating-point error bound.

At x=10⁻⁸, direct evaluation gives a normalized clamp variance about 1.22 rather than 6.67×10⁻⁹. At x=10⁻¹² the direct value is negative. The positive integral recovers the analytical scaling. The physics issue is separate: if the capacitor was equilibrated, short-window averaging leaves almost the full kBT/C variance, while the zero-clamped case grows with the duration rather than remaining at kBT/C. The same filter does not imply the same noise for different initial preparations.

Run `node compare.mjs`. Reference binary64 values are in `reference-v8.json`. This is a root first pass plus an executed comparison, not an independent solver trial. See the separate, narrower Lean check below. No library changes.

## Lean counterexample to dropping the preparation premise

[`InitialVariance.lean`](InitialVariance.lean) checks that \(((1-e^{-x})/x)^2\ge1/4\) for \(0<x\le1\). Thus if the algebraic model has any positive initial variance \(a\), then for every proposed finite constant \(C\) and every short-window threshold \(e>0\) there is a window \(0<x<e\) for which its variance exceeds \(Cx\), even if the driven part is only known to be nonnegative. The proof chooses an explicit \(x\). This gives a counterexample to extending the zero-clamp conclusion to arbitrary preparation, rather than just a mismatch of Lean types.

[Branch CI](https://github.com/T1mberland/yuruphys/actions/runs/48376794617/job/148563622773) checked the theorem in addition to the standard release gate; only `propext`, `Classical.choice`, and `Quot.sound` are used. The theorem assumes the variance decomposition as the model expression; it does not derive the stochastic process, verify the upper bound for the zero clamp, or certify the floating-point results. No yuruphys kernel extension was needed.
