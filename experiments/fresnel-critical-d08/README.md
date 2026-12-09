# D08: Fresnel phase and power at the critical angle

## Input

Consider a transverse-electric plane wave at one perfectly planar interface between two lossless isotropic nonmagnetic dielectrics. The refractive-index ratio ν=n₂/n₁ lies strictly between zero and one. Incidence is from medium 1, and the angular input is a signed offset from the critical angle θc=asin(ν), in radians. Starting with the complex Fresnel amplitude, determine the leading behavior as this offset tends to zero from each side for reflected power and for a phase branch continuous through θc. State the remainder orders with the parameters held fixed. Supply a simple floating-point numerical check for ν=2/3 and positive and negative detunings down to 10⁻¹⁸ radians. Record arithmetic failures separately from analytical ones.

Physical setting: S. C. Zilio, [A simple method to measure critical angles for high-sensitivity differential refractometry](https://doi.org/10.1364/OE.20.001862), Optics Express 20 (2012), 1862–1867, uses the critical-angle behavior of Fresnel coefficients in a refractometry method. This fixture tests the single-interface s-polarized formula, not that instrument, its calibration or any experimental data. Base: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`. Assumptions: lossless, nonmagnetic, isotropic half-spaces; single plane wave; fixed index ratio; real angular detuning; phase convention chosen by outgoing decay. No Lean theorem or new feature in this step.

## First pass (before numerical evaluation)

For Δ=θ−θc, set Q=ν²−sin²θ and a=cos θ. For Q≥0 choose b=√Q; for Q<0 choose b=i√(−Q) (outgoing decay convention). Then r=(a−b)/(a+b). Let c=√(1−ν²), k=√(2νc)/c. Since Q=−2νcΔ+O(Δ²), b/a has magnitude k√|Δ|+O(|Δ|^(3/2)) with the preceding real/imaginary branch. For Δ<0, r>0 near zero and 1−|r|²=4k√(−Δ)+O(|Δ|), phase zero. For Δ>0 the reflected power is one exactly, and the continuous phase is −2 atan(√(−Q)/a)=−2k√Δ+O(Δ^(3/2)). At Δ=0 both limits agree. Fixed ν only; these constants are not uniform up to ν=1. For the numerical check form θ=asin(ν)+Δ then evaluate Q by ν²−sin²θ directly.

## Verified numerical failure and comparison

At `h=10⁻¹⁸` the two rounded angles equal the stored critical angle in binary64. The direct implementation reports zero reflected-power deficit and zero phase for **both** signs on the V8 instance tested. The analytic formula was correct; the numerical check erased information by rounding the absolute angle before forming the contrast. The branch decision depends on an input which was already lost.

The identities `Q = sin(2*tc+d)*sin(-d)` for signed detuning `d` and `1 - R = 4*x/(1+x)^2` for real `x=√Q/a` remove that cancellation without changing the physical model. The first identity is for the same exact model with `ν=sin(tc)`; it is not a procedure to recover a lost detuning from a rounded angle. At (h=10^{-18}), the stabilized ratios to the leading predictions are 0.9999999973250387 (power deficit below) and 0.9999999999999999 (phase above). Above threshold power is one exactly in the model; below threshold the phase is zero locally. This illustrates distinction between two observables and their validity domains, not experimental validation.

`node compare.mjs` reproduces the diagnostic. Use `reference-v8.json` for the observed run. Last digits are platform-dependent. This was a root first pass followed by a reference check, not an independent model comparison. It reveals a numerical validation issue, not a missing proof-kernel feature; no change to the library.

## Two-parameter scope regression: a nearly index-matched interface

The first-pass asymptotic holds for **fixed** \(\nu<1\). In a sweep where the two refractive indices approach each other, let \(\eta=\arccos\nu\) and take the detuning magnitude \(h=\lambda\eta\). The incident angle below critical is \(\pi/2-(1+\lambda)\eta\). Then \(a=\sin((1+\lambda)\eta)\), \(Q=\sin((2+\lambda)\eta)\sin(\lambda\eta)\), and
\[
x=\sqrt Q/a \longrightarrow \frac{\sqrt{(1+\lambda)^2-1}}{1+\lambda}.
\]
At \(\lambda=1/4\), this gives \(x\to3/5\), hence the actual deficit tends to \(15/16\). Extrapolating the fixed-index leading term instead gives \(4\sqrt{2\lambda}=2\sqrt 2>1\). That is a scope error, not a floating-point artifact. Above critical with \(0<\lambda<1\), the phase tends to \(-2\arccos(1-\lambda)\) while reflected power is still one exactly. Both results follow from the sine factorization and \(\sin t/t\to1\). The separate small parameter for the fixed-index leading approximation near grazing is \(h/\eta\), not \(h\) alone.

Reproduce the regression below in Node or a browser console. The grazing deficit tends to 0.9375, not 2.8284; this test uses \(\eta\) directly because at \(\eta=10^{-9}\) binary64 has already rounded \(\cos\eta\) to one. The two-parameter error remains even at exact arithmetic. This extension is an explicit counterexample to a strengthened scope, not an error in the initial fixed-index claim.

```js
for (const eta of [1e-1, 1e-3, 1e-5, 1e-9]) {
  const h = eta / 4;
  const x = Math.sqrt(Math.sin(2*eta+h)*Math.sin(h))/Math.sin(eta+h);
  const y = Math.sqrt(Math.sin(2*eta-h)*Math.sin(h))/Math.sin(eta-h);
  const k = Math.sqrt(2*Math.cos(eta)/Math.sin(eta)*h);
  console.log({eta, deficit: 4*x/(1+x)**2, extrapolatedDeficit: 4*k,
    phase: -2*Math.atan(y), extrapolatedPhase: -2*k});
}
```
