# D16 first recorded solution

This is a self-check, not a blind independent solver trial. It verifies an expectation in the stipulated local model, not an instrument or a new estimator on physical data.

Let \(p=2H\), \(h>0\), \(d=|\delta|\), and put \(G(h,d)\) equal to the population cross-product of measured increments. Independent centered measurement noise does not contribute to the expectation. Applying polarization to the four signal endpoints using the stationary increment variogram gives
\[
 G(h,d)=\frac{A}{2}\big[(d+h)^p+|d-h|^p-2d^p\big].
\]
Averaging over nominal locations preserves this expectation on the common window, but does not make nearby terms independent.

- **Aligned scans:** \(G(h,0)=Ah^p\).
- **Fixed nonzero shift:** for \(p\ne1\), the small-lag expansion is \(G(h,d)=(A/2)p(p-1)d^{p-2}h^2(1+O_p((h/d)^2))\). For \(H>1/2\), a naive slope gives 2 rather than \(2H\). For \(H<1/2\), the expectation is negative and taking its absolute value still gives slope 2. For \(H=1/2\), the exact answer \(A(h-d)_+\) is zero when the two increments do not overlap.
- **Shrinking shift:** if \(d/h\to r<\infty\), write \(G=Ah^p F_p(d/h)\) with \(F_p(r)=((1+r)^p+|1-r|^p)/2-r^p\). If \(F_p(r)\ne0\), the magnitude has exponent \(p\); the usual log plot only makes sense for positive \(F_p(r)\). If \(d/h\to\infty\), use the fixed-shift expansion with varying \(d\); for \(d\sim C h^\theta\), \(0\le\theta<1\), the magnitude exponent is \(2+\theta(p-2)\) for \(p\ne1\). Thus \(d\to0\) alone does not suffice. The regime \(d=o(h)\) recovers the full aligned asymptotic \(Ah^p\). The proportional case can lose the leading term: for \(p<1\), \(F_p\) strictly decreases on \((1/2,1)\) from positive to negative, so it has a zero there; for \(p=1\), it is identically zero for \(r\ge1\). Near a zero, the rate at which the ratio approaches the zero matters.

The exponents above describe power-law asymptotics (not pointwise derivatives of an arbitrarily varying schedule). Finite-scan uncertainty, filtering, possible common noise, interpolation and estimating the shift are separate; no high-confidence guarantee follows from the formula.

## Reproduce the numerical failure

Run check.mjs with Node. With \(h=10^{-10},d=A=1\), direct double-precision evaluation gives exactly zero both at \(p=0.6\) and \(p=1.4\), although the expected values are approximately \(-1.2\times10^{-21}\) and \(2.8\times10^{-21}\). For \(|h/d|\le1/4\), the paired even binomial terms avoid subtracting numbers close to 1. The script also finds the illustrative zero \(r\approx0.8270319454\) for \(p=0.6\); the numerical root is not required for the sign-change proof. No Lean verification was performed, and no new library capability is implied by this numerical failure.

## Two-lag registration tolerance

For the practical same-pair estimate \(p_{\rm est}=\log[G(2h,d)/G(h,d)]/\log2\), let \(r=d/h\to0\) and keep the same \(d\) for both lags. Taylor expansion gives \(F_p(r)=1-r^p+O_p(r^2)\) and hence
\[
 p_{\rm est}-p=\frac{1-2^{-p}}{\log2}\,r^p+O_p(r^{\min(2,2p)}).
\]
The leading bias is positive even where the limiting exponent is still correct. At \(d=0.01h\), evaluating the exact population formula gives excess exponents \(0.03270,\,0.007268,\,0.001391\) for \(p=0.6,1,1.4\), respectively. The bias in \(H\) is half these values. A practical tolerance should thus depend on the exponent and the smallest fitted lag, rather than only on the fraction of a pixel. This is systematic population bias, not a confidence interval or validation on a particular instrument.
