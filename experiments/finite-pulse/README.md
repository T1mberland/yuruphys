# D04 — Finite-duration delta substitution

[Finite-time perturbation theory](https://ocw.mit.edu/courses/22-02-introduction-to-applied-nuclear-physics-spring-2012/b5106a499ae03e36b5a2e002355668f9_MIT22_02S12_lec_ch6.pdf#page=9) motivates the sinc-squared response. For the separate window-design backdrop see [Harris (1978)](https://ieeexplore.ieee.org/document/1455106/). This is a finite-time response model at matched integrated pulse power, not a new derivation of quantum dynamics.

The [initial AI derivation](FIRST-PASS.md) was frozen before retrieving references or running numerics. It is not an independent-model comparison. Its cusp expression needs parentheses: \((2/\pi)\log(T)/T+O(1/T)\). The other rate arguments survived this review. The \(O(1/T)\) claim for rectangular gating and the \(O(1/T^2)\) claim for sine gating both require local second-order smoothness and global boundedness as stated; they do not follow merely from weak convergence. A moving profile \(f_T(\omega)=\min(T|\omega|,1)\) keeps a constant nonzero bias even though every profile is bounded and Lipschitz: its Lipschitz constant grows with \(T\).

## Independent numerical representations

Run `node experiments/finite-pulse/numeric.mjs`. Direct frequency integration for the rectangular pulse originally gave \(T\cdot\mathrm{bias}\approx0.9603\) at \(T=1024\) with \(f(\omega)=\omega^2/(1+\omega^2)\). This discrepancy was a truncated tail, not a change of rate or prefactor. The exact rectangular answer is \(T\cdot\mathrm{bias}=1-e^{-T}\), obtained by integrating \((1-\cos(T\omega))/(1+\omega^2)\) with the Fourier transform of \(1/(1+\omega^2)\). For the sine window, the Fourier-domain result is compared with the auto-correlation representation, whose normalized overlap for \(0\le s\le1\) is \(c(s)=(1-s)\cos(\pi s)+\sin(\pi s)/\pi\). The sine comparison at \(T=1024\) gives \(T^2\cdot\mathrm{bias}\approx9.85023\), consistent with the predicted limit \(\pi^2\). Quadrature checks are not interval proofs.

## Coverage check

- Require fixed \(f\), or state uniform bounds on the varying family. A delta-limit statement against fixed test functions does not justify substitution at a changing spectral resolution.
- Record the normalization, the exact response kernel, and the local and global regularity assumptions. A taper changes the remote-frequency tail, not only the central peak.
- Demand a tail estimate or a representation that includes the tail; cutoff convergence of a finite grid alone is not enough.
- No Lean certificate or library feature has been added. Ordinary Fourier identities and a second numerical representation resolved the observed discrepancy. Do not credit the checker for this correction.
