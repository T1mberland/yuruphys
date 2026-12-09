# D07 — An optimal truncation error too small for direct subtraction

This comparison uses exactly the normalization in the repository's
[divergent-partition example](https://github.com/T1mberland/yuruphys/blob/1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6/docs/DIVERGENT_PARTITION.md),
\(Z(g)=E\exp(-gX^4/4)\). Related literature gives a special-function
expression for the quartic integral; see [Mera et al.](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.97.105027).
No priority or all-orders formal-model claim is made.

The [frozen derivation](FIRST-PASS.md) gives upper and lower bounds
on the **actual** remainder, using Taylor's integral formula before
averaging. The upper bound is the first omitted term, not an assertion
of convergence. A Beta-distributed variable and the Gaussian tilted
by \(X^{4n}\) give a positive integral for the ratio of the error to
that term. In this normalization the least term is near \(n=1/(4g)\)
and the best truncation error has order \(\sqrt g\,e^{-1/(4g)}\).
At the least-term cutoff the error-to-term ratio tends to \(1/2\).

## A failure observed in the numerical baseline

Run `node experiments/optimal-truncation/control.mjs`. For
\(g=0.0025,n=100\), subtracting the truncated sum from a direct
binary64 numerical integral reports about \(2.6\times10^{-15}\).
The positive-integral calculation gives about \(1.05\times10^{-45}\).
The apparent difference is dominated by numerical error; it does
not falsify the analytic bound. The experiment also checks the ratio
at \(n=20,50,200\) and compares two quadrature resolutions.

The ratio calculation avoids subtracting nearly equal numbers;
quadrature refinement is still not a rigorous quadrature bound. The
new analytic estimates were not formalized, and no library changes
or CI are part of this branch. A practical review should separate
the coefficient identity, the one-sided integral remainder, the
cutoff depending on \(g\), and the error estimate of the computation.
