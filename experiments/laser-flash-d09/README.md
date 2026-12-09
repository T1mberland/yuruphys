# D09: laser-flash heat diffusion at early times

## Input

In the ideal laser-flash thermal diffusivity model, a uniform insulated slab of thickness L absorbs an instantaneous surface impulse at the front. Take diffusion coefficient α>0 and assume no lateral variations, no radiation loss, and no pulse duration. Model the initial condition as unit mass at the boundary x=0, then use the Neumann heat kernel for t>0. Compute the temperature rise at x=L relative to its final equilibrium rise. Give its leading short-time behavior in τ=αt/L² and estimate the relative remainder. Check τ=0.01, 0.001 and 0.0001 in binary64; explain any result that is zero or negative.

Physical reference: W. J. Parker, R. J. Jenkins, C. P. Butler and G. L. Abbott, [Flash Method of Determining Thermal Diffusivity, Heat Capacity, and Thermal Conductivity](https://doi.org/10.1063/1.1728417), J. Appl. Phys. 32 (1961), 1679–1684. This benchmark uses the ideal isolated one-dimensional slab and an instantaneous front-face impulse; real specimens and temperature sensors are not modelled. Initial unit mass is the Neumann kernel evaluated at a boundary, not interior point data with a separate factor of two. Base version: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`.

## First pass

The front-mass cosine coefficients give F(τ)=1+2∑_{n≥1}(-1)^n exp(−π²n²τ). For the short-time estimate, images at x/L=1−2k have distances 1,1,3,3,…; reflection at the front doubles the free kernel. Thus F(τ) = [2/√(πτ)] exp(−1/(4τ)) × [1+∑_{k≥1} exp(−k(k+1)/τ)]. The sum is at most exp(−2/τ)/(1−exp(−2/τ)). First numerical attempt is to truncate the cosine series once the term is below 10⁻¹⁷; this is an absolute tolerance, not a relative error bound.

## Outcome and actual failure

At τ=0.1, the two representations give 0.2928996518422408 and 0.2928996518422409. At 0.001, the alternating cosine sum reports about 1.40×10⁻¹⁷, whereas the positive images series gives 9.52×10⁻¹⁰⁸. At 0.0001, the spectral residual is about 3.85×10⁻¹⁶; even the positive binary64 temperature underflows, but the natural logarithm remains finite (−2495.274). An absolute stopping tolerance cannot justify even a rough *relative* claim at these times. A positive rounding residue is just as misleading as a negative value. Use the image representation in logarithmic form for short times; do not infer a zero rear-face temperature from underflow.

Run `node compare.mjs`. The data in `reference-v8.json` are the observed run. The tool-independent check above is a mathematical bound for the exact positive image series, not a binary64 error certification. The two series are equal by Neumann reflection / Poisson summation. No independent solver or library feature. See the separate Lean check below for exactly what was formalized.

## Finite pulse: why width much smaller than observation time is not enough

This is an early-time comparison in the same ideal slab. Finite-pulse corrections are standard in laser-flash measurements; see [Rear-surface integral method for calculating thermal diffusivity, §2](https://www.sciencedirect.com/science/article/pii/S0017931019317454). The comparison below concerns the immediate rear-face tail, not the usual half-rise inference or a priority claim.

For a rectangular pulse of duration \(\sigma\) and the same total energy, let \(G(\tau,\sigma)=\int_0^1F(\tau-\sigma u)\,du\) for \(\tau>\sigma\), measuring time from **pulse onset**. Here \(F(t)=2(\pi t)^{-1/2}\exp[-1/(4t)](1+E(t))\) with \(0\le E(t)\le e^{-2/t}/(1-e^{-2/t})\). Put \(\sigma=\lambda\tau^2\), with \(\lambda\) in any fixed bounded interval. Then
\[
\frac{F(\tau-\sigma u)}{F(\tau)}
= (1-\lambda\tau u)^{-1/2}
  \exp\!\left[-\frac{\lambda u}{4(1-\lambda\tau u)}\right]
  \frac{1+E(\tau-\sigma u)}{1+E(\tau)}.
\]
The right side differs from \(e^{-\lambda u/4}\) by \(O(\tau)\) uniformly in \(u\) and bounded \(\lambda\) (for \(\lambda\tau\le1/2\)). Thus
\[
\frac{G(\tau,\lambda\tau^2)}{F(\tau)}
=\frac{1-e^{-\lambda/4}}{\lambda/4}+O(\tau)
\]
with value 1 at \(\lambda=0\). In particular a pulse with \(\sigma=o(\tau)\) can still have order-one relative effect: \(\sigma=4\tau^2\) gives a ratio approaching 0.63212, not 1. The width condition \(\sigma=o(\tau^2)\) suffices in this regime. A midpoint-shifted impulse also differs on this scale: its ratio to the onset impulse tends to \(e^{-\lambda/8}\), strictly less than the rectangular-pulse factor for \(\lambda>0\).

This test distinguishes a timing assumption from underflow: the integrand below compares analytic ratios without computing either exponentially small temperature. At \(\tau=10^{-5}\), the ratios at \(\lambda=4,16\) are 0.6321194 and 0.2454104. Numerical quadrature is a check, not the proof of the uniform error above.

```js
// Add to the existing laser-flash fixture or paste in Node. τ is measured from pulse onset.
function imageTail(t){
  let sum=1;
  for(let k=1;;k++){const a=Math.exp(-k*(k+1)/t);sum+=a;if(a<1e-17) return sum;}
}
function ratio(t,lambda,n=2048){
  if(lambda*t>=1) throw Error('read must come after pulse');
  let sum=0;const s=imageTail(t);
  for(let k=0;k<=n;k++){
    const u=k/n, a=1-lambda*t*u;
    const f=Math.exp(-lambda*u/(4*a))/Math.sqrt(a)*imageTail(t*a)/s;
    sum+=f*(k===0||k===n?1:k%2?4:2);
  }
  return sum/(3*n);
}
for(const lambda of [4,16]){
  const limit=-Math.expm1(-lambda/4)/(lambda/4);
  const rows=[1e-2,1e-3,1e-5].map(t=>[t,ratio(t,lambda)]);
  console.log({lambda,limit,rows});
  if(Math.abs(rows.at(-1)[1]-limit)>1e-4) throw Error('incorrect short-time crossover');
}
```

## Lean check, relative tail only

[`ImageTail.lean`](ImageTail.lean) checks summability and the relative upper bound \(r^2/(1-r^2)\) for the positive image tail \(\sum_{k\ge0}r^{(k+1)(k+2)}\), for every \(0\le r<1\). This is the bound used above after \(r=e^{-1/\tau}\); the substitution and derivation of the image representation are outside the Lean file. In particular, stating summability separately excludes a vacuous use of Lean's undefined-series convention.

[CI run 48368584673](https://github.com/T1mberland/yuruphys/actions/runs/48368584673/job/148534215467) checked the theorem in addition to the normal release gate. The declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. It does not verify the heat kernel identity, finite pulse asymptotics, quadrature, or floating-point rounding. Ordinary Mathlib sufficed, so no new yuruphys library feature was added.
