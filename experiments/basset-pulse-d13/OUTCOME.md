# D13 first recorded solution and numerical check

This is a self-check by the same assistant that designed the problem; it is not an independent blind trial. The prompt was frozen before recording this solution. No Lean was run, and no failure requiring a yuruphys feature was observed.

## Derivation

With the principal square root, the Laplace transfer function is \(H(s)=(s+b\sqrt{s}+1)^{-1}\). To justify using transforms, solve for \(v'\) as a Volterra equation: the convolution kernel is \(1+b/\sqrt{\pi t}\), whose exponentially weighted \(L^1\) norm is \(\sigma^{-1}+b/\sqrt{\sigma}<1\) for large \(\sigma\). The Neumann series gives a unique exponentially weighted bounded \(v'\), allowing the transforms and Fubini for large \(\Re s\).

A cut-contour Cauchy formula gives
\[
 H(s)=\int_0^\infty\frac{\mu(x)}{s+x}\,dx,\qquad
 \mu(x)=\frac{b\sqrt{x}}{\pi[(1-x)^2+b^2x]} .
\]
Indeed, \(z=\sqrt s\) has positive real part off the negative cut, while the roots of \(z^2+bz+1\) have negative real parts. On the cut the two values of \(H\) are conjugates with upper-side imaginary part \(-\pi\mu\). The large circle vanishes for the Cauchy integrand by \(H(s)=O(1/|s|)\); the small circle vanishes since \(H\) is bounded at zero. Uniqueness of the Laplace transform now gives the impulse response \(h(t)=\int_0^\infty e^{-tx}\mu(x)\,dx\).

After the pulse ends, \(v(t)=\int_0^\infty e^{-tx}\mu(x)A_f(x)\,dx\), where \(A_f(x)=\int e^{ux}f(u)\,du\). In the two cases
\[
 A_1(x)=\frac{e^x-1}{x}=1+O(x),\qquad
 A_2(x)=-\frac{(e^x-1)^2}{x}=-x+O(x^2).
\]
Because \(\mu(x)=(b/\pi)\sqrt{x}(1+O_b(x))\), integrating the first term yields
\[
 v_1(t)=\frac{b}{2\sqrt{\pi}}t^{-3/2}+O_b(t^{-5/2}),\qquad
 v_2(t)=-\frac{3b}{4\sqrt{\pi}}t^{-5/2}+O_b(t^{-7/2}) .
\]
For the remainder, fix a sufficiently small \(x_0>0\); on \([0,x_0]\) integrate the next-power bound against \(e^{-tx}\) using the Gamma integral. On \([x_0,\infty)\) the density is integrable, and \(|A_i(x)|\le e^{ix}/x\) there for pulse index \(i=1,2\), giving an exponentially small tail. The constants are for fixed \(b>0\), not a joint late-time/small-\(b\) limit. For no history (\(b=0\)), the post-pulse responses are exactly \((e-1)e^{-t}\) and \(-(e-1)^2e^{-t}\). The sign reversal is present even without history; the change here is the power law and the cancellation of its first term for zero pulse area.

## Reproduce

Run check.mjs with Node. The quadrature combines the exponential with the pulse factor before evaluation, uses expm1 for the small difference, and changes variables to \(x=z^2/(t-i)\). It evaluates the normalized tail directly rather than subtracting two nearly equal response integrals. For \(b=1,\ t=10^6\) the normalized numerical values are \(0.2820954265\) and \(-0.4231443034\), compared with limits \(0.2820947918\) and \(-0.4231421877\). At three \(b\) values and three times, two Simpson grids gave consistent signs and ratios; grid agreement is a numerical diagnostic, not a certified error estimate.

The worked analysis checks the conditional mathematical model, not its validity outside unsteady Stokes flow. There is no physical-data fit, no new library API, and no Lean result. A useful separate review check would be whether an auditor notices the difference between an asymptotic for fixed \(b\) and a claim uniform in \(b\); it was not counted as an observed solver failure.


## Follow-up negative control: weak history at fixed observation time

The original quadrature misses the narrowing peak of \(\mu_b(x)\) near \(x=1\) when \(b\) is very small. At \(t=8,\ b=10^{-12}\), it returns \(1.63\times10^{-11}\) for pulse I instead of the no-history limit \(5.76\times10^{-4}\); for pulse II it returns \(-1.08\times10^{-11}\) instead of \(-9.90\times10^{-4}\). This is a reproduced failure of the numerical method outside its original tests.

Set \(x=y^2\) and \((y-1/y)/b=\tan\theta\). Direct differentiation gives \(\mu_b(x)\,dx=(2/\pi)x/(1+x)\,d\theta\). For each interior \(\theta\), \(x\to1\) as \(b\to0\), and the transformed pulse integrand is bounded when \(t>2\) is fixed. Dominated convergence therefore proves the fixed-time no-history limit, in contrast to the polynomial tail at fixed \(b>0\). At the stated test case, midpoint quadrature on the transformed interval gives \(0.0005764193376520061\) and \(-0.0009904508734598356\). This transformation is designed for the fixed-time check; it is not claimed to resolve the small-\(x\) tail uniformly at very late times. Run weak-history.mjs with Node; the original checks run as well.

The evidence separates a numerical failure from a formal assumption-auditing failure. It motivates a change of variables and two different limit statements, not a new Lean feature. No Lean verification was attempted.
