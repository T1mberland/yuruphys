# D09: laser-flash heat diffusion at early times

## Input

In the ideal laser-flash thermal diffusivity model, a uniform insulated slab of thickness L absorbs an instantaneous surface impulse at the front. Take diffusion coefficient α>0 and assume no lateral variations, no radiation loss, and no pulse duration. Model the initial condition as unit mass at the boundary x=0, then use the Neumann heat kernel for t>0. Compute the temperature rise at x=L relative to its final equilibrium rise. Give its leading short-time behavior in τ=αt/L² and estimate the relative remainder. Check τ=0.01, 0.001 and 0.0001 in binary64; explain any result that is zero or negative.

Physical reference: W. J. Parker, R. J. Jenkins, C. P. Butler and G. L. Abbott, [Flash Method of Determining Thermal Diffusivity, Heat Capacity, and Thermal Conductivity](https://doi.org/10.1063/1.1728417), J. Appl. Phys. 32 (1961), 1679–1684. This benchmark uses the ideal isolated one-dimensional slab and an instantaneous front-face impulse; real specimens and temperature sensors are not modelled. Initial unit mass is the Neumann kernel evaluated at a boundary, not interior point data with a separate factor of two. Base version: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`.

## First pass

The front-mass cosine coefficients give F(τ)=1+2∑_{n≥1}(-1)^n exp(−π²n²τ). For the short-time estimate, images at x/L=1−2k have distances 1,1,3,3,…; reflection at the front doubles the free kernel. Thus F(τ) = [2/√(πτ)] exp(−1/(4τ)) × [1+∑_{k≥1} exp(−k(k+1)/τ)]. The sum is at most exp(−2/τ)/(1−exp(−2/τ)). First numerical attempt is to truncate the cosine series once the term is below 10⁻¹⁷; this is an absolute tolerance, not a relative error bound.

## Outcome and actual failure

At τ=0.1, the two representations give 0.2928996518422408 and 0.2928996518422409. At 0.001, the alternating cosine sum reports about 1.40×10⁻¹⁷, whereas the positive images series gives 9.52×10⁻¹⁰⁸. At 0.0001, the spectral residual is about 3.85×10⁻¹⁶; even the positive binary64 temperature underflows, but the natural logarithm remains finite (−2495.274). An absolute stopping tolerance cannot justify even a rough *relative* claim at these times. A positive rounding residue is just as misleading as a negative value. Use the image representation in logarithmic form for short times; do not infer a zero rear-face temperature from underflow.

Run `node compare.mjs`. The data in `reference-v8.json` are the observed run. The tool-independent check above is a mathematical bound for the exact positive image series, not a binary64 error certification. The two series are equal by Neumann reflection / Poisson summation. No independent solver, Lean verification, or library feature in this step.
