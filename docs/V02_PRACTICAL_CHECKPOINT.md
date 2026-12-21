# v0.2 practical checkpoint: what the trials establish

**The clearest use so far is reviewing the handoff from a physical claim to its checked statement.** Keep the mathematical assumptions visible and freeze the requested statement separately. We have not shown that the ledger helps a solver find a proof faster, or that a new proof language is needed.

- **Scope:** In the [D02 negative control](https://github.com/T1mberland/yuruphys/blob/5840225a9fef2d4d5e006b0756ceff5c5752302797ba2a1f330e4f16af2e733b/experiments/expected-scope/README.md#verified-outcome) a genuine pointwise proof passed both Lean and the ledger but failed the independently fixed uniform target. The extra gate is an ordinary Lean type check, with the ledger making the declared premises inspectable. The negative candidate was deliberately constructed, not a spontaneous solver error.
- **Justification:** In [Draft #29](https://github.com/T1mberland/yuruphys/pull/29), the quartic partition example no longer assumes the finite integrated error or the Gaussian moment recurrence. These are proofs with standard Mathlib, not new checker features.
- **A confirmed reporting gap (D11):** A high-Q resonator estimate in a named Lean proposition exposes the same five assumptions as its expanded equivalent, but the original ledger displayed zero for the named statement. Ordinary Lean treated the two propositions as equal. [Draft #30](https://github.com/T1mberland/yuruphys/pull/30) adds an opt-in outer-assumption view, verified at 0/5/5 premises, and keeps the default unchanged. This is evidence for a targeted review feature, not an increase in solver capability.
- **Numerics:** The Fresnel, early laser-flash, and RC failures were reproduced numerically. Analytic correctness and numerical accuracy need separate evidence: symbolic factoring, positive-integral formulas, log-domain calculations and ordinary numerical checks corrected the demonstrated failures.

- **Checked boundary-condition contrast (D52):** For thermoelectric linear response, setting the electrical current to zero gives the heat coefficient \(K-L_{21}L_{12}/G\), while setting the electrical driving force to zero gives \(K\). The [Lean example and negative numerical instance](https://github.com/T1mberland/yuruphys/blob/0d49dbd01c8300534f3af6c73284429cfe0889bfd1dc4f421ba384720143b572/YuruPhys/Tests/PhysStep.lean) use named linear-response premises and the existing premise-report command. The [existing release verification gate](https://github.com/T1mberland/yuruphys/actions/runs/50303921579) passed. The incorrect interchange is a deliberately constructed control; the first pass did not make that mistake. This tests conditional algebra and reporting, not constitutive validity or a new checker feature.

- **Checked premise boundary (D53):** In Euler–Maruyama for the Ornstein–Uhlenbeck process, a finite nonnegative stationary variance with positive noise forces \(ah<2\), and its value is \((D/a)/(1-ah/2)\), not the continuous-time value \(D/a\). The [Lean example](https://github.com/T1mberland/yuruphys/blob/7eed65a821a8c1ddc4c332ab53b791f49210ffceaafa1b7baedeaf3c8c398e8b/YuruPhys/Tests/PhysStep.lean) starts from the variance-balance identity and verifies the conditional algebra, not the probabilistic derivation or existence of a stationary process. In the deliberately seeded zero-noise control, that identity also holds with a positive variance at \(ah=2\). The [CI log](https://github.com/T1mberland/yuruphys/actions/runs/50317833040/job/155212495286) shows all five explicit premises and standard axioms only. No spontaneous failure or new feature.

- **Checked system-boundary contrast (D54):** If an ideal source keeps capacitor voltage fixed while capacitance increases, the battery supplies twice the field-energy increase in the quasistatic lossless balance. The remaining half is positive mechanical work by the field. The same energy-balance calculation for the isolated system has no source term; reusing that balance at fixed voltage gives the wrong sign. The [Lean example](https://github.com/T1mberland/yuruphys/blob/62d877e495ee4b3dedbc8f04f2089ac8a1876868e302583ce421cb001bbca5d4/YuruPhys/Tests/PhysStep.lean) does not model switching, dissipation, or force as a function of geometry. [CI](https://github.com/T1mberland/yuruphys/actions/runs/50338676136/job/155285126350) reported three premises for fixed voltage and one for the isolated balance. The wrong-sign example is a seeded control, not an observed solver failure.

**Evidence boundary:** Use the examples below to choose candidate cases for review, not to estimate a solver success rate. D26–D51 record technical derivations and independent hand, numerical, or limiting checks, not Lean-verified physical results. Passing documentation CI does not verify the mathematics. The next evidence that would change the feature decision is a naturally occurring failure reproduced at the same checked entry point before and after a narrowly scoped fix.

## Pick the check that matches the failure

| Review question | Run or inspect | What a pass does not establish |
| --- | --- | --- |
| Did the solver prove the requested claim? | [D02: fixed target with a rejected pointwise substitute](https://github.com/T1mberland/yuruphys/blob/5840225a9fef2d4d5e006b0756ceff5c5752302797ba2a1f330e4f16af2e733b/experiments/expected-scope/README.md#verified-outcome) | The requested physical premises need their own review. |
| Did a name hide premises from the report? | [D11: same theorem expressed two ways](https://github.com/T1mberland/yuruphys/pull/30) | The opt-in report opens one specified definition, not arbitrary hidden assumptions. |
| Does the numerical implementation retain the analytic effect? | [D50: resonance below floating-point spacing](#d50-a-narrow-optical-resonance-needs-separately-represented-transmission-and-loss), [D46: waveguide cancellation](#d46-weak-damping-cuts-off-the-group-delay-of-a-single-waveguide-mode), [D47: matched versus independent stress](#d47-maxwell-shear-relaxation-keeps-a-stress-dependent-initial-slip) | Testing a sequence of parameter values does not prove a uniform bound. |
| Does the limit control the observable used in practice? | [D48: finite detector versus point density](#d48-a-renormalized-bound-state-converges-in-norm-while-its-point-density-diverges) | Norm convergence alone does not control singular or shrinking detectors. |
| Does a local calculation justify a global claim? | [D49: one patch versus a global action](#d49-a-locally-valid-lorentz-force-action-need-not-be-a-global-action) | A valid local force equation does not certify global exactness. |

For a new derivation, pick the closest check and keep one positive and one adverse case at the same entry point. A hand estimate is useful to identify what to test; a recurring, reproduced failure of the actual checker is what would justify changing it.

## Reproduce or inspect the individual cases

| Trial | Source checkpoint | Narrow outcome |
| --- | --- | --- |
| D01 | [Duffing oscillator](https://github.com/T1mberland/yuruphys/commit/0b5ba7a854d5f5b92933b82880a179594e5ce377e390a42b4961c6247a7507e6) | Missing frequency correction; symbolic check caught it. Ordinary identities sufficed. |
| D02 | [Overdamped oscillator](https://github.com/T1mberland/yuruphys/commit/d2c8e1788a314a9c62e729cad9f1c140129bfd4869c20d06a5b62cd281fcf539) | Pointwise vs uniform window and initial preparation. Separate seeded type test checks the handoff. |
| D03 | [Parametric resonance](https://github.com/T1mberland/yuruphys/commit/95de61a0d3a9b6aabc7b2a819ef83d350f4b7e2a283add0c8e476510fe97030e) | Conditional spectral test verified; stability boundary is not implied by the approximation alone. |
| D04 | [Finite-pulse spectrum](https://github.com/T1mberland/yuruphys/commit/e273413f175fe77659f893d7e995343490c1caf52cbdbc2b9ea831dcd65498b0) | Numerical cross-check exposed frequency truncation; numerical only. |
| D05 | [Lattice stability](https://github.com/T1mberland/yuruphys/commit/f8699ca68f217ae65074e28bc12e885b7df1102791ee545ee5ae81eeab52f6a9) | Scalar-mode energy check passes; does not prove a full-grid continuum error. |
| D06 | [Impulse with drag](https://github.com/T1mberland/yuruphys/commit/e8dc9c5b668390ae7a6bac212cb5290342b9721a05004314e20f3125234d2a17) | The pulse-to-relaxation time ratio controls the validity of the approximation; numerical control. |
| D07 | [Quartic partition function](https://github.com/T1mberland/yuruphys/commit/6206734cad38983845acb83ecb0ba7f154d5f8b47fa82e510c932a929dedb421) | Direct subtraction loses the least-term error; separate Draft #29 verifies the finite-order bound, not optimal truncation. |
| D08 | [Critical-angle Fresnel optics](https://github.com/T1mberland/yuruphys/commit/58e3df5fe920505ead570e2b94cb959875f7e9b7278ecc6d35948a0a8de343b9) | Signed detuning can round away. Fixed-material asymptotic also fails under a particular joint grazing limit. |
| D09 | [Laser-flash heat diffusion](https://github.com/T1mberland/yuruphys/commit/be88eb0f92a8556ecb10b42260e95183b125bdbb5cc29fef332ea463c4fa2b33) | Early tails need a stable representation and a pulse-width assumption; Lean verifies one series-tail bound, not the heat model. |
| D10 | [RC thermal noise](https://github.com/T1mberland/yuruphys/commit/38f6494f597b4f45bd62275160260dde83d8e79faeb5f9612155a14df743a6af) | Initial preparation changes short-window scaling. Lean rejects the stronger claim by a constructive counterexample in the model. |
| D11 | [High-Q resonator startup](https://github.com/T1mberland/yuruphys/blob/cbb36a3cfb33c991d6775c6702c071d9efb6b575996c62d34a0cc08e8805f6e6/experiments/resonator-startup-d11/OUTCOME.md) | Ordinary Lean rejects the steady-state stand-in; the opt-in ledger mode makes five conditions visible again when the correct theorem uses a named statement. |
| D12 | [Phase-modulated interferometry](https://github.com/T1mberland/yuruphys/blob/f1a08651c413255e4b0b36f873bb56f7026278ca80cd70f011b2b11511614e0b/experiments/interferometer-harmonics-d12/OUTCOME.md) | A first-harmonic zero destroys the sign information; a higher harmonic restores it with a finite noise margin. No Lean or new feature. |
| D13 | [Basset pulse response](https://github.com/T1mberland/yuruphys/blob/879c202b44440a389ffce1633581cec2ec8e07fba39720c2f119738e4bd6d54a/experiments/basset-pulse-d13/OUTCOME.md) | Fixed-history late-time and fixed-time weak-history require different estimates. A real quadrature failure was fixed by reparameterization, not by a Lean feature. |
| D14 | [Photon detector dead time](https://github.com/T1mberland/yuruphys/blob/8912f0e9e83d32ca2c5a4e228d2ca84bb7261db6b78b6982169c03c9e1501e49/experiments/detector-dead-time-d14/OUTCOME.md) | The full timestamp law can be nonidentifying after a click, but a guaranteed live start restores identifiability. Self-check and simulation only. |
| D15 | [Quintic Wick coefficients](https://github.com/T1mberland/yuruphys/blob/035390d9195f5815dba703c84e57cfe98935747e24a0aa67f8b28f5cd2fa83d5/experiments/wick-quintic-d15/OUTCOME.md) | [Ordinary Lean CI](https://github.com/T1mberland/yuruphys/actions/runs/48427793209/job/148745973853) checks three scalar identities. Variance scaling is stipulated and no stochastic limit is verified. |
| D16 | [Repeat-scan registration](https://github.com/T1mberland/yuruphys/blob/acf55e1fce844c3f2fbb3dcb5f13b08504520165c7f554ba2040d81225106fd1/experiments/roughness-registration-d16/OUTCOME.md) | Noise cancels at the expectation level, but misregistration changes the exponent and can change the sign. Separate numerical cancellation was reproduced. No Lean or measured data. |

| D17 | [Imperfection-sensitive buckling](#d17-first-unaided-solver-pass-2026-12-16) | Lean verifies stationarity and a nearby strict decrease in the scalar potential; ordinary Lean caught writing errors, not an error in the physical derivation. |
| D18 | [Shutter blur in particle tracking](#d18-shutter-blur-and-localization-noise-in-particle-tracking) | Variance plus twice lag-one covariance isolates diffusivity even with unknown shutter shape; localization variance is not identified. Hand review only. |
| D19 | [Conducting-slab impedance](#d19-backing-dependent-surface-impedance-of-a-conducting-slab) | Backing conditions give different thin-film limits; the thick-film difference decays exponentially. Numerical cross-check, no Lean. |
| D20 | [Active Gaussian harmonic trap](#d20--a-gaussian-histogram-is-not-a-dynamical-equilibrium-test) | Matching the stationary histogram and force response does not match the covariance in time. Numerical ODE check, no Lean. |
| D21 | [Transition-detector location](#d21--the-location-of-a-transition-detector-changes-the-prefactor) | Changing the detector changes the escape-time prefactor even with the same activation exponent. Hand review, no Lean. |
| D22 | [Blocking vs reservoir electrolyte](#d22--a-closed-electrolyte-cell-and-a-fixed-reference-reservoir-are-not-interchangeable) | A common-mode voltage is invisible only when the reference shifts as well or the cell is isolated. Hand review, no Lean. |
| D23 | [Nonmodal shear-flow growth](#d23--nonmodal-transient-growth-in-a-two-amplitude-shear-flow-reduction) | The transient-growth threshold depends on the allowed initial directions. Hand and scalar numerical checks, no Lean. |
| D24 | [Grazing-angle absorption](#d24--grazing-angle-absorption-in-an-optically-thin-slab) | The grazing region yields a logarithmic enhancement for isotropic launch, but not cosine-weighted launch. Analysis and quadrature, no Lean. |
| D25 | [Non-isothermal Brownian ring](#d25--small-mass-and-circulation-on-a-non-isothermal-ring) | The Itô drift and stationary circulation depend differently on temperature and friction. Formal closure and independent sign check, no Lean. |
| D26 | [Taylor dispersion before the long-time regime](#d26--taylor-dispersion-before-the-long-time-regime) | Short-time velocity correlations versus long-time effective diffusion. |
| D27 | [A randomly gated absorbing boundary](#d27--a-randomly-gated-absorbing-boundary) | Matching the mean does not identify the gated exit-time law. |
| D28 | [A local lattice residual does not control long-time phase](#d28--a-local-lattice-residual-does-not-control-long-time-phase) | Small local dispersion errors can accumulate at long times. |
| D29 | [Magnetometry of a London sphere versus transport](#d29--magnetometry-of-a-london-sphere-versus-transport) | Magnetic shielding is not a DC transport test. |
| D30 | [Weakly damped capacitor charging: heat, terminal state, and order of limits](#d30--weakly-damped-capacitor-charging-heat-terminal-state-and-order-of-limits) | Heat depends on the order of weak damping and late time. |
| D31 | [A critical-angle optical beam: finite centroid versus a singular phase derivative](#d31--a-critical-angle-optical-beam-finite-centroid-versus-a-singular-phase-derivative) | A finite beam centroid need not locate the peak. |
| D32 | [Shared thermal-current noise in a two-body bolometer model](#d32-shared-thermal-current-noise-in-a-two-body-bolometer-model) | Shared thermal-link fluctuations have opposite signs. |
| D33 | [Settling in a quiescent fluid with a Basset history term](#d33-settling-in-a-quiescent-fluid-with-a-basset-history-term) | Fluid memory produces an algebraic terminal lag. |
| D34 | [Variable-mass chain pickup: momentum flux does not fix the energy loss](#d34-variable-mass-chain-pickup-momentum-flux-does-not-fix-the-energy-loss) | Capture and conservative closure are different models. |
| D35 | [Correct Jarzynski mean, infinite variance, and what staged quenches fix](#d35-correct-jarzynski-mean-infinite-variance-and-what-staged-quenches-fix) | The work estimator can have infinite variance. |
| D36 | [A trap arriving at its target does not mean the particle has equilibrated](#d36-a-trap-arriving-at-its-target-does-not-mean-the-particle-has-equilibrated) | Moving the trap does not deliver a final Gibbs state. |
| D37 | [A flux quantum restores the spectrum, not the evolved quantum state](#d37-a-flux-quantum-restores-the-spectrum-not-the-evolved-quantum-state) | Returning the spectrum does not return the quantum state. |
| D38 | [Two heat baths: time reversal of one observed coordinate can miss heat flow](#d38-two-heat-baths-time-reversal-of-one-observed-coordinate-can-miss-heat-flow) | A reversible observed coordinate can hide heat flow. |
| D39 | [A Turing band does not determine stability on a finite interval](#d39-a-turing-band-does-not-determine-stability-on-a-finite-interval) | Finite-box modes can miss an instability band. |
| D40 | [Finite-source microlensing: the aligned image is an annulus, not a point-source divergence](#d40-finite-source-microlensing-the-aligned-image-is-an-annulus-not-a-point-source-divergence) | A point-source approximation fails at the source limb. |
| D41 | [Thin-membrane diffusion: late-time transfer can hide a finite permeability](#d41-thin-membrane-diffusion-late-time-transfer-can-hide-a-finite-permeability) | Late-time transfer can hide finite membrane resistance. |
| D42 | [Free Gaussian packets: identical initial histograms do not fix focusing](#d42-free-gaussian-packets-identical-initial-histograms-do-not-fix-focusing) | Identical initial histograms can hide wave-packet focusing. |
| D43 | [Gyroscopic stabilization and weak damping](#d43-gyroscopic-stabilization-can-fail-under-arbitrarily-weak-damping) | Decreasing an indefinite energy does not prevent growth. |
| D44 | [Wall slip and pumping power](#d44-wall-slip-saves-pumping-work-at-fixed-flow-not-at-fixed-pressure-gradient) | Slip saves energy at matched flow, not matched driving. |
| D45 | [Tuned absorber and measurement zeros](#d45-a-tuned-absorber-can-stop-the-measured-mass-without-stopping-the-system) | A zero in the measured mass does not imply no internal motion. |
| D46 | [Weak damping near waveguide cutoff](#d46-weak-damping-cuts-off-the-group-delay-of-a-single-waveguide-mode) | A phase slope is not a pulse or a delay at fixed transmission. |
| D47 | [Maxwell shear relaxation and initial stress](#d47-maxwell-shear-relaxation-keeps-a-stress-dependent-initial-slip) | The diffusion rate can be right while its initial amplitude is wrong. |

## Next evaluation before adding a feature

Freeze one new physical task, its acceptance statement and resource budget. Keep the solver input separate from the reference and from the independently specified Lean target. Compare three workflows on the same input: text plus numerical checks, ordinary Lean with the frozen target, and the same Lean target plus the yuruphys report. Use equal review time and record (i) wrong claims accepted, (ii) missing/incorrect assumptions identified, and (iii) time or iterations to reach an accepted claim. Preserve raw outputs; do not score an unusable result as a proof just because its declaration elaborates.

For a first paired audit, the D11 named-vs-expanded pair is a positive control for the assumption report; a numerical-only failure such as D13 is a negative control. Neither can count as independent evidence on a fresh task.

These trials are exploratory cases, not a blinded study or a success-rate estimate. D17–D23 provide first unaided solver outputs and independent checks of those outputs, not matched timing or evidence that the tool improves solver success. Some include ordinary Lean or numerical checks only. Add functionality only if a failure survives the existing checks and the smallest proposed change reproducibly catches or resolves it.


### D17 reviewer specification: imperfection-sensitive buckling

Source for the reviewer: [Hutchinson and Amazigo, *Imperfection-Sensitivity of Eccentrically Stiffened Cylindrical Shells*, AIAA Journal 5 (1967), 392–401](https://web-static-aws.seas.harvard.edu/hutchinson/papers/308.pdf). This is the physical motivation, not a source for the exact coefficients of the benchmark's one-mode *subcritical* potential. The benchmark takes that potential as given: neither Lean arm gets credit for deriving or validating a collapse load for a real shell.

Give only this task text to a fresh solver, without this checkpoint, the source paper's answer, or a reviewer correction:

> A one-mode elastic stability model, near the critical load of the perfect structure, has dimensionless potential `V(x) = s*x^2/2 - x^4/4 - e*x`, where `s>0` is the distance below the perfect critical load and `e>0` is a small imperfection. Follow the equilibrium continued from small positive displacement at large `s`. Determine the load margin at which this branch first ceases to be a strict local minimum. Explain what is guaranteed by this model and what is not. Give one check that distinguishes the predicted instability from the mere existence of a stationary point.

Before seeing the solver output, the reviewer freezes the expected claim (branch, loss of stability and coefficient), its formal statement if applicable, and a counter-check on another stationary root. Preserve the original response and give both Lean review arms the **same candidate and expected type**. The baseline can use ordinary Lean pretty-printing, unfolding and axiom inspection. The other arm gets those tools plus the ledger, at the same review budget. Log which concrete assumption was missed or found, and time spent; if the two arms identify everything, do not claim a success-rate benefit. Run both reviewers independently so neither sees the other arm's notes. A deliberately seeded control, if used, is scored separately from the untouched first response. Do not add a feature on the strength of the seeded control.

Status: fresh unaided pass, frozen Lean target and ledger check are recorded below.

### D17 first unaided solver pass (2026-12-16)

The solver received only the prompt above in a fresh context, without the reference, acceptance criteria, or a reviewer correction. The reference criteria were fixed before dispatch. This pass used no Lean and no yuruphys. The repository comparator remains `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6` for a later tool comparison.

**Raw initial answer**

```markdown
The branch loses stability at the dimensionless load margin
\[
s_* = 3(e/2)^{2/3}.
\]

Indeed, \(V'(x)=sx-x^3-e\), so positive equilibria satisfy \(s=x^2+e/x\). The branch starting at \(x\sim e/s\) for large \(s\) follows the smaller positive root as \(s\) decreases. Along it,
\[
V''(x)=s-3x^2=e/x-2x^2>0
\]
until \(x_*=(e/2)^{1/3}\). There \(s_*=3x_*^2\), and the minimum meets the neighboring local maximum in a fold.

A zero second derivative alone does not establish loss of a strict minimum. Here the exact energy change at the fold is
\[
V(x_*+h)-V(x_*)=-x_*h^3-\tfrac14h^4,
\]
which is negative for arbitrarily small \(h>0\). Thus the fold point is stationary but is not a local minimum.

The model guarantees the loss of this **local, one-mode equilibrium minimum** on quasistatic continuation and predicts the \(e^{2/3}\) margin. It does not establish the actual failure load of a full structure, rule out earlier instability in another mode or under finite disturbances, or predict the post-instability motion. The quartic potential is unbounded below and supplies no global stable state.
```

**Review against the frozen criteria:** Pass for the continued small-displacement branch, the threshold and its coefficient, the fact that a stationary fold is not a minimum, and the limits of the one-mode model. The exact cubic-plus-quartic energy change gives the requested negative control at the fold. There was no failure on this first pass, so it does not motivate a feature. The proof fixture has now been run through both tool entry points; see below. No comparative accuracy or speed claim.

**Paired tool outcome.** Against the same frozen claim, the [first ordinary-Lean run](https://github.com/T1mberland/yuruphys/actions/runs/49735638559) rejected a computable definition using real division and an unclosed function-equality goal in the derivative proof. The witness proof itself already passed. This was a translation failure, not an incorrect physical derivation. After marking the definition noncomputable and stating the derivative target explicitly, [the same fixture passed both checks](https://github.com/T1mberland/yuruphys/actions/runs/49737047481/job/153216539836). Ordinary Lean checked that the submission had the frozen joint type and printed only standard axioms. The ledger reported no proposition premise for stationarity, and exposed (0<q) and (0<δ) for the fold-point loss, with consistency marked `not_assessed`. It did not need a new feature and did not independently substantiate the physical model. No timing comparison of human or AI reviewers was performed. [Exact checked fixture](https://github.com/T1mberland/yuruphys/blob/06ee62df0d0dafc89964180a8860c3fdfae1b4cf4f3d4550382d66c7a7120cf4/experiments/buckling-fold-d17/Fold.lean).

### D18: shutter blur and localization noise in particle tracking

Reviewer source: [Berglund (2010), *Statistics of camera-based single-particle tracking*](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.82.011917). The solver saw only the prompt below, without the source or acceptance criteria. This is a population-moment check of the given camera model, not a test on measured tracks.

> A microscope records a freely diffusing 1D particle, X(t), with independent centered Brownian increments of variance 2D times elapsed time. Frames start every Δ>0. Within each frame the camera integrates position using the same nonnegative normalized shutter profile w on [0,Δ], then adds independent centered localization errors of variance σ², independent of X. Thus Y_j=∫_0^Δ w(s)X(jΔ+s)ds+η_j. From the population variance of Y_{j+1}−Y_j and its lag-one covariance, determine what can be inferred about D and σ² if w is known, and what changes if w is unknown. Give the formulas for uniform exposure on [0,τ] with 0<τ≤Δ, and explain why treating frame increments as independent can fail. Derive from the model rather than quoting a formula.

**Raw first response**

```markdown
Write \(Z_j=Y_{j+1}-Y_j\), \(V=\operatorname{Var}(Z_j)\), and \(C=\operatorname{Cov}(Z_j,Z_{j+1})\). Let \(F(u)=\int_0^u w(s)\,ds\). Then the Brownian part of \(Z_j\) is
\[
\int_0^\Delta F(u)\,dX(j\Delta+u)
+\int_0^\Delta [1-F(u)]\,dX((j+1)\Delta+u).
\]
Indeed, within frame \(j\), the increment at offset \(u\) contributes fully to the next frame’s average but contributes only \(1-F(u)\) to the current one. Within frame \(j+1\), it contributes \(1-F(u)\) to the next average and nothing to the current one. These weighted integrals can be obtained by approximating with sums of independent Brownian increments.

Set \(I=\int_0^\Delta F(u)[1-F(u)]\,du\). The variance is the sum of the two squared-weight integrals times \(2D\), plus the variance \(2\sigma^2\) of \(\eta_{j+1}-\eta_j\). For the lag-one covariance, only frame \(j+1\) and the error \(\eta_{j+1}\) are shared. The Brownian weights multiply to \(F(1-F)\), and the shared error enters with opposite signs. Thus
\[
V=2D\Delta-4DI+2\sigma^2,\qquad
C=2DI-\sigma^2.
\]

In particular, **\(D=(V+2C)/(2\Delta)\) whether or not the shutter is known.** If \(w\) is known, \(\sigma^2=2DI-C\). Otherwise, the data determine only \(\sigma^2-2DI=-C\), so for \(D>0\) the localization variance is generally not identifiable. The shutter gives bounds: for an ordinary integrable profile, \(0<I<\Delta/4\), so \(-C<\sigma^2<D\Delta/2-C\), subject also to \(\sigma^2\ge0\). If \(D=0\), then \(\sigma^2=-C\) regardless of shutter.

For a uniform exposure on \([0,\tau]\), \(F(u)=\min(u/\tau,1)\), hence \(I=\tau/6\). This gives
\[
V=2D(\Delta-\tau/3)+2\sigma^2,\qquad
C=D\tau/3-\sigma^2,\qquad
\sigma^2=D\tau/3-C.
\]
Adjacent frame increments need not be independent: the shutter makes them share Brownian motion with positive covariance, while the shared localization error contributes negative covariance. A nonzero \(C\) rules out independence; even \(C=0\) can reflect cancellation and does not establish independence under the stated assumptions.
```

**Review:** Pass. The shutter-dependent terms have opposite signs in the variance and lag-one covariance, so the diffusivity can be recovered without the shutter profile. As a separate identifiability check, take two different uniform exposure lengths τ and choose σ² = Dτ/3 for each. The two models give the same population variance 2DΔ and zero lag-one covariance, despite different localization variances. The unaided solver did not need a correction. No Lean execution or feature change for this case.

### D19: backing-dependent surface impedance of a conducting slab

Physical motivation: [NRAO, *Surface impedance of conductors of finite thickness*](https://library.nrao.edu/public/memos/alma/main/memo245.pdf). The source was not shown to the solver. The back-face boundary conditions come from the prompt, not from a claim that either is a free-space interface.

> A laterally infinite Ohmic conducting slab occupies 0<x<d, with real σ, μ, ω>0. Use exp(iωt), neglect displacement current, and write tangential phasors with H'=-σE and E'=-iωμH. Hold H(0)=H0≠0. For each of two separately imposed backing conditions, (A) H(d)=0 and (B) E(d)=0, derive the surface impedance Z=E(0)/H0, the first nonzero real and imaginary contributions when d is much smaller than the skin depth, and the thick-slab limit. Include one energy or sign check and state whether the same measured front-face loading can distinguish the back condition in both limits. Treat the backing conditions as imposed, not as generic free-space boundary conditions.

**Raw first response**

```markdown
Let \(\delta=\sqrt{2/(\omega\mu\sigma)}\) and \(k=(1+i)/\delta\), so \(k^2=i\omega\mu\sigma\). The equations give \(H''=k^2H\) and \(E=-H'/\sigma\).

**A. \(H(d)=0\).** The field is \(H(x)=H_0\sinh(k(d-x))/\sinh(kd)\), so
\[
Z_A=\frac{k}{\sigma}\coth(kd)
=\frac1{\sigma d}+i\frac{\omega\mu d}{3}
+O\!\left(\frac{|k|^4d^3}{\sigma}\right).
\]
The thin slab has a dominant resistive load \(1/(\sigma d)\): the magnetic field has to drop from \(H_0\) to zero over distance \(d\), so \(E=-H'/\sigma\) is large.

**B. \(E(d)=0\).** Here \(H'(d)=0\), giving \(H(x)=H_0\cosh(k(d-x))/\cosh(kd)\) and
\[
Z_B=\frac{k}{\sigma}\tanh(kd)
=i\omega\mu d+\frac{\sigma(\omega\mu)^2d^3}{3}
+O\!\left(\frac{|k|^6d^5}{\sigma}\right).
\]
Now \(H\) is nearly constant through the thin slab. Integrating \(E'=-i\omega\mu H\) from the zero at the back gives the leading inductive load \(i\omega\mu d\); the resistive contribution is cubic in \(d\).

**Sign check.** The field equations give \((EH^*)'=-\sigma|E|^2-i\omega\mu|H|^2\). The product vanishes at the back for either imposed condition, so
\[
Z|H_0|^2=\int_0^d \bigl(\sigma|E|^2+i\omega\mu|H|^2\bigr)\,dx.
\]
Both real and imaginary parts are positive with the stipulated convention.

For \(d/\delta\to\infty\), both impedances tend to \((1+i)/(\sigma\delta)\). Front-face loading distinguishes the conditions in the thin limit, but not in the strict thick limit. At finite thickness they are mathematically distinct, with
\[
Z_A-Z_B=\frac{2k/\sigma}{\sinh(2kd)}
\sim \frac{4k}{\sigma}e^{-2kd},
\]
so the measurement precision needed to distinguish them becomes exponentially demanding.
```

**Review:** Pass. The two thin-film impedances have different leading orders, and the formula for their difference quantifies how the backing condition becomes hard to identify in the thick regime. The power identity independently checks the sign convention. No correction, Lean verification, or feature change for this case.


### D20 — A Gaussian histogram is not a dynamical equilibrium test

**Protocol.** A fresh blind solver received only the problem below, with no repository, paper, known solution, or tools. Baseline main: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`. Physics context (not supplied to solver): Martin et al., [Statistical mechanics of active Ornstein–Uhlenbeck particles](https://doi.org/10.1103/PhysRevE.103.032607). The benchmark uses a simple harmonic/linear instance, not a claim of novelty.

**Exact physics prompt**

> A stationary overdamped particle in a harmonic trap has dx = (−a x + v + μ f(t)) dt + √(2D) dW, dv = −b v dt + √(2b A) dB, with independent Brownian noises, a,b,μ>0, D≥0 and A>0. Before t=0 let f=0 and assume the joint stationary law. At t=0 either apply a small constant force or continue unforced. Compute the step response of E[x(t)] and stationary unforced covariance C(t)=E[x(t)x(0)] for t≥0, including the case a=b. A collaborator calibrates an effective constant temperature from the static compliance and equal-time variance. Does it also make the equilibrium time-domain identity (step compliance) = [C(0)−C(t)]/(k_B T_eff) hold for all t? Justify and explain what can or cannot be inferred from the stationary position histogram alone. Return derivation, not code.

**First answer, unedited**

The response to a constant force \(f_0\) switched on at \(t=0\) is
\[
\mathbb E_f[x(t)]-\mathbb E_0[x(t)]
=f_0 J(t),\qquad J(t)=\frac{\mu}{a}(1-e^{-at}).
\]
Indeed, the stationary initial means vanish, the force does not affect \(v\), and the position mean satisfies \(\dot m=-am+\mu f_0\). The response is exactly linear, so smallness of \(f_0\) is unnecessary in this model.

For the unforced covariance, stationarity gives \(\mathbb E[v^2]=A\). Writing \(q=\mathbb E[xv]\) and \(s=\mathbb E[x^2]\), the stationary Itô equations yield
\[
0=-(a+b)q+A,\qquad 0=-2as+2q+2D;
\quad q=\frac A{a+b},\qquad s=\frac{D+q}{a}.
\]
The independent future noise increments give \(\mathbb E[v(t)x(0)]=q e^{-bt}\), so \(C'=-aC+qe^{-bt}\) with \(C(0)=s\). Thus
\[
C(t)=s e^{-at}+q\int_0^t e^{-a(t-u)}e^{-bu}\,du
=\begin{cases}
s e^{-at}+q\dfrac{e^{-bt}-e^{-at}}{a-b}, & a\ne b,\\[6pt]
(s+qt)e^{-at}, & a=b .
\end{cases}
\]

The static calibration fixes \(k_BT_{\rm eff}=s/J(\infty)=(D+q)/\mu\). It does **not** restore the equilibrium identity: at every finite \(t>0\), the integral term above is strictly positive, so
\[
J(t)-\frac{C(0)-C(t)}{k_BT_{\rm eff}}
=\frac q{k_BT_{\rm eff}}\int_0^t e^{-a(t-u)}e^{-bu}\,du>0.
\]
They agree at \(t=0\) and in the long-time limit. A short-time check is \(C'(0+)=-D\): the covariance-based prediction has initial slope \(\mu D/(D+q)\), not \(\mu\). In particular, when \(D=0\) the covariance has zero initial slope even though the response does not.

The stationary position histogram is exactly \(N(0,s)\), since the stationary linear system is Gaussian. An equilibrium white-noise OU process with the same \(a,\mu\) and diffusion \(as=D+q\) has the same histogram and even the same force response, but its covariance is \(s e^{-at}\). Thus the histogram measures the variance and supports a static temperature fit if the compliance is known independently; it cannot diagnose equilibrium or separate thermal diffusion from persistent forcing.

**Review:** Pass. An independent RK4 check of the two-component conditional-covariance ODE (4,000 equal steps to each endpoint) agreed with the formula at 54 combinations: \(a,b\in\{0.5,1,4\}\), \(D\in\{0,0.7\}\), \(t\in\{0.03,0.3,3\}\), \(A=1.3\); maximum absolute error \(1.29\times10^{-14}\). This checks the expression, not the SDE assumptions or a physical experiment. The matched passive comparator is a negative control for inferring equilibrium from the histogram, not an observed failure of the solver. No Lean validation, ledger delta, or feature change is claimed.


### D21 — The location of a transition detector changes the prefactor

**Protocol.** Fresh blind solver, without project context, reference, answer, or tools. Baseline main: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`. Reference checked after: Lelièvre, Le Peutrec and Nectoux, [Eyring–Kramers exit rates: the case with saddle points on the boundary](https://arxiv.org/abs/2207.09284). This benchmark is a one-dimensional worked check, not a novelty claim.

**Exact physics prompt**

> An overdamped particle obeys dX_t = −V'(X_t)dt + sqrt(2 ε)dW_t on the real line, V(x)=(x²−1)²/4, X_0=−1, ε>0 small. A device records a transition when the particle first reaches the position b; the left endpoint −∞ is natural, not a wall. Compute the exact integral for the mean recording time and its leading small-ε asymptotic including the prefactor when b=0 and when b=1. To resolve how sensitive the apparent transition rate is to detector placement, also calculate the asymptotic for b=c sqrt(ε) with c any fixed real number. Distinguish modeled first detection from an irreversible transition and state what form of the asymptotic in c you are asserting. Do not write code.

**First answer, unedited**

Let \(T_b=\inf\{t\ge 0:X_t=b\}\), with \(b>-1\). The exact mean is
\[
\mathbb E_{-1}T_b
=\frac1\varepsilon\int_{-1}^{b}e^{V(y)/\varepsilon}
\left(\int_{-\infty}^{y}e^{-V(z)/\varepsilon}\,dz\right)dy.
\]
Indeed, the backward equation is \(\varepsilon u''-V'u'=-1\), with \(u(b)=0\). Multiplication by \(e^{-V/\varepsilon}\) and integration from the natural left endpoint gives \(\varepsilon e^{-V(y)/\varepsilon}u'(y)=-\int_{-\infty}^y e^{-V(z)/\varepsilon}dz\). The homogeneous addition would grow like the scale function at \(-\infty\); the natural-boundary mean is the solution without that term, not a solution with reflection at a finite wall.

The barrier height is \(V(0)-V(-1)=1/4\). For \(y\) in a fixed small neighborhood of \(0\), the inner integral is uniformly asymptotic to \(\sqrt{\pi\varepsilon}\), by the minimum at \(-1\) with \(V''(-1)=2\). The outer integral localizes at \(0\), where
\[
V(y)=\frac14-\frac{y^2}{2}+\frac{y^4}{4}.
\]
With \(y=\sqrt{\varepsilon}\,s\), the outer integral retains the Gaussian mass on the part of the saddle neighborhood before the detector. Thus
\[
\begin{aligned}
\mathbb E_{-1}T_0 &\sim \frac{\pi}{\sqrt2}\,e^{1/(4\varepsilon)},\\
\mathbb E_{-1}T_1 &\sim \sqrt2\,\pi\,e^{1/(4\varepsilon)},\\
\mathbb E_{-1}T_{c\sqrt\varepsilon}
&\sim \sqrt2\,\pi\,\Phi(c)\,e^{1/(4\varepsilon)},
\end{aligned}
\]
where \(\Phi\) is the standard normal CDF. The last equivalence holds for each fixed real \(c\), with relative error \(o(1)\) uniformly on compact \(c\)-sets; it is not an assertion of uniform relative error for unbounded \(c=c(\varepsilon)\). In particular \(\Phi(0)=1/2\), while the fixed detector at \(1\) includes the full saddle Gaussian; the latter was evaluated separately.

If the apparent rate is defined as reciprocal mean, the detector at \(0\) gives twice the rate of the detector at \(1\). A first arrival at \(0\) does not imply commitment: by symmetry, conditional on first arriving there, the probability of hitting \(+1\) before returning to \(-1\) is exactly \(1/2\). Even first arrival at \(+1\) merely records entry to the other well; the diffusion can subsequently return.

**Review.** The mean, three asymptotics, and commitment probability pass. The prompt and the response both use “natural” colloquially for no wall; in Feller terminology the left endpoint is rather entrance. Its scale length is infinite, so it is inaccessible from the interior. The entrance test is finite: for \(y<-2\), convexity gives \(V(y-t)\ge V(y)+|V'(y)|t\) for \(t\ge0\), hence \(e^{V(y)/\varepsilon}\int_{-\infty}^y e^{-V(z)/\varepsilon}dz/\varepsilon\le |V'(y)|^{-1}=O(|y|^{-3})\). The resulting bounded nonnegative backward solution has the stated mean (apply stopped Itô, then take the time cutoff to infinity), with no finite reflecting wall. This is a wording correction to a supplied benchmark assumption, not a solver error in the result. For future inputs say “on the full real line, no finite left wall,” not “natural.” No Lean checking, assumption-ledger change, or feature is credited.


### D22 — A closed electrolyte cell and a fixed reference reservoir are not interchangeable

**Protocol.** Fresh blind solver, no tools, project context, reference or target answer. Baseline main: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`. Physical reference checked separately: Bazant, Thornton and Ajdari, [Diffuse-Charge Dynamics in Electrochemical Systems](https://arxiv.org/abs/cond-mat/0401118).

**Exact physics prompt**

> A plane slab 0<x<L contains a symmetric monovalent ideal electrolyte at equilibrium with permittivity ε, reference concentration n0 of each species, and temperature T. Conducting walls are driven to φ(0)=0, φ(L)=V, |eV| ≪ kBT. Compare A: perfectly blocking isolated cell, with fixed total number n0 L per unit area for each species; B: the corresponding grand-canonical mean-field model with chemical potentials fixed by a large electrolyte reservoir at potential 0, so n±(x)=n0 exp(∓eφ(x)/(kBT)). Derive the first-order potential and the charge per unit area on each inner electrode surface in both cases. In the thin-screening-layer limit, explain whether a shift of both wall potentials by a constant leaves the predictions unchanged and whether the two electrode charges must be opposite. Define the Debye length and state what approximation you use. No code.

**First answer, unedited**

Let \(\lambda_D=\sqrt{\epsilon k_BT/(2e^2n_0)}\), with \(e>0\), and set \(\kappa=1/\lambda_D\). Use the linearized Poisson–Boltzmann approximation, retaining terms first order in \(eV/k_BT\). The inner surface charges are \(\sigma_0=-\epsilon\phi'(0)\) and \(\sigma_L=+\epsilon\phi'(L)\), since the inward normals from the two conductors point in opposite directions.

**A. Blocking cell with fixed ion numbers.** Normalizing each Boltzmann profile to its fixed total gives
\[
n_\pm(x)=n_0\left[1\mp\frac{e}{k_BT}(\phi(x)-\bar\phi)\right],
\qquad \bar\phi=L^{-1}\int_0^L\phi(x)\,dx .
\]
Thus \(\phi''=\kappa^2(\phi-\bar\phi)\). The solution with the prescribed wall values is
\[
\phi_A(x)=\frac V2+\frac V2\,
 \frac{\sinh[\kappa(x-L/2)]}{\sinh(\kappa L/2)}.
\]
The odd part integrates to zero, so the mean is indeed \(V/2\). The surface charges are
\[
\sigma_{0,A}=-\frac{\epsilon\kappa V}{2}\coth(\kappa L/2),
\qquad \sigma_{L,A}=-\sigma_{0,A}.
\]
The charges must be opposite even beyond linear response: the fixed equal ion totals make the slab exactly neutral. A common wall shift adds the same constant to \(\phi\) but leaves densities, fields, and charges unchanged. This invariance is exact in the normalized model.

**B. Fixed reservoir chemical potentials.** Now \(\rho=e(n_+-n_-)\simeq-\epsilon\kappa^2\phi\), so
\[
\phi_B(x)=V\frac{\sinh(\kappa x)}{\sinh(\kappa L)},\qquad
\sigma_{0,B}=-\epsilon\kappa V\,\mathrm{csch}(\kappa L),\qquad
\sigma_{L,B}=\epsilon\kappa V\,\coth(\kappa L).
\]
Their sum is \(\epsilon\kappa V\tanh(\kappa L/2)\), balanced by the opposite net ionic charge by Gauss’s law. A common wall shift \(C\) **relative to the fixed reservoir** is not a gauge change: within linear response it changes each surface charge by \(\epsilon\kappa C\tanh(\kappa L/2)\). Shifting the reservoir reference too would instead be a gauge change.

For \(L\gg\lambda_D\), A has bulk potential \(V/2\) and charges \((-\epsilon V/(2\lambda_D),+\epsilon V/(2\lambda_D))\) to leading order. B has bulk potential near zero and charges \((0,+\epsilon V/\lambda_D)\) to leading order, with the left charge exponentially small. In B each wall charges primarily according to its voltage relative to the reservoir, rather than half the voltage difference between walls.

**Review.** Pass: signs, fixed-ion constraints, common-mode response and all first-order constants agree. An independent check uses general wall voltages \(U_0,U_L\): the reservoir electrode capacitance matrix is \(\epsilon\kappa\begin{pmatrix}\coth\kappa L&-\mathrm{csch}\,\kappa L\\-\mathrm{csch}\,\kappa L&\coth\kappa L\end{pmatrix}\). The isolated matrix removes its symmetric eigenmode and keeps the antisymmetric eigenvalue \(\epsilon\kappa\coth(\kappa L/2)\). Only small wall potentials relative to the fixed reservoir justify its linear-response shift formula; simultaneous shift of the reservoir is a different operation. This benchmark is equilibrium grand-canonical vs canonical electrostatics, not a transport or finite kinetic prediction. No additional Lean validation or new feature.

### D23 — Nonmodal transient growth in a two-amplitude shear-flow reduction

Source for the physical question: [Trefethen et al., *Hydrodynamic Stability Without Eigenvalues*](https://people.maths.ox.ac.uk/trefethen/publication/PDF/1993_57.pdf). The task uses the equal-decay triangular reduction for lift-up, not the full Couette or Poiseuille PDE or its boundary conditions. Baseline was the [previous D22 documentation checkpoint](https://github.com/T1mberland/yuruphys/commit/34fd164d7572968a76fe2522fd15d38ceceb1ac965a059888394418b5e482a00). The first answer was produced without seeing this source or a worked solution and without using tools.

**Problem as shown to the standalone solver**

In a two-amplitude linear reduction of an incompressible shear flow, the real amplitudes obey u'=-a u+S v, v'=-a v with a>0, S real. Physical perturbation energy in these normalized modes is E=(u²+v²)/2. Derive the exact largest ratio E(t)/E(0) at each t≥0 over all nonzero initial disturbances; then find the criterion for this ratio to exceed one at some t, and the globally optimal time when it does. Compare with restricting to u(0)=0. Finally explain what this result can and cannot establish about nonlinear transition.

**First answer, unedited**

Let \(b=|S|\). The propagator is
\[
e^{-at}M,\qquad M=\begin{pmatrix}1&St\\0&1\end{pmatrix}.
\]
Because the physical energy is half the squared Euclidean norm, the maximum gain is \(e^{-2at}\lambda_{\max}(M^\top M)\). The trace and determinant of \(M^\top M\) are \(2+b^2t^2\) and \(1\), so
\[
G(t)=e^{-2at}\left(\sqrt{1+\frac{b^2t^2}{4}}+\frac{bt}{2}\right)^2.
\]
For \(bt>0\) the optimum is a right singular vector, with \(v_0/u_0=\operatorname{sgn}(S)\big(\sqrt{1+b^2t^2/4}+bt/2\big)\).

Since
\[
(\log G)'=-2a+\frac{b}{\sqrt{1+b^2t^2/4}},
\]
gain exceeds one somewhere iff \(b>2a\); then its unique global maximum is at \(t_*=\sqrt{a^{-2}-4/b^2}\). Otherwise the maximum is \(1\) at \(t=0\). Equivalently, \(\dot E=-a(u^2+v^2)+Suv\), so some initial direction has positive energy slope iff \(b>2a\).

Restricting to \(u_0=0\) gives \(G_0(t)=e^{-2at}(1+b^2t^2)\), which always decreases initially. Writing \(x=at\), growth above one requires
\[
\frac ba>\min_{x>0}\frac{\sqrt{e^{2x}-1}}{x}
=\frac1{\sqrt{x_0(1-x_0)}}\approx2.485,
\qquad x_0=1-e^{-2x_0},\quad x_0\approx0.797,
\]
where \(x_0\) is the unique positive solution. Above that threshold the global maximum occurs at \(t=(1+\sqrt{1-4a^2/b^2})/(2a)\); at the threshold this later maximum ties \(t=0\). A later local maximum can exist below the amplification threshold without exceeding the initial energy.

Both eigenvalues are \(-a\), so every disturbance eventually decays in this linear reduction. The calculation shows that shear coupling can temporarily amplify energy despite eigenvalue stability, making finite-amplitude nonlinear effects a possibility. It does not predict a transition threshold, prove that transition occurs, or rule it out when these two modes fail to amplify. Those conclusions require the nonlinear dynamics and, for the actual flow, control of the modes omitted by the reduction.

**Review.** Pass. An independent check for the restricted optimum sets \(y=bt\), uses \(a/b=y/(1+y^2)\) at a positive stationary point, and \(\log(1+y^2)=2y^2/(1+y^2)\) for that point to tie the initial energy. The larger solution is \(y\approx1.9802913\), giving \(b/a\approx2.4852675\). For \(a=1,b=2.3\), the unrestricted maximum is about \(1.09917\), but the restricted positive local maximum is about \(0.88709\); the restricted global maximum remains 1. A claim about eigenvalues alone or about the restricted initial condition would answer a materially different question from uniform-in-initial-data energy amplification. The energy norm, shear reduction and allowed initial conditions were part of the problem, not proved by it. No Lean certification or new feature.

### D24 — Grazing-angle absorption in an optically thin slab

Physical reference for the planar angle-averaging method: [González García et al., *Radiative transfer revisited for emission lines in photon dominated regions*](https://www.aanda.org/articles/aa/pdf/2008/25/aa09440-08.pdf). This benchmark specifies a single-frequency pure-absorption example, not the paper's entire line-transfer model. Baseline: the [D17–D23 documentation index](https://github.com/T1mberland/yuruphys/commit/3315db18b4c279c4616f1f7634e0c66e80e1adbacb353c7d30d74ea179ed3c4c).

**Problem as shown to the standalone solver**

An infinite plane-parallel slab is purely absorbing at one fixed frequency. A photon is created on its midplane; the normal optical depth to either face is τ>0. Compare launch law A, uniform over solid angle, with law B, density proportional to the cosine of the angle to the outward normal in each hemisphere. Compute the small-τ absorbed fraction to leading order with its coefficient and controlled error for each law. Then put a collimator on law A that rejects |cos θ|<ε, and compute the leading absorption conditional on acceptance when τ and ε both tend to zero, across the regimes ε≫τ and ε≪τ. Can the first-order Taylor expansion in path optical depth be integrated term by term? State what depends on assuming lateral extent is infinite and no scattering.

**First answer, unedited**

Write \(\mu=|\cos\theta|\). The path optical depth is \(\tau/\mu\), so absorption at fixed \(\mu\) is \(1-e^{-\tau/\mu}\). The normalized densities of \(\mu\in[0,1]\) are \(1\) for A and \(2\mu\) for B.

For A, integration by parts gives
\[
A(\tau)=\int_0^1(1-e^{-\tau/\mu})\,d\mu
=1-e^{-\tau}+\tau E_1(\tau)
=\tau\log(1/\tau)+(1-\gamma)\tau+O(\tau^2),
\]
where \(E_1(x)=\int_x^\infty e^{-t}\,dt/t\). For B, differentiating under the integral gives \(B'(\tau)=2[1-A(\tau)]\). Thus
\[
B(\tau)=2\tau-\tau^2\log(1/\tau)+(\gamma-\tfrac32)\tau^2+O(\tau^3).
\]

For collimated A, the conditional absorbed fraction is exactly
\[
A_\epsilon(\tau)=\frac{A(\tau)-\epsilon A(\tau/\epsilon)}{1-\epsilon}.
\]
If \(\epsilon\gg\tau\), the inequality \(0\le x-(1-e^{-x})\le x^2/2\) gives
\[
A_\epsilon(\tau)=\frac{\tau\log(1/\epsilon)}{1-\epsilon}
+O(\tau^2/\epsilon).
\]
If \(\epsilon\ll\tau\), the rejected rays are almost all absorbed, so
\[
A_\epsilon(\tau)
=\frac{\tau\log(1/\tau)+(1-\gamma)\tau-\epsilon
+O(\tau^2+\epsilon e^{-\tau/\epsilon})}{1-\epsilon}.
\]
In particular, its leading term is \(\tau\log(1/\tau)\) in that regime. The exact expression also covers \(\epsilon\asymp\tau\).

The first-order term \(\tau/\mu\) is not integrable for uncollimated A. It is integrable for B: after division by \(\tau\), the weighted integrand is bounded by \(2\), so dominated convergence gives the coefficient \(2\). The second-order term for B is not integrable. For collimated A the first-order expansion is valid at fixed \(\epsilon>0\) and uniformly in angle when \(\tau/\epsilon\to0\); it is not generally valid in the joint limit with \(\epsilon\ll\tau\).

Infinite lateral extent lets arbitrarily grazing rays stay in the slab until they meet a face. Side escape in a finite slab can cut off those long paths and alter the logarithm. No scattering is what makes the launch angle determine the whole path and permits direct averaging of Beer–Lambert absorption; with scattering one must account for the redirected paths and their escape probabilities.

**Review.** Pass. For a direct check independent of the special-function expansion, split the A integral at \(\mu=\tau\). The lower interval contributes at most \(\tau\); on the upper interval the Taylor remainder is bounded by \(\frac12\tau^2\int_\tau^1\mu^{-2}d\mu\le\tau/2\). For the numerical check set \(x=-\log\mu\), use \(-\operatorname{expm1}(-\tau e^x)e^{-x}\) (multiply by \(2e^{-x}\) for B), and integrate by Simpson's rule with 20,000 equal panels up to \(-\log\epsilon\), or \(-\log\tau+35\) when uncollimated. At \(\tau=10^{-8}\), \(A/\tau-\log(1/\tau)=0.4227843401\), \(B/\tau=1.9999998066\), and \(A_{\sqrt{\tau}}/(\tau\log(1/\sqrt{\tau}))=1.0000945814\). The distinction is angular weighting and joint-limit scope, not an extra spectral or arithmetic axiom. No Lean certification or new feature.

### D25 — Small mass and circulation on a non-isothermal ring

Physical reference: [Hottovy, Volpe & Wehr, noise-induced drift](https://arxiv.org/abs/1112.2607) and [Hottovy et al., small-mass convergence](https://arxiv.org/abs/1404.2330). The ring example checks the formal position current in a specified model; it does not provide a convergence theorem. Baseline was the [D24 checkpoint](https://github.com/T1mberland/yuruphys/commit/0111fd7da5318207bd3183a783b64ebda67dfc8ec11ad8f4afb9de146a085488).

**Problem as shown to the standalone solver**

A Brownian particle on a circle of circumference L has dx=v dt and m dv= -γ(x)v dt - U'(x)dt + sqrt(2 k_B γ(x) T(x)) dW with smooth periodic U, γ>0 and T>0. Formally eliminate fast velocity as m→0, starting from the continuity equation and the momentum flux or from a justified equivalent method. Derive the overdamped probability current and corresponding Itô drift. Determine the exact condition for zero stationary position current and the direction of any nonzero stationary current. In particular for L=2π, U(x)=A sin x, and T(x)=T0(1+e cos x) with A>0 and 0<e<1, which direction is it? Does changing the positive periodic friction profile change the direction? Explain what setting m=0 naively or using a constant-temperature Gibbs density would miss, and what this formal model does not prove.

**First answer, unedited**

Take increasing \(x\) as the positive direction. The formal overdamped current and Itô drift are
\[
J=-\frac{U'\rho+k_B(T\rho)'}{\gamma},
\qquad
b=-\frac{U'}{\gamma}+k_BT(1/\gamma)' ,
\]
with diffusion coefficient \(D=k_BT/\gamma\), i.e. noise amplitude \(\sqrt{2D}\).

To derive this, let \(f(x,v,t)\) be the phase-space density, \(\rho=\int f\,dv\), and \(J_m=\int vf\,dv\). Its first two moment equations are
\[
\partial_t\rho=-\partial_xJ_m,\qquad
m\partial_tJ_m+\partial_x\!\left(m\int v^2 f\,dv\right)
=-\gamma J_m-U'\rho.
\]
The fast velocity dynamics at frozen \(x\) is, to leading order, an Ornstein–Uhlenbeck process with variance \(k_BT(x)/m\). Thus the momentum flux tends formally to \(k_BT(x)\rho\); dropping \(m\partial_tJ_m\) gives the current above. Matching it to the Itô current \(b\rho-(D\rho)'\) gives \(b\). In particular, \(T'\) enters the current even though it cancels from the Itô drift.

At stationarity \(J\) is constant. Set \(q=T\rho\) and \(\Psi(x)=\int_0^x U'(s)/(k_BT(s))\,ds\). Then
\[
(e^\Psi q)'=-J\,e^\Psi\gamma/k_B,
\quad
\big(e^{\Psi(L)}-1\big)q(0)
=-\frac{J}{k_B}\int_0^L e^\Psi\gamma\,dx.
\]
Since the stationary density is positive, **zero current occurs exactly when \(\oint U'/T\,dx=0\)**. Otherwise the direction is opposite the sign of this integral. Positive periodic friction can affect the magnitude and stationary density but cannot reverse the current.

For the given example,
\[
\oint\frac{U'}{T}\,dx
=\frac{2\pi A}{T_0e}\left(1-\frac{1}{\sqrt{1-e^2}}\right)<0,
\]
so the particle circulates in the **increasing-\(x\)** direction, for every positive periodic friction profile.

Naively setting \(m=0\) and interpreting the resulting noise as Itô misses the drift \(k_BT(1/\gamma)'\) when friction varies. A constant-temperature Gibbs ansatz misses both temperature-dependent spatial accumulation (even \(U=0\) gives \(\rho\propto1/T\)) and the possibility of circulation. This moment closure is not itself a rigorous small-mass convergence or stationary-limit theorem, and it does not establish full phase-space equilibrium or heat and entropy production, even when the limiting position current vanishes.

**Review.** Pass. Independently, \(\int_0^L b/D=-\int_0^L U'/(k_BT)-\int_0^L(\log\gamma)'=-\int_0^L U'/(k_BT)\); the latter sign sets the stationary current of a periodic diffusion with positive \(D\). In the cosine example the integrand paired at \(x\) and \(x+\pi\) gives \(-2Ae\cos^2 x/[T_0(1-e^2\cos^2 x)]\), establishing the negative affinity without evaluating the integral. The positive stationary density follows from the elliptic periodic position model; no assertion about taking the steady-state and small-mass limits in either order. A terminal position density is not a heat measurement. No Lean certification or feature change.


### D26 — Taylor dispersion before the long-time regime

**Blind input.** A Brownian tracer moves between reflecting parallel plates at y=0 and y=a, with transverse diffusivity D>0. Its longitudinal position obeys dX_t=u(Y_t)dt+sqrt(2D)dB_t with B independent of transverse motion, u(y)=6U(y/a)(1-y/a), X_0=0, Y_0 uniform on [0,a]. Find the exact coefficient of long-time longitudinal variance growth (state convention), and the first nonzero correction to free longitudinal variance at very short times. An experimenter fits the apparent diffusivity Var(X_t)/(2t) at varying exposure durations t (positions sampled exactly at t, not time averaged), and interprets any t-dependence as evidence for time-dependent microscopic D. Does this interpretation follow in this model? Justify all limiting operations or qualify them.

**First unaided pass (2026-12-17).** No sources, simulations, or Lean given to the solver. It obtained \(D_{\rm eff}=D+U^2a^2/(210D)\) for \(\operatorname{Var}X_t\sim 2D_{\rm eff}t\), and \(\operatorname{Var}X_t=2Dt+(U^2/5)t^2+o(t^2)\), with no correction for \(U=0\). Stationarity and independent axial Brownian noise give \(2Dt+2\int_0^t(t-s)C(s)\,ds\), with \(C(s)=\langle v,P_s v\rangle\), \(v=u-U\), and \(P_s\) the reflecting Neumann semigroup. Boundedness justifies covariance integration; strong continuity gives \(C(0)=U^2/5\) as the leading short-time coefficient. The mean-zero spectral gap bounds \(|C(s)|\le C(0)e^{-D\pi^2s/a^2}\), allowing dominated convergence. The solution of \(-D\phi''=v\) with Neumann conditions and zero mean satisfies \(\phi'(y)=(Ua/D)z(1-z)(1-2z)\) for \(z=y/a\); integration by parts gives \(\int_0^\infty C(s)ds=D\langle\phi',\phi'\rangle=U^2a^2/(210D)\). The apparent diffusivity is \(D+\int_0^t(1-s/t)C(s)ds\), strictly increasing for \(U\ne0\) because \(C(s)=\|P_{s/2}v\|^2>0\) at every finite \(s\); its variation does not imply a changing microscopic \(D\).

**Independent review.** Pass. The orthonormal cosine expansion in \(z=y/a\) yields \(C(s)=(18U^2/\pi^4)\sum_{m\ge1}m^{-4}\exp(-4m^2\pi^2Ds/a^2)\). It gives the same short coefficient and long integral by \(\zeta(4)\) and \(\zeta(6)\), respectively; the known long-time coefficient also agrees with the passive parallel-plate calculation in [this primary channel-dispersion study](https://doi.org/10.1039/D4SM01175A), Eq. (14). This test distinguishes finite-lag sampling from time-averaged camera exposure in D18; it is not evidence for time-dependent diffusivity and not a test of nonstationary injection or shutter blur. No Lean attempt, CI proof, or feature change. The prompt and verbatim first response were preserved separately for audit.


### D27 — A randomly gated absorbing boundary

**Blind input.** A Brownian particle with diffusivity D>0 is confined to [0,L]. At L it always reflects. At 0 a statistically independent two-state continuous-time gate, closed→open at rate α>0 and open→closed at rate β>0, toggles it between reflecting (closed) and perfectly absorbing (open). Start the gate in its stationary law and start the particle at x. Derive the exact mean time to absorption T(x). Holding stationary open fraction fixed, quantify the leading effect as switching becomes arbitrarily fast and assess if one constant partially absorbing boundary for the position alone reproduces your result, and under what meaning.

**First unaided pass (2026-12-17).** No sources, simulations, or Lean given to the solver.

Let \(r=\alpha+\beta\), \(p=\alpha/r\) be the stationary open probability, \(q=1-p\), and \(k=\sqrt{r/D}\). Write \(C,O\) for the conditional mean absorption times with the gate initially closed or open. Their backward equations are
\[
D C''+\alpha(O-C)=-1,\qquad
D O''+\beta(C-O)=-1,
\]
with \(C'(L)=O'(L)=C'(0)=0,\ O(0)=0\).

The stationary average \(T=qC+pO\) solves \(DT''=-1\), hence \(T'(x)=(L-x)/D\). Meanwhile \(U=C-O\) solves \(U''=k^2U\) and \(U'(L)=0\). Since \(C=T+pU\), the condition \(C'(0)=0\) gives \(U'(0)=-L/(Dp)\). Thus
\[
U(x)=\frac{L\cosh(k(L-x))}{Dp\,k\sinh(kL)}.
\]
Finally \(O=T-qU\), so \(T(0)=qU(0)\), giving
\[
T(x)=\frac{x(2L-x)}{2D}
+\frac{q}{p}\frac{L}{\sqrt{Dr}}\coth\!\left(L\sqrt{\frac rD}\right).
\]
At fixed \(p\in(0,1)\) and fixed \(D,L>0\), the gate adds a delay independent of \(x\), asymptotic to \((q/p)L/\sqrt{Dr}\). The relative correction to this delay is exponentially small in \(L\sqrt{r/D}\). The limiting mean is that for a perfectly absorbing endpoint.

A position-only Robin boundary \(DT'(0)=\kappa T(0)\), with \(\kappa=(p/q)\sqrt{Dr}\tanh(kL)\), reproduces the **stationary-gate mean exactly for every \(x\)** in this interval. But it does not reproduce the absorption-time law. Indeed, for the Laplace transform \(F(x,s)=\mathbb E_x[e^{-s\tau}]\) with stationary initial gate, the same sum-and-difference elimination gives
\[
D F_x(0,s)=\kappa(s)\,[F(0,s)-1],\qquad
\kappa(s)=\frac{p}{q}\sqrt{D(r+s)}\tanh\!\left(L\sqrt{\frac{r+s}{D}}\right).
\]
Here the conditional transforms obey \(F_C'(0,s)=0\), \(F_O(0,s)=1\); their difference solves \(DU''=(r+s)U\) with Neumann condition at \(L\). The \(s\)-dependence rules out a single rate for the full law at finite switching speed. For fixed \(s\) as \(r\to\infty\), \(\kappa(s)/\kappa(0)=1+O(s/r)\), so the same constant is also a low-frequency approximation, not a statement about time scales of order \(1/r\).

**Independent review.** Pass. The switched-reflecting/reactive setup has precedent in [Bressloff 2022](https://doi.org/10.1103/PhysRevE.106.034108); its half-line, finite reactivity example is not the exact bounded-interval calculation here. A time block of fixed positive duration has a uniform positive probability that the gate is open throughout its second half and the particle hits zero in that half; the first probability has a positive minimum over both initial gate states, and the second over the compact interval for the reflected particle. Thus the absorption time has a geometric tail over blocks, justifying the stopped backward-equation verification. At \(s>0\), \(F(0,s)<1\) because the gate starts closed with probability \(q>0\) and then absorption takes positive time. Since \(\kappa(s)\) strictly increases, the constant-rate boundary fails to represent the full law, even though matching the mean is exact. As a negative control the same constant generally cannot match both conditional means: their difference is the strictly positive \(U(x)\). No Lean trial or feature change; agreement is not a claim about general Markov coarse graining.


### D28 — A local lattice residual does not control long-time phase

**Blind input.** For the infinite linear monatomic chain with site spacing a and c fixed, ü_j = c²(u_(j+1)−2u_j+u_(j−1))/a². A colleague claims the O(a²) continuum residual makes the wave equation good through times τ/a² and that including one more Taylor term gives a better continuum PDE. Decide what is true, use one fixed nonzero mode to test the claim, and find a real-frequency correction that keeps the first dispersive term. State any separate wavenumber or time restrictions.

**First unaided pass (2026-12-17).** The isolated solver was given no sources, code, or expected failure. It obtained the exact frequency \(\omega_a=2c|\sin(ka/2)|/a=c|k|-ca^2|k|^3/24+O(ca^4|k|^5)\). The lattice-to-wave complex phase ratio at \(t=\tau/a^2\) approaches \(\exp(ic|k|^3\tau/24)\), generically not 1. Matching initial velocities costs only an \(O(a^2k^2)\) counterpropagating component in the wave solution and does not undo this discrepancy. The direct fourth derivative gives squared frequency \(c^2k^2(1-a^2k^2/12)\), which is negative for \(|ak|>\sqrt{12}\) on the unrestricted continuum, outside the lattice's first Brillouin zone. The mixed correction \((1-(a^2/12)\partial_x^2)u_{tt}=c^2u_{xx}\) has real frequencies \(c|k|/\sqrt{1+a^2k^2/12}\) and matches the first dispersive term. Its phase error is \(O(ca^4|k|^5t)\) when \(|ak|\ll 1\), so \(O(a^2)\) through \(t=\tau/a^2\) for fixed \(k,\tau\).

**Independent review and negative control.** Pass for fixed-mode dynamics. With matching real cosine displacement and zero initial velocity, take the times nearest to \(24\pi/(c|k|^3a^2)\) that are integer multiples of \(2\pi/(c|k|)\). At site zero, the wave mode equals 1 and the lattice mode tends to −1. The \(O(1)\) time rounding does not change the limiting phase discrepancy. The mixed correction is classical ([Rosenau, 1988](https://doi.org/10.1143/PTP.79.1028)); [Schweizer and Theil, 2018](https://doi.org/10.1137/17M1162184) treat long-time dispersive effective equations, beyond this one-mode check. The mixed-correction frequency has an \(a^4\) coefficient larger than the exact one by \(c|k|^5/480\), so not all longer time scales are controlled either.

**Reviewer-owned scope.** A residual statement bounds an operator evaluated on a sampled smooth test field; the desired trajectory statement bounds the difference of two solutions with matched initial data over a time interval growing as \(a^{-2}\). The counterexample rules out the latter for the uncorrected wave equation while leaving the former intact. Do not count the existing local-residual proof as certifying it. This entry is a hand-check with an independent blind derivation, not a new Lean trial, and does not justify adding an annotation or tactic.


### D29 — Magnetometry of a London sphere versus transport

**Blind input.** An isotropic superconducting sphere of radius \(R\) with London penetration length \(\lambda>0\) in a static, weak uniform applied vacuum field \(H_0\) along \(z\). Assume vortex-free linear London response, permeability \(\mu_0\), no ideal surface sheet at finite \(\lambda\), and regular fields at the origin. Compute its magnetic dipole susceptibility \(m/(VH_0)\) by matching the fields; give small and large \(\lambda/R\) leading terms. Does a measured value below \(-1\) in this convention imply a nonphysical shielding fraction or prove zero resistivity? Justify and scope conclusions.

**First unaided pass (2026-12-17).** No sources, tools or Lean given to the solver. It used \(A_\phi=f(r)\sin\theta\), \(B_r=2f(r)\cos\theta/r\) and \(B_\theta=-(rf)'(r)\sin\theta/r\). The regular inside solution is \(C i_1(r/\lambda)\), \(i_1(x)=(x\cosh x-\sinh x)/x^2\). The outside solution is \(ar+b/r^2\), \(a=\mu_0H_0/2\), \(b=\mu_0m/(4\pi)\). With \(x=R/\lambda\), \(q=b/(aR^3)\) and \(s=x i_1'(x)/i_1(x)\), matching \(f,f'\) gives \(1-2q=s(1+q)\). Using \(i_1'=i_0-2i_1/x\), \(i_0(x)=\sinh x/x\), gives
\[
\frac{m}{VH_0}=-\frac32\left(1-\frac{3}{x}\coth x+\frac{3}{x^2}\right).
\]
For \(\lambda/R\ll1\) this is \(-3/2+(9/2)(\lambda/R)-(9/2)(\lambda/R)^2+O((\lambda/R)e^{-2R/\lambda})\). For \(\lambda/R\gg1\) it is \(-x^2/10+x^4/105+O(x^6)\). Values below \(-1\) can be physical because the denominator uses the applied field, and the perfect-screening sphere tends to \(-3/2\). A normalized magnetic moment ratio is not a superconducting volume fraction and does not measure DC resistance. Static shielding, irreversible flux trapping, transient eddy currents, and equilibrium Meissner response must not be conflated.

**Independent review.** Pass. This is the known sphere result, see the [Maxwell–London solution](https://doi.org/10.1088/1402-4896/ab0c44), \(l=1\) multiplier, and the [finite-geometry susceptibility comparison](https://doi.org/10.1103/rvkn-1sm8). Expanding \(\coth x\) gives \(1/x+x/3-x^3/45+2x^5/945+\cdots\), confirming the weak-screening coefficient and sign. As a scale and sign negative control, the bracket is \(1-6\sum_{m\ge1}(x^2+\pi^2m^2)^{-1}\), strictly between zero and one for finite \(x>0\); a value below \(-3/2\) cannot come from this homogeneous, vortex-free spherical model. The two independent observables in the prompt must stay separate: the derivation solves magnetostatics under a London constitutive law; it does not establish that a sample follows that law or has zero measured resistance. No Lean attempt, data, or feature change.

### D30 — Weakly damped capacitor charging: heat, terminal state, and order of limits

**Source and blind input.** A low-resistance series RLC charger and zero-current
disconnection are treated in [McDonald's Princeton calculation](https://kirkmcd.princeton.edu/examples/seriesrlc.pdf).
A fresh solver, with no source or solution and no tools, was given ideal \(V>0\),
\(R\ge0\), \(L,C>0\), \(q(0)=I(0)=0\), a constant connected source, and no radiation.
It had to derive the finite-time accounting; determine the heat on
\(t=\tau L/R\) without assuming convergence of the fast phase; compare the long-time
and zero-resistance limits; then compute the actual voltage and heat at the
first positive current zero before assessing the equal-voltage comparison.

**First blind answer (substantive formulas unchanged).** Multiplying
\(L\dot I+RI+q/C=V\) by \(I=\dot q\) gives
\[
 Vq(t)=Q_R(t)+LI(t)^2/2+q(t)^2/(2C),\qquad
 Q_R(t)=\int_0^t RI(s)^2\,ds.
\]
The work is net; the ideal source can receive energy when \(I<0\). Equivalently,
\[
 Q_R(t)=CV^2/2-\big[LI(t)^2/2+(q(t)-CV)^2/(2C)\big].
\]
Set \(\alpha=R/(2L)\), \(\omega=\sqrt{1/(LC)-\alpha^2}\) in underdamping.
The solver obtained \(q-CV=-CV e^{-\alpha t}(\cos\omega t+b\sin\omega t)\),
\(I=(V/(L\omega))e^{-\alpha t}\sin\omega t\), where \(b=\alpha/\omega\).
Thus the shifted field energy normalized by \(CV^2/2\) is
\(e^{-2\alpha t}(1+2b\sin(\omega t)\cos(\omega t)+2b^2\sin^2(\omega t))\).
The correction to 1 in parentheses is bounded by \(|b|+2b^2\) uniformly in
the phase. On \(t=\tau L/R\), the heat ratio tends to \(1-e^{-\tau}\).
For every \(R>0\) the long-time heat is \(CV^2/2\); at fixed time as \(R\downarrow0\)
it vanishes. At \(R=0\) exactly the fields keep oscillating without heat.

At \(t_*=\pi/\omega\), the current is zero. Writing
\(\rho=e^{-\pi\alpha/\omega}\), the post-opening voltage is \(V(1+\rho)\) and
the heat is \((CV^2/2)(1-\rho^2)\). With \(r=R\sqrt{C/L}\), these become
\(V(2-\pi r/2+O(r^2))\) and \((CV^2/2)(\pi r+O(r^2))\).
The solver rejected the comparison at equal output: in the small-\(R\) limit
the zero-current protocol gives \(2V\) and four times the target stored energy.
Opening at the first crossing of \(V\) instead leaves nonzero current, so
it does not justify the same ideal switching assumptions.

**Review and assumption ledger.** The independent algebra check agrees with the
blind formulas, including the phase-uniform error. Energy is checked against
the ODE, not against measured voltages. The models exclude radiation,
switching losses and capacitor leakage; the long-time statement separately
requires \(R>0\). The dissipation identity does not establish equality of
source work between protocols. Negative controls for a reviewer-owned goal:
at \(R=0\) the claimed settled voltage fails; at the first zero of current the
claimed equal terminal voltage fails for every underdamped \(R>0\).
The cited source motivates the circuit; the slow-time limit and comparison
were part of this checked hand exercise, with no novelty claim.

**Decision.** No blind failure was reproduced, so no new Lean feature or
ledger entry format. This is a documented independent derivation and hand
check, not a simulation or a Lean verification.

### D31 — A critical-angle optical beam: finite centroid versus a singular phase derivative

**Blind input (2026-12-18 JST).** Solve independently without references, tools, or the expected answer. Lossless planar dielectric interface at \(z=0\), common permeability; TE scalar waves with \(K_1>K_2>0\). Tangential wavenumber \(q\) lies in a fixed compact interval strictly inside \((0,K_1)\) with \(K_2\) in its interior. Let \(a(q)=\sqrt{K_1^2-q^2}\) and \(r=(a-b)/(a+b)\), where \(b=\sqrt{K_2^2-q^2}\) for \(q\le K_2\), and \(b=i\sqrt{q^2-K_2^2}\) otherwise. A beam has real amplitude \(A_\sigma(q)=\chi(q)e^{-(q-q_0)^2/(4\sigma^2)}\), with real smooth compact cutoff \(\chi=1\) near \(K_2\). Its reflected profile at the interface is \(u(x)=\int A_\sigma r\,e^{iqx}\,dq\). Find the exact intensity centroid, justify its existence, derive its leading coefficient at \(q_0=K_2+s\sigma\) with fixed real \(s\), compare with fixed \(q_0>K_2\) inside the region \(\chi=1\), and explain what is not proved about the peak. Repository baseline: `d5b0a67fcc68702ca65eacb503ef25472ae356cd191983791bdc781c48d7e10c`; no Lean instructions or source were given to the solver.

**First unaided pass (formulas and argument unchanged).** With \(F=A_\sigma r\), the first moment is
\[
\bar x=-\frac{\int\operatorname{Im}(\overline F F')\,dq}{\int|F|^2\,dq}.
\]
Do not assume \(F'\in L^2\). The coefficient is continuous with one-sided square-root expansions at \(K_2\). Integrating by parts once, the resulting one-sided inverse square-root transforms are \(O(|x|^{-1/2})\): split at distance \(1/|x|\), bound the near part directly, and integrate by parts on the remaining interval. Regular terms of \(F'\) are of bounded variation. Thus \(u=O(|x|^{-3/2})\) and the absolute first moment exists. Differentiate \(\int e^{-ihx}|u|^2dx=2\pi\int F(q+h)\overline{F(q)}dq\) at zero, using the absolute first moment on the left and \(W^{1,1}\) translation differentiation against bounded \(F\) on the right. Below \(K_2\), \(r\) is real and contributes nothing to the numerator (but does contribute to the denominator); above it, with \(\gamma=\sqrt{q^2-K_2^2}\), \(|r|=1\) and \(-(\arg r)'=2q/(a\gamma)\). The incident real amplitude has no phase term. Hence
\[
\bar x=
\frac{\int_{q>K_2}A_\sigma(q)^2\,2q/(a(q)\gamma(q))\,dq}
     {\int A_\sigma(q)^2 |r(q)|^2\,dq}.
\]
Substituting \(q=K_2+\sigma y\), the denominator is \(\sigma(\sqrt{2\pi}+o(1))\); the numerator divided by \(\sqrt{\sigma}\) has an integrable dominating weight proportional to \(y^{-1/2}e^{-(y-s)^2/2}\) for \(y>0\). The leading term is
\[
\frac{\sqrt{2K_2}}{\sqrt{K_1^2-K_2^2}}\,
\sigma^{-1/2}\,
\frac{1}{\sqrt{2\pi}}\int_0^\infty y^{-1/2}e^{-(y-s)^2/2}\,dy .
\]
It is positive even for fixed negative \(s\). For fixed \(q_0>K_2\), localization away from the integrable endpoint instead gives \(2q_0/[a(q_0)\gamma(q_0)]\). No rigid translation or peak result.

**Independent review and negative control.** Pass. The endpoint derivative is integrable and the exact Fourier sign and constants check. In fact \(\int x^2|u|^2dx=\infty\) for every \(\sigma>0\) in this model: \(\chi(K_2)=1\) and the Gaussian is nonzero there, so the \(F'\) cusp has a nonzero coefficient, preventing an \(L^2\) derivative. Plancherel then excludes a finite second moment. A finite centroid does not certify finite variance, and neither implies a peak shift. This is scalar intensity at the interface, not the far-field peak, a flux-weighted detector measurement, or a claim about a lossy interface. Primary papers: [Lai, Cheng & Tang (1986)](https://opg.optica.org/josaa/abstract.cfm?uri=josaa-3-4-550) and [Araújo, De Leo & Maia (2016)](https://doi.org/10.1103/PhysRevA.93.023801). Their optical results motivate the test; the stated Fourier normalization, cutoff and second-moment control are checked here in the specific model, with no novelty claim.

**Decision.** No blind derivation failure to reproduce. No new annotation, tool feature or Lean proof claimed.


### D32. Shared thermal-current noise in a two-body bolometer model

**Blind input.** Two lumped thermal bodies with heat capacities \(C_1,C_2>0\) exchange heat through a conductance \(g>0\); each also couples through \(g_i>0\) to a reservoir at the same temperature \(T\). Linearize at equilibrium. Each physical thermal link carries independent white current noise, with two-sided angular-frequency power density \(2k_BT^2\) times its conductance. Find the equal-time temperature covariance, the temperature cross-spectrum and any sign change. Compare against treating the two ends of the internal link as independent noises of the same marginal strengths. No solution, expected sign or references were supplied before the hand derivation. Tested against the D31 checkpoint at commit `042969db9b4bd9cfb72898ff90d37a2f12fd68342c5a79f5a20ee427a44c90c6`.

**First unaided pass.** Write \(\kappa=k_BT^2\), \(C=\operatorname{diag}(C_1,C_2)\), \(a=g_1+g\), \(b=g_2+g\), and \(G=\begin{pmatrix}a&-g\\-g&b\end{pmatrix}\). The internal current enters the two nodes with opposite signs; the full power-noise covariance density is \(Q=2\kappa G\). The stationary temperature covariance is \(\Sigma=\kappa C^{-1}\), by the Lyapunov equation for the stable matrix \(M=C^{-1}G\) (similar to \(C^{-1/2}GC^{-1/2}>0\)). With \(A=G+i\omega C\), the spectrum is \(A^{-1}Q(A^*)^{-1}=\kappa(A^{-1}+(A^*)^{-1})\). Thus
\[
S_{12}(\omega)=\frac{2\kappa g\,(ab-g^2-\omega^2 C_1C_2)}
{(ab-g^2-\omega^2 C_1C_2)^2+\omega^2(a C_2+b C_1)^2}.
\]
It is positive near zero and negative for \(|\omega|>\sqrt{(ab-g^2)/(C_1C_2)}\). The positive and negative parts cancel in the equal-time cross-covariance. With independent end noises instead, the source covariance is \(Q'=2\kappa\operatorname{diag}(a,b)\). The difference in stationary covariances is the integral of \(e^{-Mt} C^{-1}(Q'-Q)C^{-1} e^{-M^Tt}\) over \(t\ge0\); its off-diagonal entry is strictly positive because the semigroup entries are positive for \(t>0\) and \(Q'-Q\) has positive off-diagonal entries and zero diagonal.

**Separate check and negative control.** In units \(C_i=g_i=g=\kappa=1\), sum/difference modes have decay rates \(1,3\). Equilibrium gives \(S_{12}=1/(1+\omega^2)-3/(9+\omega^2)\), which crosses at \(\sqrt3\) and integrates to zero. Giving both modes power density \(4\) instead produces mode variances \(2,2/3\) and spurious cross-covariance \(2/3\). This is an equilibrium white-noise model, not a biased detector, wide-band measurement, or measured device. The two-block construction and thermal-link noise are motivated by [Maasilta, §II.C, Eq. (18)](https://arxiv.org/abs/1205.5693) and the [two-node bolometer model explicitly stating the opposite signs](https://doi.org/10.1007/s44570-026-00007-y). The exact cross-spectrum is derived here for the stated simplified model, with no novelty claim.

**Decision.** The unaided derivation and negative control agree. No actual failure to reproduce, feature to add, or Lean verification claimed.


### D33. Settling in a quiescent fluid with a Basset history term

**Blind input.** A particle starts from rest with no prehistory and is subject to a constant positive force \(F\) from time zero. Take \(M,\gamma,\eta>0\) and
\[
Mv'(t)+\gamma v(t)+\frac{\eta}{\sqrt\pi}\int_0^t \frac{v'(s)}{\sqrt{t-s}}\,ds=F.
\]
Within this linear model, give the first non-integer short-time term and the leading long-time deficit from terminal velocity. Does the trajectory overshoot? Compare to dropping the history term without changing the other parameters. No reference or expected result before the derivation. Baseline `616503f4412b2256080f3eb3c67fb1b55a6a03153b77ce32b92de662270d6de2`.

**First unaided pass.** With \(D(z)=\gamma+\eta\sqrt z+Mz\) (principal square root), \(\widehat v=F/(zD(z))\). For \(u=F/\gamma-v\), \(\widehat u=F/(\gamma z)-F/(zD(z))\). There are no poles outside the cut: the roots of \(Mw^2+\eta w+\gamma\) have negative real part, whereas \(\operatorname{Re}\sqrt z>0\) there. The apparent pole at zero cancels, leaving an \(O(z^{-1/2})\) singularity. A keyhole contour, using \(O(1/z)\) at infinity and the imaginary part on the upper lip, gives
\[
u(t)=\int_0^\infty e^{-rt}\,
\frac{F\eta}{\pi\sqrt r\,[(\gamma-Mr)^2+\eta^2r]}\,dr.
\]
Thus \(u>0\) and decreases strictly, so \(v\) rises monotonically without overshoot. At small \(r\), the density is asymptotic to \(F\eta/(\pi\gamma^2\sqrt r)\); split the integral away from zero and rescale \(r\) by \(1/t\) to get \(u(t)\sim F\eta/(\gamma^2\sqrt{\pi t})\). At short time the Volterra equation for \(v'\) gives \(v'=F/M+O(\sqrt t)\) first, and then \(v'=F/M-2F\eta\sqrt t/(M^2\sqrt\pi)+O(t)\), since integrating the \(O(\sqrt s)\) remainder against \((t-s)^{-1/2}\) gives \(O(t)\). Therefore \(v=Ft/M-4F\eta t^{3/2}/(3\sqrt\pi M^2)+O(t^2)\).

**Separate check and negative control.** For \(M=\eta=\gamma=F=1\), substitute \(r=x^2\): the density measure becomes \(2\,dx/[\pi(x^4-x^2+1)]\). Its mass and first \(r\)-moment both equal one. Indeed \(x\mapsto1/x\) identifies the integrals of \(1\) and \(x^2\) over the common denominator, and their sum becomes \(\int_{\mathbb R}dy/(1+y^2)\) by \(y=x-1/x\). The second \(r\)-moment diverges, consistent with the non-integer short-time term. Setting \(\eta=0\) gives deficit \((F/\gamma)e^{-\gamma t/M}\), not a uniform substitute for the algebraic late-time tail with \(\eta>0\). See [Maxey–Riley (1983)](https://doi.org/10.1063/1.864230) and [Prasath, Vasan & Govindarajan (2019)](https://doi.org/10.1017/jfm.2019.194) for the physical equation and known algebraic relaxation. This is a model derivation, not validation at finite Reynolds number, with walls, or with arbitrary initial slip.

**Decision.** The unaided derivation passed. Do not add a history-integral feature on the strength of a result already obtained without one. No Lean proof or measured data.


### D34. Variable-mass chain pickup: momentum flux does not fix the energy loss

**Blind input.** A hanging length \(y(t)\) of uniform chain (linear density \(\rho\)) moves downward at speed \(v=\dot y\), drawing mass from a stationary pile on a horizontal table. The incoming links have zero vertical speed on the supply side of a localized pickup zone. Neglect air resistance and geometric length of that zone. Write the momentum and mechanical energy balances of the hanging part, allowing an effective downward force \(F\) at pickup. Compare the closures \(F=0\) and conservation of the hanging energy, derive the finite-start solution from \(y(0)=y_0>0,\ v(0)=0\), and explain which assumption a nominally frictionless contact does not fix. No references or target answers before the derivation. Baseline `9fc76bb671053c0f683255838cc9766344a867d2f44377bb6f2d18d376feb487`.

**First unaided pass.** Incoming mass per time is \(\rho v\) and incoming vertical momentum is zero. The hanging control volume therefore obeys
\[
\rho y\dot v+\rho v^2=\rho gy+F.
\]
For \(E=\rho yv^2/2-\rho gy^2/2\), with gravitational zero at the pickup, differentiation gives \(\dot E=Fv-\rho v^3/2\). Thus zero effective force loses \(\rho v^3/2\), whereas conservation requires \(F=\rho v^2/2\) during motion. Frictionless contact is not an impact law; the control-volume force is not a net external force on the entire chain plus pile. To calculate both cases at once set \(F=\alpha\rho v^2,\ 0\le\alpha\le1/2\), \(d=3-2\alpha\). Then \(u=v^2\) for \(y>y_0\) solves \(yu'/2+(1-\alpha)u=gy\), giving
\[
v^2=\frac{2gy}{d}\big[1-(y_0/y)^d\big].
\]
The acceleration tends to \(g/d\) when \(y/y_0\to\infty\); this gives \(g/3\) or \(g/2\), not an acceleration that holds at release for positive \(y_0\).

**Separate check and negative control.** Differentiation gives \(\dot v=(g/d)[1+(d-1)(y_0/y)^d]\), whose release limit is \(g\) for both closures. Setting \(y_0=0\) at the outset is a different, degenerate initial-value problem: besides no motion, the undivided momentum equation holds almost everywhere for \(y(t)=g(t-t_*)_+^2/(2d)\) for any delay \(t_*\ge0\). That check rejects an assertion of unique immediate release from zero hanging mass without an initiation prescription. The \(g/3\) and \(g/2\) idealizations are known: [Wong, Youn & Yasui](https://doi.org/10.1088/0143-0807/28/3/001); see also [Wong & Yasui](https://arxiv.org/abs/physics/0508005) for momentum and energy transfer between subchains. No assertion that a particular experimental chain realizes a given \(\alpha\), or that a finite table permits an unbounded late-time limit.

**Decision.** The first derivation already separated the two closure laws and the degenerate release. No observed failure to justify a feature, and no Lean proof or measured-data claim.


### D35. Correct Jarzynski mean, infinite variance, and what staged quenches fix

**Blind input.** A classical harmonic trap \(U(x)=kx^2/2\) starts at inverse temperature \(\beta\) and its stiffness is instantaneously changed from \(k_0>0\) to \(k_1>0\). Find the mean and variance of \(e^{-\beta W}\). If allowed \(m\) instantaneous changes with independent Gibbs equilibration before each, find when finite variance is possible and choose the intermediate stiffnesses minimizing relative variance of the exponential of total work. Compare to staging without any evolution between changes. The first pass did not have references or expected thresholds. Baseline `113460bb624f29f3ca0c80d3d9c2df30c02e35c9073020f28c9f77452224d2db`.

**First unaided pass.** For one stage with ratio \(r=k'/k\), the old equilibrium is \(X\sim N(0,1/(\beta k))\) and \(W=(k'-k)X^2/2\). Integration gives \(\mathbb E e^{-p\beta W}=[1+p(r-1)]^{-1/2}\) when \(1+p(r-1)>0\); otherwise the integral diverges. The mean \(r^{-1/2}\) agrees with the ratio of partition functions for every positive \(r\). The relative variance is \(r/\sqrt{2r-1}-1\) if \(r>1/2\), infinite at and below \(1/2\).

For independent stages \(r_i>0\), \(\prod_i r_i=r\), the mean and second moment factor. Finite variance is feasible iff \(r>2^{-m}\): all \(r_i>1/2\) is necessary and equal ratios suffice. Set \(x_i=\log r_i\) with \(\sum_i x_i=\log r\). The logarithm of one plus relative variance is \(\sum_i f(x_i)\) with \(f(x)=x-\tfrac12\log(2e^x-1)\). Since \(f''(x)=e^x/(2e^x-1)^2>0\), Jensen gives the unique optimum \(r_i=r^{1/m}\), including \(r=1\). For fixed \(r\), the optimal relative variance is \(\exp[m f(\log r/m)]-1=(\log r)^2/(2m)+O_r(m^{-2})\).

**Separate check and negative control.** For \(r=1/2\), \(m=1\), the second moment integral has constant integrand after multiplying by the normalized initial Gaussian density, so equality is not a finite case. Two independent stages with ratio \(1/\sqrt2\) each give finite relative variance \((\sqrt2-1)/2\). By contrast, without evolution the particle is at one position \(X\) for every stage and the works telescope to \((k_1-k_0)X^2/2\); the infinite second moment remains. Staging alone does not pay for equilibration or guarantee independent samples. See the [original Jarzynski equality](https://doi.org/10.1103/PhysRevLett.78.2690) and [Jaramillo, Deng & Gong](https://arxiv.org/abs/1701.07603) for the distinction between the equality and divergent second moments. This is a classical one-coordinate calculation; no novelty, finite-time optimality, or hardware cost is asserted.

**Decision.** The blind pass already separated validity of the mean from variance and independence assumptions. No observed failure, new feature, or Lean proof.


### D36. A trap arriving at its target does not mean the particle has equilibrated

**Blind input.** An overdamped Brownian particle of drag \(\gamma>0\) starts in equilibrium in a harmonic trap of fixed stiffness \(k>0\), centered at zero. The trap center \(u\) must reach \(L>0\) at time \(\tau>0\). The controller may prescribe piecewise smooth open-loop paths with instantaneous jumps, including at the endpoints, and jump work counts. Minimize mean work (A) with only the final center fixed and (B) also requiring the particle's law to be exactly the new Gibbs law at time \(\tau\). Then investigate whether the second target is feasible if the center never leaves \([0,L]\). No references or solutions before the first pass. Baseline `ff5a3ef768180a5eaae55dfa4a490cfafb8d9ed14d2195ad1ce3b29e996badb7`.

**First unaided pass.** The variance remains \(\sigma^2=1/(\beta k)\) by the linear Langevin equation; the mean satisfies \(\gamma\dot m=k(u-m)\) and is continuous across a jump in \(u\). For continuous protocol segments the change in \(k(u-m)^2/2\) equals mean work minus \(\gamma\dot m^2dt\). At each control jump, all its change is mean work, since the state does not jump. Summing gives
\[
\mathbb E W=\gamma\int_0^\tau\dot m^2\,dt+\frac k2(L-m(\tau))^2.
\]
For any fixed \(y=m(\tau)\), Cauchy–Schwarz gives a minimum integral \(y^2/\tau\) achieved by linear \(m(t)=yt/\tau\) and \(u=m+(\gamma/k)\dot m\) between jumps. In (A), minimize \(\gamma y^2/\tau+k(L-y)^2/2\) over \(y\). The minimizer is \(y=L\tau/(\tau+2\gamma/k)\), and the mean work is \(\gamma L^2/(\tau+2\gamma/k)\). In (B) one must set \(y=L\). The optimum is \(\gamma L^2/\tau\) and the center overshoots \(L\) by \(\gamma L/(k\tau)\) immediately before the final return jump.

**Separate check and negative control.** With \(u(t)\le L\) throughout, the positive mean-response kernel gives \(m(\tau)\le L(1-e^{-k\tau/\gamma})<L\); an initial jump straight to \(L\) saturates the bound, so exact finite-time equilibration of the state is impossible under the cap, no matter how much terminal control work one is willing to pay. If tolerance is a mean deficit \(\delta\in(0,L)\), the least possible time under the cap is \((\gamma/k)\log(L/\delta)\), independent of whether that fastest protocol also minimizes work. For \(k=\gamma=L=\tau=1\), A has mean \(1/3\) and work \(1/3\); B has mean and work both \(1\), with center \(2\) just before the last jump. The known optimal moving-trap protocol with a fixed final control is described in [Schmiedl & Seifert](https://arxiv.org/abs/cond-mat/0701554). The comparison here explicitly changes the state endpoint. No pathwise work, finite actuator slew, or underdamped dynamics claim.

**Decision.** The blind derivation correctly distinguished the two target statements and checked jump work. No observed failure, feature addition or Lean proof.


### D37. A flux quantum restores the spectrum, not the evolved quantum state

**Blind input.** On a circle with periodic boundary conditions, let \(H_\alpha=E_R(-i\partial_\theta-\alpha)^2+\eta\cos\theta\), \(E_R>0\). Ramp \(\alpha\) smoothly from 0 to 1 in time \(T\), starting in the ground state. Compare final ground-state occupation for zero potential, and for a nonzero but small potential with \(T\to\infty\). Justify a gap for the latter in the full rotor rather than relying on a two-mode truncation. No references or expected limits before the derivation. Baseline `a7bb71e7799e06978ab252b63e5159296464ea9f5b1b639f9bdc2ac4dc14bb47`.

**First unaided pass.** At \(\eta=0\), all Hamiltonians are diagonal in the same momentum basis and the initial mode \(n=0\) remains occupied up to phase for any \(T\). At \(\alpha=1\), the ground mode is \(n=1\). Multiplication \(G=e^{i\theta}\) gives \(H_1=GH_0G^*\) (also when \(\eta\ne0\)). Returning the evolved state to zero-flux gauge applies \(G^*\), sending \(n=0\) to \(n=-1\), not the original ground state. The excess energy at \(\eta=0\) is \(E_R\).

For \(\alpha\in[1/4,3/4]\), \(P\) projects onto \(n=0,1\) and the compressed gap is \(\sqrt{E_R^2(1-2\alpha)^2+\eta^2}\ge|\eta|\). The kinetic energies on \(P\) are at most \(9E_R/16\); all kinetic energies on \(1-P\) are at least \(25E_R/16\). The off-diagonal block of the potential has norm at most \(|\eta|\). Bounding its quadratic form by
\(2|\eta|\|P\psi\|\|(1-P)\psi\|\le(2\eta^2/E_R)\|P\psi\|^2+(E_R/2)\|(1-P)\psi\|^2\)
and using the min–max principle traps each of the two lowest full eigenvalues between its compressed value and that value minus \(2\eta^2/E_R\), for \(|\eta|<E_R/8\). The lower block on \(1-P\) remains above the two compressed eigenvalues after this bound. Thus the full gap is positive there for \(\eta\ne0\). Outside that interval the unperturbed gap is at least \(E_R/2\) and the perturbation decreases it by at most \(2|\eta|\). The gapped adiabatic theorem, on the common periodic \(H^2\) domain and a smooth rescaled schedule, then gives final ground occupation tending to one at fixed small \(\eta\ne0\).

**Separate check and negative control.** At fixed \(T\), bounded-perturbation Duhamel gives a difference at most \(T|\eta|/\hbar\) between the two propagators in norm, and the gapped endpoint ground projectors converge as \(\eta\to0\). The occupation therefore tends to zero when the symmetry breaking is removed first. The iterated limits do not commute. This checks a projection probability; norm closeness alone is not used to infer the expectation of an unbounded Hamiltonian. See [Büttiker, Imry & Landauer](https://research.ibm.com/publications/josephson-behavior-in-small-normal-one-dimensional-rings) for flux physics in rings and [Kato](https://doi.org/10.1143/JPSJ.5.435) for the adiabatic theorem. No finite-ramp transition rate or interacting-ring claim.

**Decision.** The first derivation distinguished gauge equivalence, dynamics and the uniform-in-ramp gap requirement. No observed failure to justify adding a feature. No Lean proof.


### D38. Two heat baths: time reversal of one observed coordinate can miss heat flow

**Blind input.** Two overdamped coordinates with equal drag \(\gamma>0\) have potential \(V=a(X^2+Y^2)/2-gXY\), \(a>g>0\), and independent thermal noises at temperatures \(T_1,T_2>0\). Assume stationarity. Find the heat flux from bath 1 into the system; decide whether a full time trace of \(X\) has an arrow of time and when an equilibrium reversible overdamped Markov model with hidden coordinates can reproduce that scalar trace. Compare with observing both coordinates. Solve before consulting references. Baseline `3c3c9e9c5de9b1dadfc3f8045ad1fd60e506ffbe9d6b02f423aa510308e977bd`.

**First unaided pass.** Write \(d_i=k_BT_i\), and let \(p,r,q\) denote \(\mathbb E X^2,\mathbb E XY,\mathbb E Y^2\). The covariance equation gives \(ap-gr=d_1,\ aq-gr=d_2,\ 2ar=g(p+q)\). The Stratonovich heat entering from bath 1 is \(\mathbb E[(aX-gY)\circ\dot X]=[a d_1-\mathbb E(aX-gY)^2]/\gamma\), so
\[
J_1=\frac{g^2(p-q)}{2\gamma}
=\frac{g^2 k_B(T_1-T_2)}{2\gamma a},\qquad J_2=-J_1.
\]
The bath entropy rate \(J_1(1/T_2-1/T_1)\) is positive when \(T_1\ne T_2\). With \(C_{ij}(t)=\mathbb E[X_i(t)X_j(0)]\) and \(t\ge0\), the difference \(C_{12}-C_{21}=(q-p)e^{-at/\gamma}\sinh(gt/\gamma)\) is nonzero then. But the scalar stationary Gaussian process \(X\) has an even covariance, hence all its finite-dimensional laws are time-reversible.

The question about an equilibrium overdamped surrogate is stronger. The scalar covariance is
\[
C_{11}(t)=\frac{p+r}{2}e^{-(a-g)|t|/\gamma}
          +\frac{p-r}{2}e^{-(a+g)|t|/\gamma}.
\]
When \(p\ge r\), a sum of two independent equilibrium OU coordinates with these rates and variances (omitting a zero weight) gives exactly the same full scalar law. When \(p<r\), high alternating derivatives at \(t=0+\) are negative due to the faster, negative-weight exponential. This excludes an observable of a reversible overdamped Markov semigroup: self-adjointness implies that its centered autocovariance is a nonnegative weighted integral of decaying exponentials. The covariance equations give \(p<r\) exactly when \(gT_2>(2a+g)T_1\).

**Separate check and negative controls.** In units \(k_B=\gamma=1\), with \(a=2,g=1,T_1=1,T_2=6\), one obtains \(r=7/6,p=13/12\), so the fast weight is \(-1/24\) and \(J_1=-5/4\), while the scalar trace is still time-reversal invariant. With \(T_2=2\) instead, both weights are positive even though \(J_1\ne0\), so passive scalar statistics alone cannot distinguish the given model from its overdamped equilibrium surrogate. The coupled harmonic two-bath setting is motivated by [Filliger & Reimann](https://doi.org/10.1103/PhysRevLett.99.230602). No equilibrium-exclusion claim for underdamped models, finite samples, or active response experiments.

**Decision.** The first pass separated heat current, scalar reversibility and existence of a particular class of equilibrium surrogate. No observed derivation failure to justify a feature. No Lean proof.


### D39. A Turing band does not determine stability on a finite interval

**Blind input.** A linearized two-field reaction–diffusion model has reaction matrix \(J=\begin{pmatrix}1&-2\\2&-3\end{pmatrix}\) and diffusion matrix \(\operatorname{diag}(1,10)\) in nondimensional units. Find when its homogeneous stationary state has an exponentially growing perturbation on an interval of length \(L\) with reflecting (Neumann) boundaries. Compare with periodic boundaries on length \(L\) and equal diffusivities. Treat exact cutoff lengths separately. No references or answers before the first pass. Baseline `7d9b06edc636086c0d09114209f3d3eaacc51c450ef382628ab3a0dc317270d5`.

**First unaided pass.** At squared wavenumber \(s\), the evolution matrix is \(J-s\operatorname{diag}(1,10)\). Its trace is \(-2-11s<0\), and its determinant is \(1-7s+10s^2=(1-5s)(1-2s)\). A strictly positive growth rate exists exactly for \(1/5<s<1/2\). The endpoints have one zero eigenvalue, and \(s=0\) is stable. On the interval \(s_m=(m\pi/L)^2\), so the unstable lengths form
\[
\bigcup_{m\ge1}(m\pi\sqrt2,m\pi\sqrt5)
=(\pi\sqrt2,\pi\sqrt5)\cup(2\pi\sqrt2,\infty).
\]
The \(m=1\) window is disjoint from \(m=2\); from \(m=2\) onward consecutive windows overlap since \((m+1)\sqrt2<m\sqrt5\). At a band-edge length the corresponding mode is neutral; other modes can still be unstable if their windows overlap. On a periodic interval, replace \(m\pi/L\) by \(2m\pi/L\), which doubles every length threshold. With a common diffusivity \(d>0\), the eigenvalues at \(s\) are the reaction eigenvalues shifted by \(-ds\), so there is no diffusion-driven growth.

**Separate check and negative controls.** For Neumann \(L=5\), \(s_1\approx0.395\) grows. At \(L=8\), \(s_1<0.2\) and \(s_2>0.5\); every mode is stable even though the infinite-domain band is unchanged and \(L\) grew. At \(L=10\), \(s_2\approx0.395\) grows again. With periodic \(L=5\), the first nonconstant \(s\approx1.579\) already exceeds the band. See [Turing's original reaction–diffusion instability analysis](https://doi.org/10.1098/rstb.1952.0012) for the physical context. This only predicts linear instability of the specified model; it does not establish nonlinear pattern selection, saturation, or biological relevance of these particular coefficients.

**Decision.** The first pass handled the actual admissible eigenmodes rather than inferring stability from the continuous band. No observed failure, new feature or Lean proof.


### D40. Finite-source microlensing: the aligned image is an annulus, not a point-source divergence

**Blind input.** In Einstein-angle units, use the geometric-optics point-mass lens equation \(y=x-x/|x|^2\). Derive the total unresolved flux magnification for a point at angular separation \(s>0\), and then for a centered incoherent disk of uniform surface brightness and radius \(\rho>0\). For a disk whose center is displaced by \(d\rho\) with fixed \(d\ge0\), obtain the leading small-\(\rho\) term, including \(d=1\) where the lens is on the limb. No reference or target constant before the first pass. Baseline `b898c4a3f0e79157918cc7e6c883927c4d0171c66ec8a6104f747955275b4501`.

**First unaided pass.** Signed image radii are \(t_\pm=(s\pm\sqrt{s^2+4})/2\). The Jacobian determinant is \(1-t^{-4}\), and the absolute magnifications add to
\[
A(s)=\frac{s^2+2}{s\sqrt{s^2+4}}.
\]
A centered disk images to an annulus with positive radii \((\sqrt{\rho^2+4}\pm\rho)/2\), except for measure-zero boundary conventions. Its area is \(\pi\rho\sqrt{\rho^2+4}\), so brightness conservation gives \(A_\rho(0)=\sqrt{\rho^2+4}/\rho\). For an offset \(d\rho\), flux is the average of \(A\) over the source disk. Since \(A(s)=1/s+3s/8+O(s^3)\) as \(s\downarrow0\), rescaling gives
\[
A_\rho(d\rho)=\frac{C(d)}{\rho}+O_d(\rho),\qquad
C(d)=\frac1\pi\int_{|z|\le1}\frac{d^2z}{|z+d e_1|}.
\]
The \(1/|z+d e_1|\) singularity is locally integrable in two dimensions. \(C(0)=2\). At \(d=1\), in lens-centered polar coordinates the shifted unit disk has radial length \(2\cos\theta\) when \(|\theta|\le\pi/2\), so \(C(1)=4/\pi\).

**Separate check and negative controls.** The centered exact annulus prediction has leading \(2/\rho\), in agreement with the integral. The signed sum of image magnifications equals one, but negative parity does not subtract measured brightness. Treating the disk as a point at its center predicts \(1/\rho\) on the limb, not \(4/(\pi\rho)\), so it does not even get the leading coefficient in this scaling. At fixed positive impact parameter, the smooth disk average does approach the point-source answer with \(O(\rho^2)\) error by Taylor expansion and symmetry. Compare [Witt & Mao's finite-source treatment](https://ntrs.nasa.gov/citations/19950029296). No wave-optics, astrometric-centroid or limb-darkening claim.

**Decision.** The first pass handled signed parity and the non-uniform center approximation. No observed failure, new feature, or Lean proof.


### D41. Thin-membrane diffusion: late-time transfer can hide a finite permeability

**Blind input.** Two semi-infinite media meet at \(x=0\). Each obeys ordinary diffusion, with \(D_L,D_R>0\), and starts at a uniform concentration \(c_L^0>c_R^0\). A thin, non-storing membrane transmits the same rightward flux \(j(t)\) on both sides, with \(j(t)=\kappa[c_L(0^-,t)-c_R(0^+,t)]\) and \(\kappa>0\). Derive the flux and transferred amount per area \(Q(t)=\int_0^t j(u)\,du\). Can the leading late-time transfer distinguish finite permeability from perfect contact? No source or expected result before the first pass. Baseline `1b441ab610a988993c9321f0a5c4c16eb13f4ac9f2ce4d3614847047b9f59834`.

**First unaided pass.** Put \(\Delta=c_L^0-c_R^0\), \(a=D_L^{-1/2}+D_R^{-1/2}\), and \(b=\kappa a\). In Laplace time, the half-line concentration deviations are proportional to \(e^{x\sqrt{s/D_L}}\) and \(e^{-x\sqrt{s/D_R}}\). Fick's law at the interface gives left and right trace deviations of \(-\widehat j/\sqrt{D_Ls}\) and \(+\widehat j/\sqrt{D_Rs}\). Therefore
\[
\widehat j=\frac{\kappa\Delta}{\sqrt{s}(\sqrt{s}+b)},\qquad
j(t)=\kappa\Delta F(t),\qquad F(t)=e^{b^2t}\operatorname{erfc}(b\sqrt t).
\]
Using \(F'=b^2F-b/\sqrt{\pi t}\) gives \(Q(t)=(\kappa\Delta/b^2)[F(t)-1+2b\sqrt{t/\pi}]\). Thus \(Q(t)\sim\kappa\Delta t\) at short times, and for each fixed finite \(\kappa\),
\[
Q(t)=\frac{2\Delta}{a}\sqrt{\frac t\pi}-\frac{\Delta}{\kappa a^2}+O(t^{-1/2}).
\]
Only the offset and smaller terms, not the leading late-time coefficient, retain the finite permeability.

**Separate check and negative controls.** Perfect contact sets the concentration jump to zero, so the half-line trace relation gives \(\widehat j=\Delta/(a\sqrt{s})\), exactly the same square-root transfer without the offset. If also \(D_L=D_R=D\), ordinary whole-line diffusion of a step independently gives \(Q=\Delta\sqrt{Dt/\pi}\). The formula gives \(Q(t)\to0\) as \(\kappa\downarrow0\) for each fixed \(t\), whereas taking the large-\(t\) coefficient first gives a nonzero value for every \(\kappa>0\); the crossover scale is \(b^{-2}\). A constant flux based on the bulk concentrations predicts \(Q=\kappa\Delta t\) for all times and misses depletion at the interface. See the original [analytical and numerical membrane study, Eq. (1)](https://pmc.ncbi.nlm.nih.gov/articles/PMC10162835/) for the linear flux law. That study concerns membrane geometry; this check does not fit experimental data or model membrane storage, advection, partition, or finite-depth reservoirs.

**Decision.** The first pass handled the loss of permeability information at leading late-time order. No observed failure, feature addition, or Lean proof.


**Numerical follow-up (D41).** The exact formulas above are not interchangeable as floating-point algorithms. In Python double precision, with \(x=b\sqrt t=27\), evaluating \(\exp(x^2)\operatorname{erfc}(x)\) as two factors raises an overflow, although the flux factor is \(0.02088160799042094\). The [scaled function \(\operatorname{erfcx}\)](https://docs.scipy.org/doc/scipy/reference/generated/scipy.special.erfcx.html) (SciPy 1.17.0 in this run) agrees within \(5\times10^{-16}\) relative with independent quadrature of \((\sqrt\pi x)^{-1}\int_0^\infty \exp[-v-(v/(2x))^2]\,dv\), truncated at 50 before the prefactor. Using \(\operatorname{erfcx}\) alone still does not rescue the small-\(x\) cumulative amount: the direct dimensionless bracket \(\operatorname{erfcx}(x)-1+2x/\sqrt\pi\) evaluates to \(-7.85154\times10^{-18}\) at \(x=10^{-8}\). Its positive integral form is \(x^2\int_0^1 2u\operatorname{erfcx}(xu)\,du\), giving \(9.99999992477\times10^{-17}\). This identity follows by differentiating the bracket with respect to \(x\) and integrating from zero. Reproduce both outcomes:

~~~python
from math import erfc, exp, pi, sqrt
from scipy.integrate import quad
from scipy.special import erfcx

try:
    print(exp(27.0**2) * erfc(27.0))
except OverflowError:
    print("OverflowError")
print(erfcx(27.0))
x = 1e-8
print(erfcx(x) - 1 + 2*x/sqrt(pi))
print(x*x*quad(lambda u: 2*u*erfcx(x*u), 0, 1)[0])
~~~

The demonstrated issue is numerical evaluation of a correct derivation; neither another Lean rule nor an assumption-ledger field addresses it. The positive-integral evaluation above is a small-\(x\) check, not a certified all-range numerical method.


### D42. Free Gaussian packets: identical initial histograms do not fix focusing

**Blind input.** A one-dimensional free particle of mass \(m\) starts in the normalized wavefunction
\[
\psi_\beta(x)=(2\pi\sigma^2)^{-1/4}\exp[-(1-i\beta)x^2/(4\sigma^2)],\qquad \sigma>0,\ \beta\in\mathbb R .
\]
Compare the initial position and momentum histograms for \(\beta\) and \(-\beta\). Find the variance at time \(t\), the minimum over \(t\ge0\), and whether the two packets have the same focusing behavior. No source or target result before the first pass. Baseline `9c0f7079dc202c1e8ce866380a59d9f0b9e382a59d89e09de0f823dfc1e2d2c7`.

**First unaided pass.** Means vanish by parity. With \(p=-i\hbar\partial_x\), \(p\psi_\beta=\hbar(\beta+i)x\psi_\beta/(2\sigma^2)\). Thus \(\operatorname{Var}(p)=\hbar^2(1+\beta^2)/(4\sigma^2)\), while the real symmetrized position–momentum covariance is \(\hbar\beta/2\). Both position histograms are identical. The momentum histograms are identical too: complex conjugation reverses momentum and both packets are even. The Heisenberg identity \(x(t)=x+pt/m\) then gives
\[
\operatorname{Var}(x(t))
=\sigma^2[1+2\beta v+(1+\beta^2)v^2],\qquad v=\frac{\hbar t}{2m\sigma^2}.
\]
For \(\beta<0\), the unique focus is at \(v=-\beta/(1+\beta^2)\), with variance \(\sigma^2/(1+\beta^2)\); for \(\beta\ge0\) the minimum on \(t\ge0\) is at zero. At focus the symmetrized covariance vanishes and the standard deviations give \(\Delta x\,\Delta p=\hbar/2\).

**Separate check and negative controls.** The Fourier-transformed Gaussian has exponential factor \(\exp[-\sigma^2p^2/(\hbar^2(1-i\beta))]\). Free time evolution multiplies it by \(e^{-ip^2t/(2m\hbar)}\); inverse transformation adds \(i\hbar t/(2m)\) to the corresponding complex width parameter. The resulting variance agrees with the quadratic above. For \(\beta=-1\) at \(v=1/2\) it is \(\sigma^2/2\), but for the same initial histograms and \(\beta=+1\) it is \(5\sigma^2/2\). Dropping covariance predicts \(3\sigma^2/2\) in both cases. Compare [Robinett and colleagues' correlated free-packet analysis](https://arxiv.org/abs/quant-ph/0502097). No device, repeated measurement, or environmental decoherence is modeled.

**Decision.** The first pass retained the phase-dependent symmetrized covariance. No observed failure, feature addition, or Lean proof.


### D43. Gyroscopic stabilization can fail under arbitrarily weak damping

**Blind input.** For \(q(t)\in\mathbb R^2\), let \(q''+\gamma q'+\Omega Jq'-\kappa q=0\), with \(J(x,y)=(-y,x)\), \(\kappa>0,\Omega\ge0,\gamma\ge0\). Determine the undamped regime with all trajectories bounded, then check what isotropic damping does there and at its threshold. Is decreasing mechanical energy enough to conclude stability? No reference or answer before the first pass. Baseline `339234fb8f1bd6796b90ac7c8c2b0863b9c88920f6383d20cec8df23f1697941`.

**First unaided pass.** In \(z=q_1+iq_2\), the characteristic equation is \(\lambda^2+(\gamma+i\Omega)\lambda-\kappa=0\). With \(\gamma=0\) the bounded regime is exactly \(\Omega>2\sqrt\kappa\). There the two distinct roots are \(i\omega_\pm\) with \(\omega_\pm=(-\Omega\pm d)/2\), \(d=\sqrt{\Omega^2-4\kappa}\). The first-order derivative of the plus root at \(\gamma=0\) is \(-\omega_+/(2\omega_++\Omega)=(\Omega-d)/(2d)>0\), so weak damping produces growth. No root can cross the imaginary axis at \(\gamma>0\): the imaginary part would give \(\gamma\omega=0\), and \(\omega=0\) contradicts \(\kappa>0\). Thus growth persists for all \(\gamma>0\) at any fixed \(\Omega>2\sqrt\kappa\). At \(\Omega=2\sqrt\kappa\), the undamped repeated root has a secular term; the positive growth rate for small \(\gamma>0\) is asymptotic to \(\sqrt{\Omega\gamma}/2\), not linear in \(\gamma\).

**Separate check and negative control.** Directly, if \(u\) is the nonnegative real part of \(\sqrt{(\gamma+i\Omega)^2+4\kappa}\), then \(u>\gamma\) for \(\gamma>0\): writing \(R=\gamma^2-\Omega^2+4\kappa\), the difference \(R^2+4\gamma^2\Omega^2-(2\gamma^2-R)^2=16\kappa\gamma^2>0\). This independently gives a positive real characteristic root even outside the gyroscopically stabilized regime. Meanwhile \(d[(|q'|^2-\kappa|q|^2)/2]/dt=-\gamma|q'|^2\); the energy is indefinite, so it can decrease on a growing solution. In the restoring-spring control, replace \(-\kappa q\) by \(+\kappa q\); the analogous energy becomes positive definite and its decrease does bound the trajectory. See [Bloch, Krishnaprasad, Marsden & Ratiu](https://www.cds.caltech.edu/~marsden/bib/1994/01-BlKrMaRa1994/) for dissipation-induced instability in broader settings. The present proof is for the specified linear, isotropically damped equations only.

**Decision.** The first pass separated spectral neutrality, boundedness, and Lyapunov control by a positive energy. No observed failure, feature addition, or Lean proof.


### D44. Wall slip saves pumping work at fixed flow, not at fixed pressure gradient

**Blind input.** Consider a steady, fully developed incompressible Newtonian flow between stationary plates \(y=\pm a\), with viscosity \(\mu>0\), positive pressure driving \(F=-dp/dx\), and the same Navier slip length \(b\ge0\) on both walls. Compute the flow per unit width and the bulk and interfacial dissipation per unit channel length and width. Does increasing \(b\) decrease power at fixed \(F\)? At fixed throughput? No reference or expected answer before the first pass. Baseline `ae390d2ddbc5b75c5b902c602024058622c631d765fbc0b6fe14c0d7304e52fe`.

**First unaided pass.** The equations are \(\mu u''=-F\) and \(u=-b\partial_n u\) with the outward wall normal. Solving both wall conditions gives
\[
u=\frac{F}{2\mu}(a^2-y^2+2ab),\qquad
Q=\int_{-a}^{a}u\,dy=Q_0(1+3b/a),\quad Q_0=\frac{2Fa^3}{3\mu}.
\]
Bulk dissipation \(\int_{-a}^a\mu(u')^2dy=2F^2a^3/(3\mu)\) is independent of \(b\) at fixed \(F\). For \(b>0\) the dissipated interfacial power is \((\mu/b)[u(a)^2+u(-a)^2]=2F^2a^2b/\mu\); it vanishes continuously as \(b\downarrow0\). Their sum is the pressure work \(FQ\). At fixed \(F\), slip increases both throughput and total power; at fixed \(Q\), it decreases total power by the factor \(1/(1+3b/a)\) relative to no slip. The bulk fraction of total power is \(1/(1+3b/a)\) for either convention.

**Separate check and negative controls.** Multiplication of \(-\mu u''=F\) by \(u\) and integration by parts gives \(FQ=\int\mu(u')^2-\mu[u u']_{-a}^{a}\). The signed boundary term is nonnegative and equals the stated interfacial power. For \(b=a/3\), at fixed driving the total is double the no-slip power, whereas at fixed throughput it is half; the bulk at fixed throughput is one quarter. At \(b=0\) the no-slip calculation has no boundary work. Compare [Bocquet and Barrat's derivation of the liquid–solid friction coefficient](https://doi.org/10.1063/1.4816005) for the Navier-interface model. No conclusion about entrance losses, transition to turbulence, or a real pump's electrical efficiency.

**Decision.** The first pass included the wall heat and compared like constraints. No observed failure, feature addition, or Lean proof.


### D45. A tuned absorber can stop the measured mass without stopping the system

**Blind input.** A primary mass \(m\) is attached to ground by a spring \(K>0\). A secondary mass \(M\) is attached to the primary by a spring \(k>0\) and optional dashpot \(c\ge0\). A harmonic force \(F e^{i\omega t}\) acts on the primary. Find its displacement transfer function and the motion of both masses at \(\omega_0=\sqrt{k/M}\) for \(c=0\) and small \(c>0\). Compare damping between the masses with damping between the primary and ground. No source or expected result before the first pass. Baseline `425fcfea4faa4b3e805def75af93d5607fbe22091782113244f29e30d89e8932`.

**First unaided pass.** With \(d=k+i\omega c\), the phasor matrix has diagonal entries \(K-m\omega^2+d,\ d-M\omega^2\) and off-diagonal entries \(-d\). Thus
\[
H_1(\omega)=\frac{X_1}{F}
=\frac{d-M\omega^2}{(K-m\omega^2+d)(d-M\omega^2)-d^2}.
\]
At \(c=0,\omega=\omega_0\), its numerator is zero and the determinant is \(-k^2\), not zero. Then \(X_1=0\), \(X_2=-F/k\); the driven coordinate is silent but the absorber moves. Small between-mass damping fills this notch: at the same frequency \(H_1=-i\omega_0 c/k^2+O(c^2)\), \(X_2=-F/k+O(c)\). At any strictly positive real frequency the numerator cannot vanish when \(c>0\). With the dashpot moved from between the masses to primary-to-ground instead, it changes only the first diagonal entry; the original exact zero at \(\omega_0\) survives.

**Separate check and negative controls.** For real \(F\), the average input power is \(-F\omega\operatorname{Im}X_1/2\), equal in steady harmonic response to \(c\omega^2|X_2-X_1|^2/2\) with between-mass damping. At the tuned frequency both have leading value \(c\omega_0^2F^2/(2k^2)\); this independently checks the sign of the complex correction. For \(m=M=K=k=F=1\) and \(c=0\), the tuned measurement zero is at \(\omega=1\) while the normal-mode frequencies are \(\sqrt{(3\pm\sqrt5)/2}\); it is not a resonant pole. These phasor results concern forced harmonic response, not decay of arbitrary initial transients in the undamped system. See [Frahm's original vibration absorber](https://patents.google.com/patent/US989958A/en) for the physical setting.

**Decision.** The first pass kept a response zero separate from no internal motion and from zero determinant. No observed failure, feature addition, or Lean proof.


### D46. Weak damping cuts off the group delay of a single waveguide mode

**Input and initial answer (2026-12-18 JST).** A damped single-mode waveguide obeys u_tt+2γu_t+ω_c²u=c²u_zz for z>0, driven monochromatically at z=0 with no incoming wave from infinity. For real ω>0 and γ→0, find attenuation and phase delay per length in the window ω−ω_c=O(γ) and determine where the leading delay curve reaches its maximum. Is phase delay a throughput or pulse result? The first-pass calculation was recorded before looking up a reference or opening the project documentation. It was not an independent-agent or Lean trial. Baseline: `5872a8f734a1ed7c4483bcee12bd0d14164a2f382fb2050e20b80dab9f3b3750`.

**Initial calculation.** With \(e^{-i\omega t}\), the decaying root is \(k=c^{-1}\sqrt{\omega^2-\omega_c^2+2i\gamma\omega}\) with positive imaginary part. The transfer over length \(L\) is \(H=e^{ikL}\). For bounded \(x=(\omega-\omega_c)/\gamma\) and \(\gamma/\omega_c\to0\), this gives
\[
-\frac{\log|H|}{L}=\frac{\sqrt{2\omega_c\gamma}}{c}\bigl[\operatorname{Im}\sqrt{x+i}+O(\gamma/\omega_c)\bigr],\qquad
\frac{\partial_\omega\arg H}{L}=\frac{\sqrt{\omega_c/(2\gamma)}}{c}\bigl[\operatorname{Re}(x+i)^{-1/2}+O(\gamma/\omega_c)\bigr].
\]
The derivative of the leading phase-slope curve is \(-\operatorname{Re}(x+i)^{-3/2}/2\); it is positive before and negative after \(x=1/\sqrt3\). This locates the peak of the leading profile, not the exact finite-damping maximizer. Group delay means derivative of an unwrapped phase; it is not the phase divided by frequency, and \(|H|\) here is an amplitude ratio.

**Separate exact check and control.** Write \(A=\omega^2-\omega_c^2\), \(R=\sqrt{A^2+4\gamma^2\omega^2}\), and \(u+iv=ck\), so \(uv=\gamma\omega\), \(u^2=(R+A)/2\), and \(u^2+v^2=R\). Direct differentiation, using \(k'=(\omega+i\gamma)/(c(u+iv))\), gives
\[
\frac{\partial_\omega\arg H}{-\log|H|}=\frac{R+A+2\gamma^2}{2\gamma R}\le\frac1\gamma
\quad(0<\gamma\le\omega_c,\ \omega>0).
\]
Indeed \(R^2-(A+2\gamma^2)^2=4\gamma^2(\omega_c^2-\gamma^2)\). At the near-cutoff peak the ratio is asymptotically \(3/(4\gamma)\). Thus allowing at most \(q\) nepers of amplitude loss limits phase-slope delay to \(q/\gamma\) in this model, even if \(L\) can be chosen. The lossless control above cutoff gives \(k=\sqrt{\omega^2-\omega_c^2}/c\) and a divergent slope as \(\omega\downarrow\omega_c\); the two parameter limits cannot be substituted into each other near cutoff. Compare the undamped dispersion in [MIT 6.013, Chapter 9](https://ocw.mit.edu/courses/6-013-electromagnetics-and-applications-spring-2009/MIT6_013S09_chap09.pdf#page=28). This is uniform bulk damping in a prescribed scalar mode, not a conductor-wall loss model.

**Decision.** The first pass distinguished phase slope from pulse propagation; the exact attenuation check adds a transmission constraint. A packet-delay approximation also needs small amplitude variation and nearly linear phase across its bandwidth, not merely a large phase slope. No observed checker failure, feature addition, or Lean proof.

**Floating-point check (D46).** The two component square roots \(u=\sqrt{(R+A)/2}\), \(v=\sqrt{(R-A)/2}\) are exact identities, but evaluating both independently can erase the small component. In a JavaScript binary64 run with \(c=\omega_c=1\), \(\omega=2\), \(\gamma=10^{-10}\) and \(L=1/\gamma\), the direct route gives \(v=0\) and \(|H|=1\); choosing the larger component first and recovering the smaller from \(uv=\gamma\omega\) gives \(v=1.1547005383792516\times10^{-10}\) and \(|H|=0.31515189867220234\). This agrees with the independent fixed-above-cutoff limit \(|H|\to\exp(-2/\sqrt3)\) for \(L=1/\gamma\), obtained by expanding the complex root in \(\gamma\). Below cutoff the cancellation instead erases \(u\), so the branch must switch with the sign of \(A\). This is a measured numerical failure in evaluation of the hand-derived identity, not a spontaneous solver error or a Lean feature gap. This deliberately long length exposes the accumulation; it is not a claim about a hardware design.

~~~js
function check(w, g, L) { // c = omega_c = 1
  const A = w*w - 1, B = 2*g*w, R = Math.hypot(A,B);
  const un = Math.sqrt((R+A)/2), vn = Math.sqrt((R-A)/2);
  const v = A >= 0 ? B/(2*un) : vn;
  const u = A >= 0 ? un : B/(2*v);
  return { direct: Math.exp(-L*vn), stable: Math.exp(-L*v),
           reError: u*u-v*v-A, imError: 2*u*v-B };
}
console.log(check(2,1e-10,1e10));
~~~


### D47. Maxwell shear relaxation keeps a stress-dependent initial slip

**Input.** For an incompressible linear Maxwell fluid on a periodic line, take one nonzero shear Fourier mode, density ρ and parameters η,τ>0. Starting with velocity v0 and an independently prepared shear stress σ0, solve its relaxation near the wavenumber where the two rates merge. Is the usual two-mode decomposition uniform there? Compare to the long-wavelength diffusion approximation and say what initial data it drops. The first-pass answer was recorded before checking sources; no independent-agent or Lean trial. Baseline: `b113d0c689d48f8355871b774d7df9c97eda7b5032ffdac9e10aae62bcea0892`.

**First-pass derivation.** For signed wavenumber \(k\ne0\), solve \(\rho\dot v=ik\sigma,\ \tau\dot\sigma+\sigma=\eta ikv\). Put \(\nu=\eta/\rho\), \(m=1/(2\tau)\), \(d^2=m^2-\nu k^2/\tau\), and \(w_0=ik\sigma_0/\rho\). Eliminating the stress gives
\[
v(t)=e^{-mt}\left[v_0\cosh(dt)+(w_0+mv_0)\frac{\sinh(dt)}d\right].
\]
The two exponential coefficients separately contain \(1/d\); their combination is analytic in \(d^2\) on bounded time intervals. At \(|k|=1/(2\sqrt{\nu\tau})\), \(v=e^{-mt}[v_0+(w_0+mv_0)t]\), not generically a pure exponential. Above this cutoff take \(d\) imaginary. The cutoff marks the onset of an oscillatory mode, not an instability. Compare the dispersion in [Trachenko, *Lagrangian formulation and symmetrical description of liquid dynamics*](https://arxiv.org/abs/1710.01390).

**Stress-preparation control.** The slow rate is \(-m+d=-\nu k^2+O(k^4)\), but the slow amplitude is \(v_0+\tau w_0+O(k^2)\) for bounded initial data. For fixed \(s=\nu k^2t>0\) and fixed \(v_0,\sigma_0\) as \(k\to0\) (for instance across increasing periodic lengths),
\[
v\bigl(s/(\nu k^2)\bigr)=e^{-s}\bigl[v_0+ik\tau\sigma_0/\rho\bigr]+O(k^2).
\]
Indeed the slow amplitude is \(((m+d)v_0+w_0)/(2d)\), and the fast mode decays at a rate approaching \(1/\tau\). Two preparations with identical \(v_0\) but different \(\sigma_0\) therefore have the same diffusion rate but different first-order amplitudes. With Navier–Stokes-matched preparation \(\sigma_0=\eta ikv_0\), that stress-dependent \(O(k)\) discrepancy is absent. A claim about the leading diffusion limit alone would not imply a second-order error with arbitrary initial stress.

**Independent sign check.** The sum \(\rho|v|^2/2+\tau|\sigma|^2/(2\eta)\) has derivative \(-|\sigma|^2/\eta\): the two cross terms cancel. The finite repeated-root solution is consistent with decreasing energy. This is a prescribed linear constitutive model, not a claim about measured material response.

**Decision.** Match both initial data as well as the rate when reviewing a higher-order diffusion approximation. No observed checker failure, new feature or Lean proof.

**Numerical negative control for second-order accuracy.** Take \(\rho=\eta=\tau=v_0=s=1\), so the comparison solution is \(e^{-1}\) at \(t=1/k^2\). With fixed \(\sigma_0=1\), the absolute error divided by \(k\) approaches \(e^{-1}\). With matched \(\sigma_0=ik\), the absolute error divided by \(k^2\) instead approaches \(e^{-1}\). Actual values for \(k=0.1,0.05,0.025,0.0125\): first column \(0.371653,0.368805,0.368110,0.367937\); matched column \(0.369724,0.368340,0.367994,0.367908\). Thus matching only the observed velocity at time zero can hide an error one order larger than requested. This evaluates the hand solution, not a Lean proof or a demonstrated failure of the ledger.

~~~js
for (const k of [0.1, 0.05, 0.025, 0.0125]) {
  const d = Math.sqrt(0.25 - k*k);
  const a = Math.exp(-1/(0.5+d)); // rationalize (d-0.5)/k²
  const b = Math.exp(-(0.5+d)/(k*k));
  const fromVelocity = ((0.5+d)*a+(d-0.5)*b)/(2*d);
  const fromStress = (a-b)/(2*d);
  const err = fromVelocity - Math.exp(-1);
  console.log(k, Math.hypot(err, k*fromStress)/k,
                 Math.abs(err-k*k*fromStress)/(k*k));
}
~~~

### D48. A renormalized bound state converges in norm while its point density diverges

**Input.** A particle in two dimensions has an attractive point interaction regulated by a sharp momentum cutoff. Derive the cutoff dependence needed to hold a bound energy fixed, and decide whether the normalized state has a finite density at the interaction point when the cutoff is removed. Hand-solving pass recorded before reading references; no independent solver or Lean run. Baseline: `67c97935b966f5c9a56c3bef4c610b41336caa0a8c60f451b8bc025493ad4a32`.

**First pass.** In units where \(H_0=|p|^2\), use measure \(d^2p/(2\pi)^2\) and \(V_\Lambda=-g_\Lambda|\chi_\Lambda\rangle\langle\chi_\Lambda|\) with \(\chi_\Lambda=\mathbf1_{|p|\le\Lambda}\). At energy \(-\kappa^2\) the rank-one eigenvalue equation and the normalization give
\[
g_\Lambda^{-1}=\frac{1}{4\pi}\log(1+\Lambda^2/\kappa^2),\quad
\widehat\psi_\Lambda=\frac{C_\Lambda\chi_\Lambda}{|p|^2+\kappa^2},\quad
C_\Lambda^{-2}=\frac1{4\pi}\left(\frac1{\kappa^2}-\frac1{\Lambda^2+\kappa^2}\right).
\]
Keeping \(g\) fixed instead sends \(\kappa^2=\Lambda^2/(\exp(4\pi/g)-1)\) to infinity. Keeping \(\kappa\) fixed gives \(\psi_\Lambda(0)=C_\Lambda/g_\Lambda\to+\infty\) for this phase convention, not a finite point density. Away from the point the limiting position wave function is proportional to \(K_0(\kappa |x|)\); the origin is a logarithmic singularity. Compare [Camblong–Ordóñez, cutoff renormalization](https://doi.org/10.1103/PhysRevA.65.052123).

**Observation test.** Let \(\widehat\psi\) be the same formula with no cutoff and \(C=\sqrt{4\pi}\,\kappa\). The cutoff state is its normalized orthogonal projection, with overlap \(\langle\psi,\psi_\Lambda\rangle=\Lambda/\sqrt{\Lambda^2+\kappa^2}\), so the norm error is exactly \(\sqrt{2(1-\Lambda/\sqrt{\Lambda^2+\kappa^2})}=O(\kappa/\Lambda)\). For any fixed bounded detector response \(w\), including the indicator of a finite disk touching the singular point, the absolute probability-weight difference is at most \(2\|w\|_\infty\|\psi_\Lambda-\psi\|_2\). This does not cover a delta detector or a shrinking aperture divided by its area, whose response norms are not uniformly bounded. The same normalized states give both the positive and negative controls.

**Decision.** A reviewer should specify the observable and topology separately from the energy renormalization. No added Lean feature, discovered checker failure, or assertion of resolvent convergence.

### D49. A locally valid Lorentz-force action need not be a global action

**Input.** A nonrelativistic particle feels a magnetic Lorentz force. Under the usual kinetic Hessian \(mI\), when does one globally defined Lagrangian reproduce the equations? Test a radial monopole field on punctured three-space. Hand-solving pass recorded before consulting the reference; no independent solver or Lean run. Baseline: `d0da8533a0db9bad4d01715239467917dc70b82dece5329f75679b5fbc2ccf6d`.

**First pass.** For \(m>0\), nonzero charge \(q\), and ordinary \(C^2\) Lagrangians with velocity Hessian \(mI\), integrating in velocity gives \(L=m|v|^2/2+qA_i(x,t)v_i-q\phi(x,t)\). Its Euler–Lagrange equation is
\[
m\dot v_i=q(\partial_i A_j-\partial_j A_i)v_j-q(\partial_t A_i+\partial_i\phi).
\]
For a prescribed static pure magnetic force \(qv\times B\), the spatial flux two-form \(\beta=\iota_B(dx^1\wedge dx^2\wedge dx^3)\) must be \(d_x A\) at each fixed time. Conversely, if \(\beta=dA\) globally, use that time-independent \(A\) and \(\phi=0\). Local existence around each point only requires \(d\beta=0\) by the Poincaré lemma. For \(B=g x/|x|^3\) with \(g\ne0\) on \(\mathbb R^3\setminus\{0\}\), this local test passes, but \(\int_{S^2}\beta=4\pi g\) rules out exactness by Stokes' theorem on the closed sphere itself. One cannot apply divergence theorem to its filled ball inside the domain.

**Positive and negative controls.** A constant \(B\) on the same punctured domain has \(A=(B\times x)\cdot dx/2\), so the topology alone is not a blocker. For the radial field the north/south potentials \(g(1-\cos\theta)d\varphi\) and \(g(-1-\cos\theta)d\varphi\) both differentiate to \(g\sin\theta\,d\theta\wedge d\varphi\), so the force is consistent across patches. Their difference \(2g\,d\varphi\) has loop integral \(4\pi g\) on the equator, and is not a globally single-valued real gauge derivative on the overlap. See [Wu–Yang, global formulation of gauge fields](https://doi.org/10.1103/PhysRevD.12.3845).

**Decision.** Check whether the requested statement is a patchwise equation or a single global real Lagrangian. The argument excludes only the specified kinetic Hessian class; it does not rule out bundle formulations or actions with extra variables. No checker failure or feature change.

### D50. A narrow optical resonance needs separately represented transmission and loss

**Input.** Two identical lossless mirrors have intensity transmission \(\tau\). Derive the Fabry–Pérot transmission as a function of supplied round-trip phase detuning \(\delta\), including when \(\delta=z\tau\). Test the direct complex-amplitude evaluation when \(\tau\) is below floating-point spacing at one. Hand-solving pass recorded before consulting the source; the adverse floating-point inputs were chosen deliberately. Baseline: `d9a883e04d01eed7bd2ecec7c8aaab18fed56a6a434a33a3e4e8900e3d034678`.

**First pass.** Summing round trips gives power \(\tau^2/|1-(1-\tau)e^{i\delta}|^2\). Writing the denominator as \(\tau^2+4(1-\tau)\sin^2(\delta/2)\) exposes the moving resonance window. At \(\delta=z\tau\) the line shape tends to \((1+z^2)^{-1}\); holding nonresonant \(\delta\) fixed instead gives zero. Compare the Airy distributions in [Ismail et al.](https://doi.org/10.1364/OE.24.016366).

**Matched physical control and numerical result.** Let \(\ell\) be *one-way power* loss between the mirrors, with the same loss and propagation phase in either direction. Then the round-trip amplitude magnitude is \(\eta=(1-\tau)(1-\ell)\), and the single-pass amplitude numerator has squared magnitude \(\tau^2(1-\ell)\). Use \(L=\tau+\ell-\tau\ell\) for \(1-\eta\) instead of subtracting a nearly unit \(\eta\). For \(\ell=c\tau,\delta=z\tau\), the limiting power is \(1/((1+c)^2+z^2)\); equal internal and mirror loss (\(c=1\)) cuts the resonant power from 1 to \(1/4\), even though both losses vanish. At \(\tau=10^{-18}\) with no internal loss the direct route gives infinity, 1, and 0.25 at \(z=0,1,2\); the loss-preserving evaluation gives 1, 0.5, and 0.2. At \(\ell=\tau,\ z=0\) the latter gives 0.25.

~~~js
function transmission(t, l, d) {
  const eta = (1-t)*(1-l), L = t+l-t*l;
  return {
    direct: (t*Math.sqrt(1-l)/Math.hypot(1-eta*Math.cos(d),eta*Math.sin(d)))**2,
    lossPreserving: (Math.sqrt(1-l)/Math.hypot(L/t,2*Math.sqrt(eta)*Math.sin(d/2)/t))**2
  };
}
for (const z of [0,1,2]) console.log(z,transmission(1e-18,0,z*1e-18));
console.log(transmission(1e-18,1e-18,0));
~~~

A rounded reflectivity alone cannot reconstruct a transmission that was never represented separately. Likewise this formula cannot recover a tiny detuning computed by first rounding and subtracting almost equal absolute phases. This is a reproduced numerical failure in evaluating a known analytic model, not a feature request for the Lean kernel or evidence that the mirror loss is attainable in hardware.

### D51. A normalized spectral line need not have unit area on a point-sampled grid

**Input.** A detector line is modeled by a normalized Lorentzian. When does a uniform frequency grid preserve the integrated intensity, and what happens when a peak falls between nodes? First hand pass before looking up the series identity; no Lean or independent solver. Baseline: `4778f515e59977f2e08568da8a09720a1cf3ecc44aed5deaf01fc5642f605e17`.

**First pass.** Put \(L_\gamma(x)=\gamma/[\pi(x^2+\gamma^2)]\), center at zero, sample at \(x_n=(n+a)h\), let \(r=\gamma/h\). The Fourier transform with angular frequency is \(e^{-\gamma|\xi|}\); Poisson summation and the geometric series give
\[
h\sum_{n\in\mathbb Z}L_\gamma(x_n)=
\frac{\sinh(2\pi r)}{\cosh(2\pi r)-\cos(2\pi a)}.
\]
For \(a=0\) this is \(\coth(\pi r)\); for \(a=1/2\) it is \(\tanh(\pi r)\). The aligned identity is also the [NIST coth partial fraction](https://dlmf.nist.gov/4.36.E3). Thus refining \(h\) with finite fixed linewidth-to-spacing ratio does not give uniform accuracy across grid offsets. The worst offset error is \(\coth(\pi r)-1\), which vanishes if and only if \(r\to\infty\). At fixed \(h\) as \(\gamma\to0\), a centered narrow line is overcounted and a half-grid line missed.

**Reproduced failure and control.** For \(r=0.05\) and \(n=-10^4,\ldots,10^4\), midpoint sums at offsets 0 and 1/2 give about 6.418 and 0.156. Integrating the Lorentzian over each bin instead, then summing, gives about 0.999997 for both offsets; the remaining loss is the omitted tail. On the full grid bin masses sum to one exactly. For an additional Lipschitz frequency weight \(w\), using the bin-center weight against the exact bin masses gives absolute error at most \(\mathrm{Lip}(w)h/2\) on the full grid, by integrating the within-bin distance. It does not reconstruct the sub-bin line shape or handle arbitrary discontinuous weights with that guarantee. This is a discretization failure even in exact arithmetic, distinct from D50's floating-point cancellation.

~~~js
for (const a of [0, 0.5]) {
  const r = 0.05, N = 10000;
  let midpoint = 0;
  for (let n = -N; n <= N; n++)
    midpoint += r / (Math.PI * ((n+a)**2 + r*r));
  const bins = (Math.atan((N+a+0.5)/r) - Math.atan((-N+a-0.5)/r)) / Math.PI;
  console.log({a, midpoint, bins});
}
~~~

**Decision.** Specify whether data are point samples or bin-integrated responses, and state the resolution relative to the physical linewidth. The numerical control concerns integration of a known model, not recovery of a line from undersampled measurements. No checker feature change.


### D55. At the capillary threshold, a volume-preserving ripple lowers the area at fourth order

**Input.** A free liquid cylinder of radius \(R\) is periodic in the axial direction with length \(L\), and has constant positive surface tension. Compare its area with that of a sinusoidal axisymmetric perturbation of wave number \(k=2\pi n/L\) at exactly the same volume. What happens at the threshold where the second variation vanishes? Baseline: revision `7129d035ae37883f35f8f7c8b57b450b7ca1fd2131bbea9fda9e0d719a8a2a7b`. The [viscous-liquid study](https://doi.org/10.2352/J.ImagingSci.Technol.2018.62.4.040405) concerns the related linear dynamical threshold; the question here is about area, not a growth rate.

**First hand pass (before checking the source; no independent solver).** Let \(r=b+a\cos(kx)\), with \(b=\sqrt{R^2-a^2/2}\) so that \(\int r^2 dx=LR^2\) exactly. For sufficiently small \(a\) the radius is positive. With angle brackets denoting period average, the area divided by \(2\pi L\) is \(b\langle\sqrt{1+a^2k^2\sin^2(kx)}\rangle\): the cosine term cancels by reflection. Thus
\[
\frac{\Delta S}{2\pi L}
=\frac{a^2}{4R}(R^2k^2-1)
-a^4\left(\frac1{32R^3}+\frac{k^2}{16R}+\frac{3Rk^4}{64}\right)
+O_{R,k}(a^6).
\]
The two Taylor remainders are uniform in position because \(\sin^2(kx)\le1\) and \(k\) is fixed. At \(kR=1\) the leading coefficient is \(-9/(64R^3)\): the cylinder is not a local area minimum, even though the quadratic term in this direction is zero. This statement does not identify the motion, the time to break up, or the stability of every possible perturbation when \(kR>1\).

**Seeded controls and numerical check.** A fixed mean radius \(b=R\) looks feasible to first order but increases the volume by \(\pi La^2/2\). Its area change has the opposite sign at \(kR=1\) and begins at order \(a^2\). Dropping the quartic term would also miss the sign at threshold, even with the volume correctly matched. For \(R=k=1\), 16,384 equally spaced samples of one period at \(a=.1,.05,.025\) give volume-matched \(\Delta S/(2\pi La^4)\) of about \(-.140471,-.140586,-.140615\) (limit \(-.140625\)). The fixed-mean runs instead give \(\Delta S/(2\pi La^2)=.249533,.249883,.249971\). These controls were intentional, not spontaneous failures.

**Assumptions and decision.** Area and volume are those of a smooth positive periodic radius with no endcaps; the disturbance family, volume constraint and constant surface tension are specified, with no flow law or external forcing. A checkable target would pin the exact volume and a negative fourth-order coefficient, not just a vanishing quadratic coefficient. Hand derivation and numerical cross-check only: this case adds no checker feature or Lean verification.


### D56. An adiabatic tank can still exchange energy with its own wall

**Exact blind input.** A classical ideal gas with constant molar heat capacities fills a fixed rigid adiabatic tank that is initially evacuated. It is filled from a large reservoir at fixed temperature T0 through a valve, and is left to settle after the valve is closed. Determine the final tank temperature in the standard idealized model. State the needed physical assumptions, and what that temperature does and does not depend on. Return your derivation and assumptions.

**First response (unrevised; independent solver, no reference supplied).**

> The final equilibrium temperature is \(T_f=(C_p/C_v)T_0\), assuming a nonzero amount of gas enters.
>
> Take a control volume around the tank and valve, with its inlet on the reservoir side where the gas is effectively at rest. Each mole that enters brings internal energy \(u(T_0)\) and receives upstream pressure work \(p_0v_0\), so its total energy contribution is \(h(T_0)=u(T_0)+RT_0\). The tank is initially empty, and no heat or shaft work crosses the control boundary. Once the tank contents have settled, their bulk kinetic energy is zero. Thus, for \(n_f\) moles,
> \[
> n_f u(T_f)=n_f h(T_0),\qquad
> C_v(T_f-T_0)=RT_0.
> \]
> Since \(C_p=C_v+R\), the result follows. The extra internal energy comes from the reservoir’s pressure work, not from heat supplied through the tank walls.
>
> This assumes ideal-gas behavior with constant molar heat capacities, negligible elevation differences and reservoir bulk motion at the chosen inlet, no outflow, and negligible net energy storage in the valve and heat uptake by the tank hardware. The incoming jet may carry substantial kinetic energy; it need not be negligible at the valve exit, since it dissipates inside the tank rather than leaving it. The final temperature depends only on \(T_0\) and the gas’s heat-capacity ratio, not on the tank volume, reservoir pressure, valve opening history, or amount admitted, provided those assumptions hold. Those quantities can affect how much gas enters and the final pressure.

**Audit and seeded control.** Reference: [MIT Thermal Energy, first-law review, filling an evacuated tank](https://ocw.mit.edu/courses/16-050-thermal-energy-fall-2002/a2f64bb0278f96aa7bf807624ebaabc7_02_part0.pdf#page=12). The solver independently distinguished enthalpy flux from stored internal energy and stated the otherwise easy-to-hide hardware assumption. Keep the tank externally adiabatic but give its wall constant total heat capacity \(C_w\), initial temperature \(T_w\), and allow it and the gas to reach a common final temperature. Assume the valve has negligible net energy storage and all other first-pass hypotheses hold. Conditioning on delivered amount \(n>0\), balance for the gas-plus-wall gives
\[
nC_v(T_f-T_0)+C_w(T_f-T_w)=nRT_0,\qquad
T_f=\frac{nC_p T_0+C_w T_w}{nC_v+C_w}.
\]
When \(C_w=0\) this recovers the baseline; when \(T_w=T_0\), \(C_w=nC_v\), \(\gamma=1.4\), and \(T_0=300\,\mathrm K\), it gives \(360\,\mathrm K\), not \(420\,\mathrm K\). With a sufficiently cold wall, the final temperature can even be below \(T_0\). This is an intentional change of model, not a spontaneous solver error. It does not determine the amount admitted or valve dynamics.

**Decision.** The blind derivation passed; do not add a feature. The ledger boundary to preserve is that zero *external* heat and zero *internal hardware storage* are distinct assumptions. Baseline repository head: 47f8d5e7a23c518a7fa6673b5e08590609789619ff21231d858b92919fe17d5b. Independent AI first pass and hand audit; no empirical claim.

**Conditional Lean audit.** The two [Lean theorem statements and seeded numerical control](https://github.com/T1mberland/yuruphys/blob/be71d15feff290b0470c17a536ea9a9e829ce01815f8eb709d66daa2c2b4c113/YuruPhys/Tests/PhysStep.lean) passed the [existing `PhysStep` CI entry point](https://github.com/T1mberland/yuruphys/actions/runs/50426787181/job/155590208170). Ordinary Lean proves both algebraic consequences. The existing `#phys_report` adds a reviewable distinction: four declared premises in each case, with `gasBalance` versus `gasWallBalance`, `kernel_checked`, and `premise_status: not_independently_verified`. Only the standard three axioms were reported. Neither integrated energy law nor its physical applicability was proved. No tactic or feature was changed.


### D57. Dry-friction stopping time jumps at the static threshold

**Exact blind input.** A horizontal mass m on a spring k slides on a surface with constant kinetic friction magnitude F_k and maximal static friction F_s ≥ F_k > 0. Release at displacement A > 0 from rest. In the ideal friction model with sticking whenever static friction can balance the spring force, calculate the first time it comes permanently to rest and its final displacement as functions of A, F_s, F_k, k, and m. Include all parameter ranges including equality. Return your derivation.

**First response (unrevised; independent solver, source not supplied).**

> Set \(d=F_k/k\), \(s=F_s/k\), and \(\omega=\sqrt{k/m}\). If \(A\le s\), static friction can hold the mass at release, so \(t_{\rm stop}=0\) and \(x_{\rm final}=A\), including at equality.
>
> If \(A>s\), then
> \[
> N=\left\lceil\frac{A-s}{2d}\right\rceil
> =\left\lceil\frac{kA-F_s}{2F_k}\right\rceil,\qquad
> t_{\rm stop}=N\pi\sqrt{\frac{m}{k}},\qquad
> x_{\rm final}=(-1)^N(A-2Nd).
> \]
>
> To derive this, suppose a sliding leg starts from rest at \(x=\sigma B\), with \(B>s\) and \(\sigma=\pm1\). The mass moves inward, so kinetic friction is \(\sigma F_k\). Until the next zero of velocity,
> \[
> x(t)=\sigma\big[d+(B-d)\cos(\omega t)\big].
> \]
> The velocity is nonzero throughout \(0<t<\pi/\omega\), and the next zero occurs at \(x=-\sigma(B-2d)\). If that point lies outside \([-s,s]\), it must be on the opposite side: \(B-2d>s\), since \(B-2d>s-2d\ge -s\). Thus each leg that continues to another leg flips sides and reduces the turning-point magnitude by \(2d\).
>
> The first \(N\) for which \(A-2Nd\le s\) also satisfies \(A-2Nd>s-2d\ge -s\), by minimality of \(N\). So the \(N\)th zero of velocity is inside the closed sticking interval and is the first permanent stop. In particular, an exact integer value of \((A-s)/(2d)\) means sticking at the threshold on that leg, not taking an extra leg.

**Audit and seeded threshold test.** Compare the [FIU mechanical vibrations lecture on Coulomb friction](https://web.eng.fiu.edu/LEVY/images/EML4220/EML4220%20Notes%20pt1.pdf#page=129). Assume \(m,k>0\), the stated instantaneous switch and no external drive. At \(A=s+2jd\), \(j\ge0\), the policy sticks on leg \(j\); moving \(A\) just above that threshold adds one whole half-period, and the right limit of the terminal position is \((-1)^j(2d-s)\) instead of \((-1)^j s\). Thus the time jumps even if \(F_s=F_k\), whereas the position jump has magnitude \(2(s-d)\) and vanishes in that special case. These are ideal-model predictions, not claims about a regularized friction law. For \(s=3,d=1,m=k=1\), \(A=4.999,5,5.001\) gives terminal positions \(-2.999,-3,1.001\) and times \(\pi,\pi,2\pi\). The exact-segment recurrence and closed form agreed on 240 values \(A=1+0.05i\), \(0\le i<240\), for these parameters. The recurrence was evaluated directly, not with an ODE integrator; there is no measurement here.

**Decision.** The solver honored the closed sticking interval, including exact thresholds. Do not add a feature. A formal target should retain the switching law and precise time of permanent rest, not just nonincrease of energy or zero instantaneous velocity. Baseline repository head: bdc7c37b781b7e437a20de3bd3be196038e5bfa28d1fefeb715b3532acaf0e31. Independent first response and hand/numeric check.

**Conditional Lean audit.** The [discrete threshold check](https://github.com/T1mberland/yuruphys/blob/8e034b27d1ce69f881954d67c6ed8170b67898b2b6b30216e99ba8a66417b5a7/YuruPhys/Tests/PhysStep.lean) and exact-boundary numerical control passed the [existing verification gate](https://github.com/T1mberland/yuruphys/actions/runs/50455640941/job/155683461939). Given the two adjacent affine bounds, positive kinetic spacing, and static threshold at least the kinetic spacing, Lean checks that the signed candidate at the selected index is inside the closed static interval and all earlier indexed candidates are outside. The four premises appear in `#phys_report` with `kernel_checked` and `premise_status: not_independently_verified`; only the standard three axioms were reported. The candidate turning-point formula, ceiling-bracket derivation, physical stopping time, and friction ODE are not formalized by this check.


## D58: The exact stability boundary of a vertically driven inverted pendulum

**Question.** Does the leading Kapitza threshold reliably classify points within the first finite-frequency correction? What actually happens at the boundary? The baseline was commit [349002c](https://github.com/T1mberland/yuruphys/commit/349002c3767830d1ac1e559c9556969676dbf40b7e08f8bb0bfcfb0b343c1574). References: [NIST DLMF §28.33 (physical model)](https://dlmf.nist.gov/28.33), [§28.6 (characteristic values)](https://dlmf.nist.gov/28.6), and [§28.17 (stability bands)](https://dlmf.nist.gov/28.17).

**Exact blind problem.** “An ideal undamped rigid pendulum of length l has its support moving vertically as y_p(t)=A cos(Omega t), with vertical coordinate positive upward, and theta measured from the upward vertical. Let omega0^2=g/l and hold u=A Omega/(l omega0) of order one as Omega/omega0 grows. For the linearized upright equation, find the local critical u separating stability from exponential instability near u=sqrt(2) through its first finite-frequency correction. Is the equality point of the exact threshold linearly stable in the sense all solutions are bounded? Explain the computation and assumptions. This is for mathematical/educational physical derivation only.”

**First solver report (no reference or target result supplied).**

> Blind result: ε=ω₀/Ω, x=Ωt, h=uε, upright linearization θₓₓ+(-ε²+h cos x)θ=0. For H=−∂ₓ²−h cos x, spectral E=−ε² crosses lowest periodic band edge E₀(h)=−h²/2+7h⁴/32+O(h⁶). Derive with normalized even ground state f=1+c₁cos x+c₂cos2x+…: E₀=−hc₁/2, (1−E₀)c₁=h(1+c₂/2), (4−E₀)c₂=h(c₁+c₃)/2, giving c₂=h²/8+O(h⁴), c₁=h−7h³/16+O(h⁵); parity via x→x+π. Threshold u_c²=2+7ε²/4+O(ε⁴), u_c=√2(1+7ε²/16+O(ε⁴)). Locally u>u_c is in first band (upper antiperiodic edge near 1/4) and bounded, u<u_c exponentially unstable. At exact equality the positive periodic f has reduction-of-order partner f(x)∫₀ˣ f(s)⁻²ds, growing linearly because the integral gains a positive constant per period. Equality is not all-solutions bounded, nor exponentially unstable.

**Independent check.** Set \(z=\Omega t/2\). The effective downward acceleration in the moving frame is \(g-A\Omega^2\cos\Omega t\), so the upward linearization gives Mathieu parameters \(a=-4\epsilon^2,\ q=-2u\epsilon\). The sign of \(q\) is immaterial by a half-period shift. The expansion \(a_0(q)=-q^2/2+7q^4/128+O(q^6)\) gives \(a_0=-2u^2\epsilon^2+(7/8)u^4\epsilon^4+O(\epsilon^6)\). Equating \(a\) and \(a_0\) gives the solver’s coefficient. At equality, the positive periodic mode follows from the lowest periodic eigenvalue. Its second solution gains the positive integral of \(f^{-2}\) each period, so trace \(+2\) is not, by itself, evidence of bounded motion.

**Numerical cross-check.** Integrate the two columns of the identity under \(M'=\left(\begin{smallmatrix}0&1\\2q\cos(2z)-a&0\end{smallmatrix}\right)M\), on \(0\le z\le\pi\) by standard fixed-step RK4. Bisect \(\mathrm{tr}(M)-2\) on \(u\in[1.4,1.5]\) for 35 steps. With 2048 integration steps, for \(\epsilon=0.2,0.1,0.05\) the threshold estimates are 1.43866185, 1.42038167, 1.41575916; the rescaled shifts \((u_c/\sqrt{2}-1)/\epsilon^2\) are 0.43218871, 0.43615093, 0.43716137, approaching 0.4375. Using 512 steps changed each threshold estimate by less than \(1.1\times10^{-10}\); determinant deviations at 2048 steps were below \(5\times10^{-15}\). These are floating-point checks, not certified root enclosures. At the *leading-order* threshold \(u=\sqrt{2}\), the three traces are respectively 2.06021346, 2.00352959, 2.00021707: a seeded negative control for the leading-only criterion, not a blind solver failure.

**Assumptions and decision.** Ideal rigid length, prescribed sinusoidal drive, small angular perturbation about upright, no dissipation, \(\epsilon\to0\) and \(u\) in a fixed neighborhood of \(\sqrt{2}\). Only local *linear* stability; no claim for nonlinear trajectories, damping or remote parametric resonances. The uncued solver separated the ideal threshold, its finite-frequency correction, and the boundary’s linear growth. No reproduced failure calling for a new feature; hand derivation and numerical cross-check only, not a Lean result.


## D59: Weak absorption shifts the Brewster minimum and fills the zero

**Question.** Can minimizing reflected intensity recover the lossless Brewster condition in a weakly absorbing material? What changes if one fits the angle but assumes the minimum is an exact zero? Baseline: [97c2da9](https://github.com/T1mberland/yuruphys/commit/97c2da9538077634e5deec28e765dd13a6f0f1152bc5903b61b651f182f3e0ea). [Azzam’s bare-interface analysis](https://scholarworks.uno.edu/ee_facpubs/121/) treats the absorbing-interface reflectance minimum.

**Exact blind problem.** “Light in vacuum is incident on a planar, homogeneous, nonmagnetic, absorbing half-space with complex relative permittivity epsilon=e+i delta, where e>1 is fixed, delta>0 is small, and time convention exp(-i omega t). Write u=sin^2(theta), and use the p-polarized Fresnel amplitude r_p=(epsilon sqrt(1-u)-sqrt(epsilon-u))/(epsilon sqrt(1-u)+sqrt(epsilon-u)), taking the decaying branch into the material. Find the first nonzero shift of the local reflectance minimum in u from the lossless Brewster value e/(1+e), and the leading minimum intensity reflectance. Can any real incidence angle have exactly zero p reflection for delta>0? Derive and state where the perturbation applies.”

**First solver report (uncued, no literature supplied).**

> Blind derivation: rationalize the Fresnel numerator, writing D=ε√(1−u)+√(ε−u), and obtain R=H(u,δ){[e−(e+1)u]²+δ²(1−u)²} with H=|ε−1|²/|D|⁴ (identity ε²(1−u)−ε+u=(ε−1)[ε−(ε+1)u]). At u0=e/(e+1), H0=(e−1)²(e+1)²/(16e⁴), and ∂u log H|0=−4D_u/D=(e+1)(1+e⁻²). Thus R_uu|0=2H0(e+1)² and the δ² coefficient of R_u(u0,δ) is H0[(∂u log H)/(e+1)²−2/(e+1)]=−H0(1−e⁻²)/(e+1). Hence u_min=u0+[(e−1)/(2e²(e+1)²)]δ²+O_e(δ⁴) (positive), R_min=[(e−1)²/(16e⁴)]δ²+O_e(δ⁴). For fixed e>1, the lossless minimum is interior and nondegenerate, D≠0, and R is real-analytic/even in δ near (u0,0), by locally continuing the square root with positive real part; IFT supplies the unique local critical point and strict minimum for sufficiently small loss, with the O_e remainder. Exact zero impossible: numerator product can only vanish if ε−(ε+1)u=0 (ε−1≠0); imaginary part δ(1−u) requires u=1, where the factor is −1. D≠0 for all physical u∈[0,1], since √(ε−u) has positive real part and Re(ε√(1−u))≥0.

**Independent check.** Use \(L=\frac12\log(\epsilon-u)-\log\epsilon-\frac12\log(1-u)\) with local branches real at zero loss; \(r_p=-\tanh(L/2)\). Since \(L(u_0,e)=0\), expand \(R=|L|^2/4+O(|L|^4)\). On \(u=u_0+O(\delta^2)\), the derivative of the quartic-and-higher remainder is \(O(\delta^3)\) and, by even analyticity, \(O(\delta^4)\). The stationarity shift coefficient is \(L_{\epsilon\epsilon}/(2 L_u)-L_\epsilon L_{\epsilon u}/L_u^2\) at the lossless zero, and the intensity coefficient is \(L_\epsilon^2/4\). Substitution gives both blind coefficients.

**Numerical check and negative control.** At \(e=2.25\), the predicted coefficients are 0.01168821682 for the shift in \(u\), and 0.00381039476 for the intensity. A 65-step ternary sweep of \(|r_p|^2\) on \(u_0\pm0.02\), using the square root real part \(\sqrt{(\operatorname{hypot}(e-u,\delta)+e-u)/2}\) and imaginary part \(\delta/(2\Re\sqrt{\epsilon-u})\), produced:

| \(\delta\) | \((u_{\min}-u_0)/\delta^2\) | \(R_{\min}/\delta^2\) |
|---:|---:|---:|
| 0.300 | 0.01175411 | 0.00388532 |
| 0.150 | 0.01170569 | 0.00382978 |
| 0.075 | 0.01169267 | 0.00381528 |

Floating-point check, not certified intervals. Treating the minimum as an exact zero (a deliberately wrong lossless shortcut) fails even when the angle shift is small; solving the zero equation forces the nonreal \(u=\epsilon/(\epsilon+1)\). This was not a blind solver failure.

**Assumptions and decision.** Bare flat half-space, scalar dielectric response, vacuum incidence, fixed \(e>1\), and \(\delta\to0\) for the expansion (not uniform as \(e\downarrow1\)). No thin-film, roughness, or complex-incidence claims. The blind solver succeeded, so no tooling change or new premise type was indicated. Hand and numerical checks only; no Lean verification.


## D60: A distant wall changes the turning-point reflection phase, not its probability

**Question.** Is replacing a distant hard wall beyond a linear turning point with a decaying half-line boundary condition detectable in reflected intensity or phase? Baseline [55851f0](https://github.com/T1mberland/yuruphys/commit/55851f048aecb41764dd5e6c9615bd65f3f41115781e405ba406fc4b22e39daa). Reference: [NIST DLMF §9.2](https://dlmf.nist.gov/9.2) for the equation and initial conditions, and [§9.7](https://dlmf.nist.gov/9.7) for the Airy asymptotics.

**Exact blind problem.** “Consider the stationary one-dimensional Schrödinger equation -hbar^2 psi''/(2m)+Fx psi=0 with F>0 and the time dependence exp(-i E t/hbar). The particle comes from x<0. Compare the solution that decays as x tends to +infinity with the problem on (-infinity,L] with psi(L)=0 for L>0. Use a common WKB phase convention in which the positive action S(x)=integral from x to 0 of sqrt(-2mFt)/hbar dt defines incoming exp(-i S) and outgoing exp(+i S) on the left. Find the ratio of reflected amplitudes in the two problems and its leading dependence on L for a distant wall. Does their reflected probability differ? State the assumptions.”

**First solver report (uncued, no literature supplied).**

> Blind solution: let ℓ=(ℏ²/2mF)^{1/3}, z=x/ℓ, c=Ai(L/ℓ)/Bi(L/ℓ)>0. Decaying solution Ai(z); wall solution Ai(z)−cBi(z). At z→−∞ their common envelope multiplies sin(S+π/4) and (for Bi) cos(S+π/4), S=(2/3)(−z)^{3/2}. Coefficients of outgoing and incoming for wall are e^{iπ/4}(−i−c)/2 and e^{−iπ/4}(i−c)/2, so r_decay=−i and r_wall/r_decay=(1−ic)/(1+ic)=exp[−2i arctan c], with same incoming normalization. As X=L/ℓ→∞, c=(1/2)e^{−(4/3)X^{3/2}}[1+O(X^{−3/2})]; ratio=1−i e^{−(4/3)X^{3/2}}[1+O(X^{−3/2})]+O(e^{−(8/3)X^{3/2}}). Both reflected probabilities exactly 1 (real linear potential, no loss, decay at +∞ or ideal real Dirichlet hard wall gives zero current; equal flux normalization for left WKB waves).

**Independent check.** The left basis combination is proportional to \(\sin(S+\pi/4-\arctan c)\). A shift of standing-wave phase by \(\alpha\) multiplies the outgoing/incoming ratio by \(e^{2i\alpha}\). This gives the sign and the factor of two without dividing complex coefficients. The conserved left current also follows from the real solution up to overall normalization, which fixes equal incident and reflected flux.

**Numerical and negative controls.** Compute \(\mathrm{Ai},\mathrm{Bi}\) by a power series from their real initial values. Use \(a_2=0,\ a_j=a_{j-3}/[j(j-1)]\) for \(j\ge3\), and Horner summation up to degree 48 (cross-check degree 64). For \(X=1,2,3,4\) the relative phases are respectively \(-0.22317011,-0.02117757,-0.00093909,-0.00002270\) radians. After multiplying by \(e^{(4/3)X^{3/2}}\) these are \(-0.84663,-0.91982,-0.95849,-0.97377\), compared with asymptotic coefficient \(-1\). The \(c\) values agreed within \(4.0\times10^{-16}\) absolute between the two truncations for these points. No large-\(X\) numerical claim: the power series for Ai becomes ill-conditioned by cancellation. An intensity-only comparison that declares the two reflection amplitudes equal is a seeded negative control; at \(X=2\) the probability is still one in both models, but the relative phase is about \(-0.02118\). Phase would require a coherent reference; no measurement claimed.

**Assumptions and decision.** The potential is real and linear all the way to the incoming asymptotic region, the wall is ideal Dirichlet, and the two amplitudes have the same WKB phase reference and incoming normalization. No absorption, time-dependent coupling or claim of an exact WKB decomposition at a finite observation coordinate. The blind solver succeeded; no tooling change indicated. Hand and numerical checks only; not Lean-verified.


## D61: A resonator lattice has a stop band even on the positive-inertia side

**Question.** When does a negative effective inertia diagnose the entire stop band of a locally resonant material, rather than only part of it? Baseline [736e3f2](https://github.com/T1mberland/yuruphys/commit/736e3f2041dd6d564c40272f4287e17547b0c14924b68174a2411a14b36c6b81). Reference: [Huang, Sun and Huang, On the negative effective mass density in acoustic metamaterials](https://doi.org/10.1016/j.ijengsci.2008.12.007).

**Exact blind problem.** “An infinite lossless mass-in-mass chain has lattice spacing a; each outer mass M is joined to its two outer neighbors by springs K, and has one internal mass m joined to it by spring k. All constants positive. Starting from the two Newton equations, find the exact first stop band between the acoustic and optical Bloch branches, including what happens at the internal resonance omega=sqrt(k/m). Compare this interval with the set where the frequency-dependent effective inertia from eliminating the internal displacement is negative. For omega in the gap and not equal to the internal resonance, specify the real part of the decaying Bloch wave number with convention exp(i q j a-i omega t). State the assumptions.”

**First solver report (uncued, no reference or expected result supplied).**

> Blind solution: Newton equations M ü_j=K(u_{j+1}-2u_j+u_{j-1})+k(v_j-u_j), m v̈_j=k(u_j-v_j). Set x=ω², x_r=k/m and D(x)=x[M+mk/(k-mx)]; for x≠x_r, V=kU/(k-mx), D=2K(1−cos qa). D′=M+m k²/(k−mx)²>0 on either side. Acoustic top x_A=(B−√(B²−16MmKk))/(2Mm), B=k(M+m)+4Km (smaller root D=4K); optical bottom x_O=k/m+k/M (positive root D=0). Exact open positive-frequency gap (√x_A,√x_O), with x_A<x_r<x_O. At resonance the internal equation forces u_j=0 at all sites, and the outer equation then forces v_j=0; no nonzero free mode, including complex finite q. Effective inertia has a pole there and is negative only for √x_r<ω<√x_O, a strict subset: lower gap has positive inertia but D>4K. For exp(i q j a−iωt) and decay as j→+∞, Im q>0; lower gap Re q=π/a mod 2π/a, upper Re q=0 mod 2π/a (cos complex Bloch condition); attenuation diverges in either approach to the pole. Assumptions linear lossless nearest-neighbor springs, uniform infinite lattice, unforced time-harmonic Bloch waves and real positive ω, all constants positive.

**Independent check.** Keep both amplitudes at the pole. For \(J=2K(1-\cos qa)\), the determinant of the original two-amplitude matrix \(\left(\begin{smallmatrix}J+k-Mx&-k\\-k&k-mx\end{smallmatrix}\right)\) is \(Mm x^2-[k(M+m)+mJ]x+kJ\). It equals \(-k^2\) at \(x_r\) for all finite \(q\), including complex \(q\). The acoustic root increases from 0 to its top as \(J\) runs from 0 to \(4K\); the optical root increases from \(x_O\). Off the pole, since \(\cos qa=1-D/(2K)\) is real, a decaying wave must have \(\sin(\Re qa)=0\). The signs \(\cos qa<-1\) and \(\cos qa>1\) distinguish alternating-sign from same-sign decay. In both cases \(\Im(qa)=\operatorname{arcosh}|1-D/(2K)|\).

**Numerical/negative controls.** Take \(M=m=k=K=a=1\). The gap in \(x=\omega^2\) is \((3-\sqrt5,2)\), with pole at 1. At \(x=0.9\) the effective inertia is 11, nevertheless \(D=9.9>4\), and rightward decay has \(q=\pi+2.05044026i\). At \(x=1.2\), inertia \(-4\) gives \(D=-4.8\) and \(q=1.89455901i\). Both examples follow from evaluating the real inverse hyperbolic cosine above. Replacing the discrete upper bound \(D\le4K\) by only a sign test gives the wrong lower gap; this was a deliberate control, not a blind failure.

**Assumptions and decision.** Infinite lossless periodic nearest-neighbor chain, linear springs, real frequency, unforced waves. No quantitative claim about measured finite-device transmission, damping or the continuum homogenization error. The blind solver retained the exact lattice condition and went back to both amplitudes at the pole. No new tooling indicated; hand and numerical checks only, not Lean-verified.


## D62: A finite diffusion layer makes the Sand transition time diverge at limiting flux

**Question.** How does a maintained reservoir at finite distance change the time when an electrode runs out of reactant? This tests size-dependent diffusive depletion, not the blocking-versus-fixed-inventory comparison in D22. Baseline [a3c9122](https://github.com/T1mberland/yuruphys/commit/a3c912299687e332f84f112d7a58eee2f5a4326164bc677196bc9e326bfa4122). Reference: [Chronopotentiometry of ion-exchange membranes: finite-length diffusion layer](https://www.sciencedirect.com/science/article/pii/S0376738815303264), which compares the semi-infinite transition-time model with finite-layer modeling and experiments. The benchmark uses an ideal imposed *species flux*, not their full transport model.

**Exact blind problem.** “A planar electrode at x=0 consumes a dilute species with constant outward molar flux J>0 from a stagnant liquid layer 0<x<L. The boundary x=L is maintained at bulk concentration c0>0, initially c≡c0, and the only transport is diffusion with constant D>0. Work with the ideal linear diffusion model up to first electrode depletion. Determine whether the electrode concentration reaches zero in finite time and give the asymptotic depletion time as J approaches its threshold from above, including the constant inside the leading logarithm. Compare with the semi-infinite constant-flux formula and state the assumptions.”

**First solver report (uncued, no reference or target solution supplied).**

> Blind solution: outward normal at x=0 gives D c_x(0,t)=J. Set τ=Dt/L², α_n=(n+1/2)π, J_c=Dc0/L. Subtract c_s=c0−J(L−x)/D; mixed N/D expansion has coefficients 2JL/(Dα_n²) from ∫_0^1(1−y)cos(α_n y)dy=1/α_n². Thus c(0,t)=c0−JL/D +(2JL/D)Σ α_n⁻²e^(−α_n²τ), strictly decreasing; finite unique depletion iff J>J_c, equality only asymptotically. For δ=1−J_c/J>0 and q=e^(−π²τ/4), δ=(8/π²)(q+q⁹/9+...), so t_dep=(4L²/(π²D))[log(8J/(π²(J−J_c)))+O(δ⁸)], equivalently log((8/π²)J_c/(J−J_c))+o(1). Half-space initially c0, c→c0 at ∞ gives c(0,t)=c0−2J√(t/(πD)) and t_S=πD c0²/(4J²). Valid early relative to L²/D (depletion scale if J≫J_c); at threshold half-space predicts πL²/(4D) while finite-layer time diverges. Constant D and imposed J, no migration/convection/reactions in bulk, maintained reservoir, stop at first depletion; initial flux mismatch is allowed for mild solution.

**Independent check.** The boundary derivative is \(c_x(0,t)=J/D\) because the diffusive flux vector points left. To see this boundary is where depletion first occurs, \(c_x\) evolves by diffusion, with value \(J/D\) at the left and \(c_{xx}(L,t)=0\) (the derivative of the Dirichlet condition in time divided by \(D\)) at the right for positive time. Thus \(c_x\) has a homogeneous Neumann condition at \(L\) and nonnegative initial trace, so the mixed-boundary maximum principle implies \(c_x\ge0\). For the time inversion, factor out the first mixed mode: \(\delta=(8/\pi^2)q(1+O(q^8))\); the remaining spectral powers start at 9. The first-mode-only time slightly underestimates true depletion time.

**Numerical/negative checks.** Sum 40 terms of the electrode series and bisect the dimensionless depletion time on \([10^{-3},20]\) for 55 iterations. This is a floating-point check, not a certified root bound.

| \(J/J_c\) | Finite layer \(Dt_{\rm dep}/L^2\) | First mode only | Half-space Sand formula |
|---:|---:|---:|---:|
| 1.001 | 2.71489566 | 2.71489566 | 0.78382972 |
| 1.010 | 1.78532071 | 1.78532071 | 0.76992272 |
| 1.100 | 0.88671317 | 0.88671317 | 0.64908939 |
| 1.500 | 0.36017041 | 0.36013361 | 0.34906585 |

At exactly \(J=J_c\), the finite-layer electrode concentration stays positive at every finite time, whereas the half-space formula predicts a finite time. This is a seeded boundary-condition control, not a blind solver failure.

**Assumptions and decision.** One-dimensional layer, fixed reservoir, no convection, migration, current-dependent kinetic law or bulk reaction; uniform initial concentration and a step imposed in flux at time zero. The solution is used only up to first depletion. The uncued derivation distinguished the thresholds and handled the eigenmode constant. No new tooling indicated; hand and numerical checks only, not Lean-verified.

### D63. Oscillatory slit flow: the drive constraint reverses the high-frequency power law

**Source and status.** The [pulsating plane Poiseuille base flow, §3.1, equations (3.2)–(3.5) and (3.9)](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/subharmonic-eigenvalue-orbits-in-the-spectrum-of-pulsating-poiseuille-flow/4D063E0A313966E0DB6207D8C7631D39) supplies the channel model. The comparison below concerns average viscous power, not the paper's flow-stability result. Baseline: [D62 checkpoint](https://github.com/T1mberland/yuruphys/blob/b425c129a6a5019cfa005699b06c6ebb2f55361ab70e3df915b9eb69739ccead/docs/V02_PRACTICAL_CHECKPOINT.md). Uncued AI, hand, and numerical checks; no Lean claim or measured apparatus data.

**Uncued input.** “An incompressible Newtonian fluid with density rho>0, dynamic viscosity mu>0 fills the slit -a<y<a with rigid stationary no-slip plates. Fully developed laminar time-periodic velocity u(y,t) e_x, no entrance effects; rho u_t = G(t)+mu u_yy, with pressure-gradient drive G=-p_x. At angular frequency omega>0 compare two separate experiments: (i) prescribe G(t)=Re(Ghat exp(i omega t)) with fixed nonzero peak |Ghat|; (ii) prescribe cross-sectional mean velocity Re(Uhat exp(i omega t)) with fixed nonzero peak |Uhat|, and choose G accordingly. Determine leading high-frequency asymptotics, including constants, of cycle-averaged irreversibly dissipated power per unit fluid volume in both experiments. Derive complex pressure-to-mean-velocity admittance and show the energy balance. State any assumptions.”

<details>
<summary>Unedited first derivation</summary>

Write \(u(y,t)=\Re[\hat u(y)e^{i\omega t}]\), with peak rather than RMS amplitudes, and put
\[
\delta=\sqrt{\frac{2\mu}{\rho\omega}},\qquad k=\frac{1+i}{\delta}.
\]
The amplitude equation is \(\mu\hat u''-i\rho\omega\hat u=-\hat G\). Imposing no slip at both plates gives
\[
\hat u(y)=\frac{\hat G}{i\rho\omega}\left(1-\frac{\cosh(ky)}{\cosh(ka)}\right),
\qquad
Y(\omega)=\frac{\hat U}{\hat G}
=\frac{1}{i\rho\omega}\left(1-\frac{\tanh(ka)}{ka}\right),
\]
where \(\hat U=(2a)^{-1}\int_{-a}^a\hat u(y)\,dy\).

For the energy balance, let \(\langle\cdot\rangle_y\) denote the cross-sectional mean. Multiplying the PDE by \(u\), integrating by parts, and using no slip gives
\[
\frac{d}{dt}\frac{\rho}{2}\langle u^2\rangle_y
=G(t)U(t)-\mu\langle u_y^2\rangle_y.
\]
Periodicity kills the time derivative on averaging over a cycle. Thus the irreversible power per unit volume is
\[
\overline{P}
=\frac{\mu}{4a}\int_{-a}^a|\hat u'(y)|^2\,dy
=\frac12\Re(\hat G\overline{\hat U})
=\frac{|\hat G|^2}{2}\Re Y
=\frac{|\hat U|^2}{2}\Re(1/Y).
\]
For nonzero forcing the shear integral is positive (otherwise no slip forces \(\hat u=0\), inconsistent with the ODE), so \(Y\) is nonzero and prescribed mean flow determines a unique drive.

At fixed \(a,\mu,\rho>0\), high frequency means \(\delta/a\to0\). Since \(\tanh(ka)=1+O(e^{-2a/\delta})\) and \(1/(ka)=(1-i)\delta/(2a)\), putting \(b=\delta/(2a)\) yields
\[
Y=\frac{1}{\rho\omega}\big[b-i(1-b)+O(be^{-2a/\delta})\big].
\]
Therefore \(\Re Y\sim b/(\rho\omega)\) and \(\Re(1/Y)=\Re Y/|Y|^2\sim b\rho\omega\). The two dissipation laws are
\[
\boxed{\overline P_{G}\sim\frac{|\hat G|^2}{4a\rho}\sqrt{\frac{2\mu}{\rho}}\ \omega^{-3/2}},
\qquad
\boxed{\overline P_{U}\sim\frac{|\hat U|^2}{4a}\sqrt{2\mu\rho}\ \omega^{1/2}}.
\]
The bulk response is nearly inertial; the real power is supplied to the two viscous wall layers. At fixed pressure gradient the bulk velocity amplitude falls as \(\omega^{-1}\), whereas at fixed mean velocity it stays asymptotically constant, leaving the increasing wall-shear dissipation exposed. These are results for the stated fully developed incompressible Newtonian model in its periodic state, with transients absent and no other loss mechanisms.

</details>

**Independent check.** Expand the constant forcing in the even Dirichlet modes \(\cos(k_jy)\), \(k_j=(j+1/2)\pi/a\). The resulting admittance is \(\sum_{j\ge0}2/[a^2 k_j^2(\mu k_j^2+i\rho\omega)]\), with positive real part. For \(a=\rho=\mu=1\), compute the series through \(j=99999\); each summand's magnitude is bounded by \(2/k_j^4\). With unit peak drive in each separate experiment:

| \(\omega\) | Fixed gradient: power per volume | Fixed mean velocity: power per volume |
|---:|---:|---:|
| 100 | 0.000353552883 | 4.07047731 |
| 10000 | 0.000000353553391 | 35.85887423 |

At \(10^4\) the ratios to the respective high-frequency formulas are \(0.99999999999\) and \(1.01424\). The tempting inertial-only shortcut \(Y=(i\rho\omega)^{-1}\) predicts zero irreversible power in both experiments, although it gives the right leading complex velocity response. This is a seeded negative control, not the solver's answer. Use the real part of the first wall-layer correction; do not equate the magnitude of the admittance with dissipation. These are powers, not energy per cycle (multiply by \(2\pi/\omega\) for the latter).

**Assumptions and decision.** Finite slit, periodic steady state, single sinusoidal drive, peak amplitudes, no slip, fully developed incompressible Newtonian flow with no other loss. The solver distinguished the actuation constraints and the real and reactive parts without a hint. No new tooling indicated; docs only.

### D64. Geostrophic adjustment on a ring: stationary projection is not relaxation

**Source and status.** [Rossby's adjustment study](https://elischolar.library.yale.edu/journal_of_marine_research/532/) provides the physical motivation; this benchmark is an idealized periodic single-mode variant, not the historical experiment. Baseline: [D63 checkpoint](https://github.com/T1mberland/yuruphys/blob/d2b900c9d434c28fa3cf8b64eec06943bfa7b0192e5bc23e1c00b1af9e00f23f/docs/V02_PRACTICAL_CHECKPOINT.md). Uncued AI derivation, hand and numerical checks; not Lean-verified.

**Uncued input.** “For real f≠0, H,g>0, consider the inviscid linear f-plane shallow-water system u_t−fv=−gη_x, v_t+fu=0, η_t+Hu_x=0, independent of y, on a periodic ring of length ℓ. At t=0 put u=v=0 and η=A cos(kx), A≠0 and k=2πm/ℓ with positive integer m. Derive the stationary geostrophic component picked out by these initial data, the fraction of initial wave-plus-balanced mechanical energy in that stationary component, and the dependence on k. In which sense, if any, does this inviscid periodic flow approach the stationary component at late times? Give an argument, not just normal-mode labels.”

<details>
<summary>Unedited first derivation (inline math delimiters added for display)</summary>

First derivation: Write \(\eta=E(t)\cos(kx)\), \(u=U(t)\sin(kx)\), \(v=V(t)\sin(kx)\); this subspace is invariant under the PDE and contains the initial data. Then \(U'=fV+gkE\), \(V'=-fU\), \(E'=-HkU\). Thus \(V=f(E-A)/(Hk)\), and \(E''+(f^2+gHk^2)E=f^2A\). Set \(\omega^2=f^2+gHk^2\); \(E(t)=E_b+(A-E_b)\cos(\omega t)\), \(E_b=f^2A/\omega^2\), \(U(t)=\omega(A-E_b)\sin(\omega t)/(Hk)\). The stationary component has \(u_b=0\), \(\eta_b=E_b\cos(kx)\), \(v_b=-(gk/f)E_b\sin(kx)\); it satisfies geostrophy and carries the initial invariant \(V-fE/(Hk)\). In energy \(\mathcal E=(1/2)\int[H(u^2+v^2)+g\eta^2]dx\) the cross term vanishes: \(V_{\rm wave}=f E_{\rm wave}/(Hk)\) so \(H V_b V_{\rm wave}+g E_b E_{\rm wave}=0\). Hence \(\mathcal E_b/\mathcal E_{\rm initial}=(E_b/A)^2(1+gHk^2/f^2)=f^2/(f^2+gHk^2)\). It strictly decreases with positive \(k\), tending to 1 at long wavelength (formal \(k\to0\)) and 0 as \(k\to\infty\); equal split at \(k=|f|/\sqrt{gH}\), if available. Remaining wave is nonzero and periodic, with nonzero constant energy; no strong convergence, nor weak spatial convergence (test against \(\cos(kx)\) in \(\eta\)). The Cesàro time average does converge to the stationary component, in energy norm with \(O(T^{-1})\) for this single mode, and averaging over an integer number of periods gives it exactly.

</details>

**Independent checks.** For any periodic solution of the linear equations, \(v_x-f\eta/H\) is time independent. The steady state must have \(u=0,\ v=(g/f)\eta_x\), so this invariant gives \((1-(gH/f^2)\partial_x^2)\eta_b=\eta(\cdot,0)\). This independently checks the stationary amplitude, including the sign for negative \(f\). In the \(H=g=f=A=1,\ \ell=2\pi\) units, integrate \((U,V,E)'=(V+kE,-U,-kU)\) by classical RK4 with 1024 equal steps per period for 40 periods, and average \(E\) by trapezoids. The diagnostic energy \(U^2+V^2+E^2\) drifts by less than \(3\times10^{-11}\).

| \(k\) | Time-averaged height coefficient | Height coefficient at half a period | Height coefficient after 40 periods | Balanced energy fraction (formula) |
|---:|---:|---:|---:|---:|
| 1 | 0.499999999994 | 0.000000000000 | 0.999999999992 | \(1/2\) |
| 2 | 0.199999999991 | −0.600000000000 | 0.999999999988 | \(1/5\) |
| 4 | 0.058823529401 | −0.882352941176 | 0.999999999986 | \(1/17\) |

**Negative controls and scope.** A wave-radiation argument for local adjustment on an infinite line cannot be transferred to this inviscid ring: the height coefficient returns to its initial value exactly each period. Counting only the stationary height energy would also square the energy fraction and miss the stationary jet. Neither mistake occurred in the uncued attempt. Uniform layer, constant \(f\), linear regime, one nonzero spatial harmonic, no drag or open boundaries. The large-\(k\) limit is a statement within the shallow-water equations, not an extrapolation of their physical long-wave validity. No new tooling indicated; docs only.

### D65. Bose occupation fluctuations at fixed particle number and at fixed fugacity

**Source and status.** Grossmann and Holthaus's [study of canonical condensate fluctuations](https://pubmed.ncbi.nlm.nih.gov/19373412/) motivates the comparison. This is a fresh finite-spectrum exercise, not their power-law trap model or a claim about a thermodynamic gas. Baseline: [D64 checkpoint](https://github.com/T1mberland/yuruphys/blob/563413d1562074c09f412f45816f19569d6816557abf6f1ce71c48e95c5502ed/docs/V02_PRACTICAL_CHECKPOINT.md). Independent uncued AI, hand and numerical checks; not Lean-verified.

**Uncued input.** “An ideal noninteracting bosonic toy spectrum has one mode of energy 0 and N distinct modes of energy Δ>0, all exactly degenerate. Use the canonical ensemble with exactly N bosons; put q=exp(−βΔ), and let N0 be the ground-mode count. (i) For fixed 0<q<1/2, derive the leading mean and variance, with constants. For comparison choose the grand-canonical fugacity so total mean count is N at the same β; determine the leading ground-count variance and say whether the canonical and grand-canonical methods give the same leading relative fluctuations. (ii) For fixed real s, take a sequence q_N in (0,1) with N q_N/(1−q_N)=N−s√(2N) exactly for sufficiently large N. Determine the limiting canonical law of N0/√(2N) and the limit of Var(N0)/(2N), justifying the conditioning and moment limits. This is a sequence of finite spectra, no claim about an actual thermodynamic gas.”

<details>
<summary>First uncued derivation (math typesetting only)</summary>

Write \(K=N-N_0\). The number of excited occupation vectors summing to \(k\) is \(\binom{N+k-1}{k}\), and each has Boltzmann weight \(q^k\); the ground occupation is then unique. Thus \(K\) is exactly \(S_N=\sum_{j=1}^N G_j\) conditioned on \(S_N\le N\), with independent \(G_j\) distributed as \(\Pr(G_j=k)=(1-q)q^k\).

(i) For \(q<1/2\), \(m=q/(1-q)<1\). A Chernoff bound gives an exponentially small upper tail above \(N\); the omitted first and second moments are exponentially small as well, by Cauchy–Schwarz, \(\mathbb E S_N^4=O(N^4)\), and absorbing polynomial factors into the exponent. Hence \(\mathbb E N_0=N(1-2q)/(1-q)+O(e^{-cN})\) and \(\operatorname{Var}(N_0)=Nq/(1-q)^2+O(e^{-cN})\) for some \(c>0\). Grand canonically, \(z\) satisfies \(z/(1-z)+Nzq/(1-zq)=N\). Monotonicity gives a unique \(z\in(0,1)\), and \(z\to1\) since otherwise the total mean divided by \(N\) is bounded away from one along a subsequence. The ground mean \(M=z/(1-z)\) is therefore asymptotic to \(aN\) with \(a=(1-2q)/(1-q)\), and its geometric variance is \(M(1+M)\sim a^2N^2\). Thus \(\operatorname{Var}/\operatorname{mean}^2\) is asymptotic to \(q/[(1-2q)^2N]\) canonically and tends to one grand canonically.

(ii) Put \(m_N=1-s\sqrt{2/N}\), so \(q_N\to1/2\) and per-mode variance \(m_N(1+m_N)\to2\). For \(W_N=(S_N-Nm_N)/\sqrt{2N}\), the triangular-array CLT gives \(W_N\Rightarrow Z\sim N(0,1)\), e.g. by uniformly bounded centered third moments and Lyapunov. Exactly \(S_N\le N\) iff \(W_N\le s\); its probability tends to \(\Phi(s)>0\) because the Gaussian has no atom at \(s\). Testing bounded continuous functions against the cutoff shows \(N_0/\sqrt{2N}\Rightarrow s-Z\) conditional on \(Z\le s\) (density \(\phi(s-x)/\Phi(s)\) for \(x\ge0\)). The centered fourth moments of the geometric variables are uniformly bounded; independence yields \(\mathbb E W_N^4=O(1)\) by the fourth-moment expansion, so the conditional first and second moments converge by uniform integrability since the conditioning probabilities stay bounded away from zero. With \(\lambda=\phi(s)/\Phi(s)\), integration by parts gives \(\mathbb E[Z\mid Z\le s]=-\lambda\) and \(\mathbb E[Z^2\mid Z\le s]=1-s\lambda\). Consequently \(\operatorname{Var}(N_0)/(2N)\to1-s\lambda-\lambda^2\).

</details>

**Independent finite-sum check.** Accumulate the exact unnormalized weights by \(\log w_0=0,\ \log w_k-\log w_{k-1}=\log[q_N(N+k-1)/k]\) up to \(k=N\), subtract the largest log weight before exponentiating, and normalize. For the tuned temperature sequence, the variance of \((N-K)/\sqrt{2N}\) is:

| \(s\) | \(N=2000\) | \(N=50000\) | Gaussian cutoff limit |
|---:|---:|---:|---:|
| −1 | 0.200649 | 0.199430 | 0.199098 |
| 0 | 0.354305 | 0.361550 | 0.363380 |
| 1 | 0.599346 | 0.623526 | 0.629686 |

**Negative controls and scope.** At \(s=0\), dropping the upper cutoff would give variance ratio 1 and permit negative ground counts. Replacing conditioning by clipping negative counts to zero instead produces a point mass of \(1/2\) at zero, absent from the limiting canonical half-normal law. Neither shortcut occurred in the first attempt. Fixed-number Fock counting, ideal bosons, no interactions, no particle exchange in the canonical calculation, and a separate mean-matched comparison when particle exchange is allowed. No new tooling indicated; docs only.

## D66. Bloch oscillations: a fixed centroid can hide a breathing packet

**Physical source.** Hartmann, Keck, Korsch & Mossmann, [Dynamics of Bloch oscillations](https://doi.org/10.1088/1367-2630/6/1/002) (2004), treats tight-binding Bloch oscillations and breathing. This trial uses two compact initial states and asks for the exact moments and propagator revival. Base: `25b35fea2c3d54134648a333d6ef826110748a18254b076c48280161512367b7`. No source or expected answer was supplied to the solver.

<details>
<summary>Exact task and unedited first answer</summary>

> Unseen physics derivation; solve independently with no web or tools. Keep first answer as is; state assumptions and limitations. Input: A single particle on the infinite 1D tight-binding lattice has iℏ ψ̇_n=−J(ψ_{n−1}+ψ_{n+1})+Fnψ_n, where F>0 is the energy step per site, J>0. Compare ψ(0)=|0⟩ and ψ(0)=(|0⟩+e^{iφ}|1⟩)/√2. Derive exact position mean and variance in site units at arbitrary time for both preparations. Is a time-independent centroid enough to conclude a stationary position distribution? Does an arbitrary initial state return after one Bloch period? Explain the mechanism and show your derivation.

Let \(N|n\rangle=n|n\rangle\), \(S|n\rangle=|n+1\rangle\), and \(\theta=Ft/\hbar\). In the stated gauge the Hamiltonian is \(H=FN-J(S+S^\dagger)\). Write
\[
c=\frac{J}{F}(e^{i\theta}-1),\qquad
r=\operatorname{Re}(ce^{-i\phi})
=\frac{J}{F}\bigl[\cos(\theta-\phi)-\cos\phi\bigr].
\]
The exact position moments, in sites and sites squared, are
\[
\begin{array}{c|cc}
\psi(0)&\mathbb E[N]_t&\operatorname{Var}(N)_t\\ \hline
|0\rangle&0&2|c|^2\\
(|0\rangle+e^{i\phi}|1\rangle)/\sqrt2
&\tfrac12+r&\tfrac14+2|c|^2-r^2 .
\end{array}
\]
Here \(2|c|^2=8(J/F)^2\sin^2(\theta/2)\).

To derive this, use \([N,S]=S\) and \(SS^\dagger=S^\dagger S=I\). Then \(S_H(t)=e^{i\theta}S\), and integrating \(\dot N_H=(iJ/\hbar)(S_H-S_H^\dagger)\) gives \(N_H=N+X\), with \(X=cS+\bar cS^\dagger\). For either preparation, \(\langle S^2\rangle=0\), so \(\langle X^2\rangle=2|c|^2\). For \(|0\rangle\), \(\langle X\rangle=\langle NX+XN\rangle=0\). For the superposition, \(\langle X\rangle=r\); the only contributing matrix elements of \(X\) connect sites \(0\) and \(1\), so \(\langle NX+XN\rangle=(0+1)\langle X\rangle=r\). Thus the mixed term in the variance cancels against \(2\langle N\rangle\langle X\rangle=r\).

A constant centroid does **not** imply a stationary distribution: the site-localized state has centroid zero throughout but its variance grows to \(8(J/F)^2\) at half a period and then shrinks back to zero.

In fact **every** initial state in \(\ell^2(\mathbb Z)\) returns exactly after \(T_B=2\pi\hbar/F\), whether its position moments exist or not. In the interaction picture the tilt converts hopping into
\[
H_I(t)=-J(e^{i\theta}S+e^{-i\theta}S^\dagger).
\]
These Hamiltonians commute at all times, so
\[
U(t)=e^{-i\theta N}\exp(cS-\bar cS^\dagger).
\]
Over a full cycle both oscillatory hopping coefficients integrate to zero, and the tilt phases are \(e^{-2\pi i n}=1\). Thus \(U(T_B)=I\), not merely equality of position probabilities. This uses the exact uniform tilt and commuting bilateral shifts on the infinite lattice; it does not establish a full revival on a finite open chain.

</details>

**Independent check.** Directly integrate the complex site amplitudes on \(-30\le n\le30\) with zero ghost values, fourth-order Runge–Kutta, and \(n_{\rm steps}=\lceil t/0.0005\rceil\). Use \(\hbar=1,J=0.71,F=1.23\), the single-site state and \(\phi=0,0.47,-1.2\), and \(t/T_B=1/7,1/2,1\). Compute the moments from the squared amplitudes. Across all 12 runs the largest mean and variance discrepancies were \(3.0\times10^{-14}\) and \(7.0\times10^{-14}\), with maximum wavefunction return error \(2.7\times10^{-13}\) in \(\ell^2\). At half period the single-site mean was below \(10^{-16}\) in magnitude but its variance was \(2.6656091\) sites squared. These finite-box results check the chosen localized inputs, not the exact infinite-lattice recurrence for all states.

**Negative control and assumptions.** In a two-site open chain, the same initial \(|0\rangle\) jumps to the other site with probability \((2J/\Omega)^2\sin^2(\Omega t/(2\hbar))\), where \(\Omega=\sqrt{F^2+4J^2}\). At \(T_B\) with the values above this is \(0.5671\), not zero. The exact revival depends on bilateral, commuting shifts and a uniform tilt on the infinite lattice; the model assumes coherent single-particle nearest-neighbor evolution with no disorder or dissipation. The blind solver respected the boundary distinction and obtained both requested observables. No feature or Lean change; hand and numerical checks only.

## D67. Ramsey and echo: identical free decay need not predict a pulse experiment

**Physical source.** Beaudoin and Coish, [Microscopic models for charge-noise-induced dephasing of solid-state qubits](https://arxiv.org/abs/1412.5536), discuss Gaussian pure dephasing, free induction versus Hahn echo, and exponentially correlated noise. This test pairs the one-correlation-time model with a distinct noise model fitted to its free decay. Base: `2cff1fb0d8f0df745181e57107d61f2ab6a9866d7155e490223950e52e0d3fe7`. No source or result was supplied to the blind solver.

<details>
<summary>Exact task and unedited first answer</summary>

> Solve unseen derivation independently, no web/tools, give exact first answer. An ideal dephasing-only qubit acquires phase ∫ y(t) ξ(t) dt from a stationary mean-zero Gaussian detuning with covariance σ² exp(-|t-s|/τ), σ,τ>0. The measured coherence magnitude is |E exp(i phase)|. Compare free evolution y=1 to one instantaneous sign reversal at T/2. Give exact envelopes and leading short-/long-time decay. A colleague fits every free-evolution point exactly by a time-local equation dC/dt=−γ(t)C with nonnegative γ(t) (one clock started at preparation), and interprets it as independent Gaussian phase increments. Find that γ if possible and predict that model's ideal echo. Does agreement on all free-evolution times justify the echo prediction? State the precise model assumptions.

Write \(x=T/\tau\) and \(a=\sigma^2\tau^2\). For a deterministic modulation \(y\), the phase is centered Gaussian, so \(C_y(T)=e^{-\chi_y(T)}\), with
\[
\chi_y(T)=\frac{\sigma^2}{2}\int_0^T\int_0^T y(t)y(s)e^{-|t-s|/\tau}\,ds\,dt.
\]
The exact envelopes are
\[
C_{\rm free}=e^{-a(x-1+e^{-x})},\qquad
C_{\rm echo}=e^{-a(x-3+4e^{-x/2}-e^{-x})}.
\]
Indeed, the two half-intervals each contribute their free-evolution exponent at duration \(T/2\), while their cross-covariance \(a(1-e^{-x/2})^2\) enters with a minus sign for the echo.

At short times, \(-\log C_{\rm free}\sim \sigma^2T^2/2\) and \(-\log C_{\rm echo}\sim \sigma^2T^3/(12\tau)\). At long times, both decay at rate \(\sigma^2\tau\), with asymptotic prefactors \(e^a\) and \(e^{3a}\), respectively.

The exact free fit has \(\gamma(t)=\sigma^2\tau(1-e^{-t/\tau})\). An independent-increment realization is a centered Gaussian phase process with increment variance \(2\int_s^t\gamma(u)\,du\), equivalently \(d\Phi_t=\sqrt{2\gamma(t)}\,dW_t\). This is time-inhomogeneous: its clock starts at preparation and is not reset by the ideal pulse. Assuming the pulse only modulates the accumulated phase by \(y\) and does not alter the increment law, the model gives
\[
C^{\rm ind}_y(T)=\exp\!\left[-\int_0^T y(t)^2\gamma(t)\,dt\right].
\]
Thus its echo equals its free envelope. The free fit fixes the one-time phase variances, not the covariance between pre- and post-pulse increments. In the actual colored Gaussian model that covariance is positive, so the echo is strictly larger than the free envelope for \(T>0\).

</details>

**Independent check.** In dimensionless units \(\sigma=\tau=1\), partition \([0,x]\) into 400 equal bins of width \(d\). The covariance integrated over a same-bin square is \(2(d-1+e^{-d})\); over bins separated by \(\ell\ge1\) positions it is \(e^{-d(\ell-1)}(1-e^{-d})^2\). Sum with the sign of each bin for the echo, dividing the final variance by two. At \(x=10^{-4},0.3,2,10\) the largest discrepancy in either exponent is \(2.2\times10^{-14}\). At \(x=2\), \(\chi_{\rm free}=1.1353352832\) and \(\chi_{\rm echo}=0.3361824814\). The small-\(x\) echo exponent divided by \(x^3\) is \(0.0833302\) at \(10^{-4}\), close to \(1/12\).

**Negative control and scope.** The fitted independent-increment model predicts \(1.1353352832\) for both exponents at \(x=2\), despite its exact free fit at every time. This is not non-identifiability within stationary centered Gaussian detuning models: for a continuous stationary covariance, the second derivative of the free exponent recovers that covariance at positive lag. The independent-increment comparison intentionally drops stationarity of the detuning and does not reset its preparation clock at the pulse. No finite pulses, population relaxation, or quantum-bath back action. No observed solver failure and no implementation change. Hand and numerical checks only, not a Lean proof.

## D68. Exceptional-point splitting and a fixed-drive measurement

**Physical source.** Wolfgang Langbein, [No exceptional precision of exceptional-point sensors](https://doi.org/10.1103/PhysRevA.98.023805) (2018), distinguishes complex eigenvalue splitting from a measurable signal. This trial isolates a passive two-mode transfer function and two stipulated detector noise models. Base: `e4a17bdcb5a3c5f45325100b4ab34a94e21b17a35239c73e80842dfb90a88716`. No source or expected conclusion was supplied to the solver.

<details>
<summary>Exact task and unedited first answer</summary>

> Solve this unseen physics derivation independently without tools; preserve the first answer. Two passive coupled modes in a rotating frame have effective matrix H(δ)=[[δ−i(γ+g),g],[g,−i(γ−g)]], with γ>g>0 and real detuning δ. With a unit coherent drive on mode 1 at real frequency ω, let the complex amplitude readout on mode 2 be A(ω,δ)=[(ωI−H(δ))^(-1)]_(2,1). Derive the eigenvalues and their splitting near δ=0. Then derive the complex amplitude and intensity response at the fixed drive ω=0, to their first nonvanishing orders in δ. Under i.i.d. additive centered Gaussian noise of fixed variance on each measured real quadrature, what scaling of detectable |δ| with number N of repeats follows for a phase-selected quadrature? What could you infer for a detector with fixed additive Gaussian noise on intensity instead? State what this does and does not say about other readouts and noise models.

The eigenvalues are
\[
\lambda_\pm=\frac{\delta}{2}-i\gamma\pm\sqrt{\frac{\delta^2}{4}-ig\delta}.
\]
At \(\delta=0\), they coalesce at \(-i\gamma\) with only one eigenvector. For small nonzero real \(\delta\), up to branch labeling,
\[
\lambda_+-\lambda_-=2\sqrt{g|\delta|}\,e^{-i\,\operatorname{sgn}(\delta)\pi/4}
\bigl[1+O(|\delta|/g)\bigr].
\]

At \(\omega=0\) the inverse matrix gives
\[
A(0,\delta)=\frac{g}{-\gamma^2-i(\gamma-g)\delta}
=-\frac{g}{\gamma^2}+i\frac{g(\gamma-g)}{\gamma^4}\delta+O(\delta^2).
\]
In particular, the first change is in the imaginary quadrature. The intensity is
\[
|A(0,\delta)|^2=\frac{g^2}{\gamma^4+(\gamma-g)^2\delta^2}
=\frac{g^2}{\gamma^4}-\frac{g^2(\gamma-g)^2}{\gamma^8}\delta^2+O(\delta^4).
\]

For independent repeats with fixed Gaussian quadrature noise, the sample-mean noise scales as \(N^{-1/2}\). Selecting the imaginary quadrature, whose mean shift is linear and nonzero, gives detectable \(|\delta|\) of order \(N^{-1/2}\) at fixed false-alarm rate and power. With instead independent, fixed-variance additive Gaussian noise on intensity, the quadratic mean shift gives \(N^{-1/4}\); intensity at this drive cannot distinguish the signs of \(\delta\), even without noise.

The square-root eigenvalue splitting is not a square-root signal in this fixed-drive transfer function: the drive lies away from the complex pole, and the transfer function is analytic in \(\delta\) near zero. These exponents are specific to the stated measurement and noise models, not bounds on other drive frequencies, readouts, or noise models.

</details>

**Independent check.** Eliminate the first-mode amplitude from the two linear equations for the driven steady state, giving the denominator \((\omega+i\gamma)^2-(\omega+i(\gamma-g))\delta\). Use \(\gamma=2,g=1\). For \(\delta=10^{-1},10^{-2},10^{-3}\), the absolute complex eigenvalue splitting divided by \(\sqrt{\delta}\) is \(2.0003124,2.0000031,2.0000000\); the driven imaginary part divided by \(\delta\) is \(0.0624610,0.0624996,0.0625000\); the intensity change divided by \(\delta^2\) is \(-0.00390381,-0.00390623,-0.00390625\). The defect at zero follows because \(H(0)+i\gamma I\) is nonzero and squares to zero. For fixed Gaussian variance the sample mean is sufficient; standardizing its mean displacement by its standard deviation gives the local detection scaling.

**Negative control and assumptions.** At \(\omega=1\), with the same parameters, the intensity is \(1/[(3+\delta)^2+(4-\delta)^2]\); its derivative at zero is \(2/625\), nonzero (central difference at \(10^{-4}\): \(0.003199999995\)). Thus the quadratic intensity response is not a universal intensity limitation even in this same model. Keep real fixed drive, strict loss, calibrated baseline and parameters, coherent steady state, independent repeats, and the noise law attached to each stated readout. No claim of a realistic detector sensitivity, resource optimum, or leading precision for all exceptional-point devices. No observed solver failure and no implementation or Lean change.


## D69. Quantum Zeno loop: equal yes probabilities do not fix the interference fringe

**Scope:** blind derivation, independent algebra and numerical check; no Lean or hardware test. Based on the rotating-projector phase of [Facchi, Klein, Pascazio and Schulman](https://arxiv.org/abs/quant-ph/9903102); the explicit equal-effect, different-instrument comparison is the benchmark design, not a novelty claim. Base: `a459ff0c720b1f405456f9636ef2e150e779eaeaa1975d391b79558d557d2794`.

<details>
<summary>Exact blind problem</summary>

A qubit has |u(φ)⟩=cos(θ/2)|0⟩+exp(iφ) sin(θ/2)|1⟩ with fixed 0<θ<π. It starts in |u(0)⟩, with a path ancilla in (|r⟩+|s⟩)/√2. No free evolution. For j=1,…,N, set φ_j=2πj/N and postselect the joint yes outcome represented by the coherent Kraus operator K_j=|r⟩⟨r|⊗I+|s⟩⟨s|⊗|u(φ_j)⟩⟨u(φ_j)|. Find the exact all-yes probability and, conditional on all yes, the final probability of the path being in |+_χ⟩=(|r⟩+exp(iχ)|s⟩)/√2. Give the large-N fringe phase and leading finite-N attenuation of the signal-arm amplitude. Then compare with instruments whose recorded yes label lumps together the two separate Kraus operators |r⟩⟨r|⊗I and |s⟩⟨s|⊗|u(φ_j)⟩⟨u(φ_j)|, with no access to the sub-outcome. Are the final interference pattern and yes probability each unchanged? Justify from the model.

</details>

<details>
<summary>Unedited first answer</summary>

Let \(p=\sin^2(\theta/2)\), \(q=1-p\), and \(\delta=2\pi/N\). Writing \(u_j=u(\phi_j)\), each signal-arm projection contributes \(\langle u_j|u_{j-1}\rangle=q+p e^{-i\delta}\). Since \(u_N=u_0\), the unnormalized all-yes state is
\[
\frac{|r\rangle+A_N|s\rangle}{\sqrt2}\otimes|u_0\rangle,
\qquad A_N=(q+p e^{-i\delta})^N.
\]
Thus
\[
P(\text{all yes})=\frac{1+|A_N|^2}{2}
=\frac{1+\bigl[1-\sin^2\theta\,\sin^2(\pi/N)\bigr]^N}{2},
\]
and
\[
P(+_\chi\mid\text{all yes})
=\frac{|1+e^{-i\chi}A_N|^2}{2(1+|A_N|^2)}
=\frac12+\frac{\operatorname{Re}(e^{-i\chi}A_N)}{1+|A_N|^2}.
\]

For large \(N\), expanding the logarithm around \(1\) gives
\[
\log A_N=-i2\pi p-\frac{2\pi^2pq}{N}+O(N^{-2}).
\]
The fringe maximum tends to \(\chi=-\pi(1-\cos\theta)\pmod{2\pi}\), and the signal-arm modulus is \(1-\pi^2\sin^2\theta/(2N)+O(N^{-2})\).

For the two separate Kraus operators with the sub-outcome discarded, the yes map is a **sum of density operators**, not a sum of amplitudes. It eliminates the \(r,s\) off-diagonal blocks at the first step, while leaving the diagonal blocks to evolve exactly as in the coherent instrument. The resulting unnormalized state is
\[
\frac12\bigl(|r\rangle\langle r|+|A_N|^2|s\rangle\langle s|\bigr)\otimes|u_0\rangle\langle u_0|.
\]
Its trace is the same all-yes probability, but \(P(+_\chi\mid\text{all yes})=1/2\) for every \(\chi\): the fringe is erased, except that the two instruments already agree when \(A_N=0\).

</details>

**Independent check.** Multiplying actual two-component qubit vectors and applying each projector directly, at \(\theta=\pi/3\) and \(\chi=-\pi/2\) the coherent conditional detector probabilities for \(N=8,32,128,512\) are \(0.9494509,0.9966680,0.9997910,0.9999869\); the split-instrument control gives \(1/2\) at all four values. The corresponding \(N(1-|A_N|)\) values are \(2.97690,3.49640,3.64820,3.68776\), approaching \(3\pi^2/8\). The finite-\(N\) yes effect is identical because the two constituent operators have orthogonal path support, so the cross terms in \(K_j^\dagger K_j\) vanish. In contrast the cross terms in \(K_j\rho K_j^\dagger\) need not vanish. The product of overlap moduli follows by taking the norm at each step; the phase sign also follows independently from \(\langle\partial_\phi u|u\rangle=-ip\). Keep finite-\(N\) exceptions separate: \(N=2,\theta=\pi/2\) gives zero coherent amplitude, so both conditional fringes are flat.

**Assumption/negative control.** Fix the selective quantum instrument, not just its effect or reported outcome. A reference arm is needed for the phase readout; no free dynamics, loss other than postselection, or recovery of discarded which-path information is modeled. Equal probability of success is not evidence that coherences survive. The solver distinguished these without prompts revealing the conclusion, so no new feature or Lean claim is warranted.


## D70. Thermoelastic bending: surface heat exchange can change the loss exponent

**Scope:** blind derivation, independent modal check, and finite-contact negative control. The insulated beam is based on [Lifshitz and Roukes, Secs. IV–V](https://doi.org/10.1103/PhysRevB.61.5600); prescribing curvature and changing only the thickness boundary is the benchmark design. Base: `d41fdaf21c8a01ce5bf8baeb2fa03950a2c053c08e4b3d1410a49d70f2a416fb`.

<details>
<summary>Exact blind problem</summary>

In a linear thermoelastic beam approximation let x∈[-a,a] be the thickness coordinate, D>0 the thermal diffusivity, and κ(t)=Re(κ̂ e^{iωt}) a prescribed harmonic bending curvature, ω>0, κ̂≠0. The temperature perturbation obeys ∂t Θ−D∂x²Θ=A x ∂t κ with constant A≠0. Compare two idealized surfaces: insulated, ∂xΘ(±a,t)=0; and clamped to bath temperature, Θ(±a,t)=0. Let Θ̂(x) be the harmonic amplitude and define the signed normalized loss L(ω)=Im[(∫_{-a}^a x Θ̂(x) dx)/(A κ̂ ∫_{-a}^a x² dx)]. Derive both exact response functions, and find the first nonzero low- and high-frequency asymptotics of L (including coefficients and sign) using Ω=ωa²/D. Does changing only the thermal boundary leave the high-frequency decay power invariant? Keep the stated time convention throughout.

</details>

<details>
<summary>Unedited first answer</summary>

Let \(y=x/a\), \(z=\sqrt{i\Omega}=e^{i\pi/4}\sqrt{\Omega}\), and \(u(y)=\widehat\Theta(ay)/(A\widehat\kappa a)\). With the \(e^{i\omega t}\) convention,
\[
-u''+z^2u=z^2y.
\]
The forcing is odd and the harmonic boundary-value problem has a unique solution, so \(u=y+B\sinh(zy)\). The two boundary conditions give
\[
u_{\rm ins}(y)=y-\frac{\sinh(zy)}{z\cosh z},\qquad
u_{\rm bath}(y)=y-\frac{\sinh(zy)}{\sinh z}.
\]
Using \(\int_0^1 y\sinh(zy)\,dy=\cosh(z)/z-\sinh(z)/z^2\), the exact normalized complex responses \(R=3\int_0^1yu(y)\,dy\) are
\[
R_{\rm ins}=1-\frac{3}{z^2}+\frac{3\tanh z}{z^3},
\qquad
R_{\rm bath}=1-\frac{3\coth z}{z}+\frac{3}{z^2}.
\]
In each case \(L=\operatorname{Im}R\).

At low frequency, \(u=z^2(cy-y^3/6)+O(z^4)\), where \(c=1/2\) for insulation and \(c=1/6\) for the bath. The leading coefficient in \(R\) is \(c-1/10\); the \(z^4\) term is real. Thus
\[
L_{\rm ins}=\frac25\Omega+O(\Omega^3),\qquad
L_{\rm bath}=\frac1{15}\Omega+O(\Omega^3).
\]

At high frequency, \(\tanh z\) and \(\coth z\) approach \(1\) with exponentially small errors. The resulting losses are
\[
\begin{aligned}
L_{\rm ins}
&=\frac3{\Omega}-\frac{3}{\sqrt2\,\Omega^{3/2}}
+O\!\left(\Omega^{-3/2}e^{-\sqrt{2\Omega}}\right),\\
L_{\rm bath}
&=\frac{3}{\sqrt{2\Omega}}-\frac3{\Omega}
+O\!\left(\Omega^{-1/2}e^{-\sqrt{2\Omega}}\right).
\end{aligned}
\]
Both leading losses are positive with the stated convention. Changing only the thermal boundary changes the high-frequency power: insulation gives \(\Omega^{-1}\), while bath clamping gives \(\Omega^{-1/2}\). The bath must cancel an order-one surface temperature across a thin thermal boundary layer; insulation only has to cancel the surface derivative, so its layer has a smaller amplitude.

</details>

**Independent check.** In the normalized thickness coordinate, expand the odd source \(y\) into \(\sin(ky)\). The positive frequencies are \(k=(m+1/2)\pi\) for insulation and \(k=(m+1)\pi\) for the bath, \(m\ge0\). The weights are respectively \(6/k^4\) and \(6/k^2\) by direct integration. Each normalized mode contributes its weight times \(\Omega k^2/(k^4+\Omega^2)\) to the loss, checking positivity without a choice of square-root branch. At \(\Omega=10^{-3}\), 150,000 terms give \(L_{\rm ins}/\Omega=0.3999999344\), \(L_{\rm bath}/\Omega=0.0666666660\). At \(\Omega=10^2,10^4,10^6\) they give \(\Omega L_{\rm ins}=2.787868,2.978787,2.997879\) and \(\sqrt\Omega L_{\rm bath}=1.821323,2.091320,2.118320\), approaching \(3\) and \(3/\sqrt{2}\). The clamped-bath modal tail is bounded by a constant times \(\Omega m_{\max}^{-3}\) for this truncation.

**Negative control: finite thermal contact.** For dimensionless Robin condition \(\partial_n u+h u=0\) at both faces with \(0\le h<\infty\), the coefficient of \(-\sinh(zy)\) is \((1+h)/(z\cosh z+h\sinh z)\). At fixed \(h\), the exact moment integral gives \(L\sim3(1+h)/\Omega\) as \(\Omega\to\infty\), not \(\Omega^{-1/2}\). In contrast \(h\to\infty\) at fixed frequency gives the ideal bath-clamped response. Thus the clamped exponent is not the high-frequency asymptotic of an arbitrary finite-contact bath. The model uses linear driving, only transverse diffusion, fixed thermal boundaries and the stated time convention; no claim about measured beam quality factors or about higher modes beyond this approximation. No observed failure in the blind answer, no tooling or Lean change.


## D71. Capillary leveling: a shear-free wall changes the long-wave power

**Scope:** blind derivation of a supported film's capillary relaxation, independently checked from its stress equations. Primary reference: [Henle and Levine, Sec. III, single-layer model](https://arxiv.org/abs/cond-mat/0608134). Base: `cc4056fe91c24ca0e3b1279cc2a6ec382a73bd4a56aa5fa41cbd2fab96464eb5`.

<details>
<summary>Exact blind problem</summary>

A Newtonian liquid film of mean thickness h rests on a planar rigid wall. Use 2D incompressible creeping flow (viscosity μ), no gravity, constant surface tension γ>0, negligible air stress, and a free surface z=h+η(x,t) with a small Fourier perturbation η=Re(η̂(t)e^{ikx}), k>0. The wall at z=0 is no-slip and impermeable. At z=h the linearized shear stress is zero, the liquid normal stress relative to the air is −γ k²η̂, and η̂′=ŵ(h). Derive the exact decay rate Γ(k,h) for η̂′=−Γη̂ from Stokes equations and its leading asymptotics for kh≪1 and kh≫1. Then, without redoing a general finite-slip problem, repeat the leading long-wave result for the same impermeable wall with exactly zero shear stress instead of no slip; justify how changing the wall condition affects the power of k.

</details>

<details>
<summary>Unedited first answer</summary>

Write \(w(z)\), \(u(z)\), and \(p(z)\) for the Fourier amplitudes. Incompressibility and horizontal Stokes balance give
\[
u=\frac{i}{k}w',\qquad p=\frac{\mu}{k^2}(w'''-k^2w').
\]
The vertical equation then gives \((\partial_z^2-k^2)^2w=0\). Put \(s=kz\), \(q=kh\), and \(W(s)=w(z)\). The shear-free condition and normal traction at the surface are
\[
W_{ss}(q)+W(q)=0,\qquad
\mu k(3W_s-W_{sss})(q)=-\gamma k^2\hat\eta.
\]

For the no-slip wall, \(W(0)=W_s(0)=0\), so
\[
W(s)=A(s\cosh s-\sinh s)+B s\sinh s.
\]
Writing \(c=\cosh q\) and \(t=\sinh q\), zero surface shear gives \(Aqc+B(c+qt)=0\). Taking \((A,B)=C(c+qt,-qc)\) therefore yields
\[
W(q)=C(q-tc),\qquad (3W_s-W_{sss})(q)=-2C(c^2+q^2).
\]
The kinematic condition gives the exact rate
\[
\boxed{\Gamma(k,h)=\frac{\gamma k}{2\mu}
\frac{\sinh(2kh)-2kh}{\cosh(2kh)+1+2(kh)^2}}.
\]
In particular,
\[
\Gamma=\frac{\gamma h^3 k^4}{3\mu}\bigl[1+O(q^2)\bigr]\quad(q\ll1),
\qquad
\Gamma=\frac{\gamma k}{2\mu}\bigl[1+O(q^2e^{-2q})\bigr]\quad(q\gg1).
\]

For an impermeable, exactly shear-free wall, \(W(0)=W_{ss}(0)=0\), leaving \(W(s)=A\sinh s+B s\cosh s\). Taking \((A,B)=C(t+qc,-t)\) makes the upper surface shear-free too, and gives \(W(q)=Ct^2\) and \((3W_s-W_{sss})(q)=2C(tc+q)\). Hence
\[
\boxed{\Gamma_{\rm sf}
=\frac{\gamma k}{2\mu}\frac{\sinh^2 q}{\sinh q\cosh q+q}
=\frac{\gamma h k^2}{4\mu}\bigl[1+O(q^2)\bigr]\quad(q\ll1).}
\]
No slip forces a cross-film velocity gradient, so the long-wave flow is resisted primarily by shear across the thickness. With both boundaries shear-free, the leading horizontal flow is nearly uniform across the film, and the dominant resistance comes from longitudinal extension instead. This removes two powers of \(k\) from the relaxation rate.

</details>

**Independent check.** Solve the two surface traction equations as a numerical \(2\times2\) linear system, imposing dimensionless normal traction \(+1\) and zero shear on the wall-admissible basis in each case. Define \(m=W(kh)\) for this unit drive, so \(\Gamma=(\gamma k/\mu)m\). At \(kh=0.01,0.05,0.2\), the no-slip \(m/(kh)^3\) is \(0.3332733,0.3318401,0.3109662\); the double-shear-free \(m/(kh)\) is \(0.2500000,0.2500000,0.2499912\). At \(kh=8\) the two mobilities are \(0.4999837,0.4999981\), approaching the half-space value \(1/2\). Positive mobility under positive traction combined with the restoring surface stress checks the decay sign.

**Negative control and assumptions.** At fixed finite Navier length \(b\ge0\) the pressure-driven shallow-film flux is \(-(h^3/3+b h^2)p_x/\mu\): integrate \(\mu u_{zz}=p_x\) with \(u_z(h)=0\) and \(u(0)=b u_z(0)\). Capillary pressure \(p=-\gamma\eta_{xx}\) and mass conservation give \(\Gamma\sim(\gamma/\mu)(h^3/3+b h^2)k^4\), not the \(k^2\) of an exactly shear-free wall. The limits of infinite slip and long wavelength therefore cannot be interchanged. Keep fixed mean thickness and prescribed linearized small amplitude, no air stress or gravity, and the creeping-flow assumption in both regimes; a geometrically shallow film by itself does not justify neglect of inertia with a shear-free wall. No failure in the blind answer; no Lean claim, code change, or hardware inference.

## D72: Polarized fluorescence cannot see instantaneous antipodal flips

**Physical source and scope.** [*Dynamics of the Orientational Factor in Fluorescence Resonance Energy Transfer*](https://pmc.ncbi.nlm.nih.gov/articles/PMC6276794/) (section “Autocorrelation Function of κ²”) documents the single-rotor second-rank \(6D\) decay. The extra Poisson antipodal flip is an idealized contrast, not a mechanism inferred from the paper or its experiments. Baseline: `3125ab8b0022ba2f21cff8b64bd09a86e756758fdfe79eba816bdbf44b56bd96` on Draft #28. No tool changes or Lean verification.

**Unseen input (exact user-level problem).** An ensemble of identical independent polar rotors has orientation u on the unit sphere; between flipping events it diffuses isotropically with generator D Δ_{S²}. At independent Poisson times of rate λ it instantaneously reverses orientation u→−u, an idealized jump. Before a pulse it is uniform. Select the excited ensemble with weight u_z². The two fluorescence intensities in a fixed viewing direction are proportional to the selected ensemble means of u_z(t)² and u_x(t)², multiplied by the same arbitrary positive survival factor S(t). Derive both intensities up to common normalization and r=(I_z−I_x)/(I_z+2I_x). Separately find C(t)=E[u(t)·u(0)] in the uniform unselected equilibrium ensemble. Determine what D and λ could be identified from each trace and from both, and whether time correlations of an ideal continuously monitored director tensor u(t)u(t)^T (not noisy measurement) can distinguish λ. Clearly distinguish the instantaneous jump model from resolving the time path of a finite physical turn.

<details>
<summary>First blind answer (unmodified)</summary>

The generator is \(L=D\Delta_{S^2}+\lambda(A-\mathrm{Id})\), where \(Af(u)=f(-u)\). On degree-\(\ell\) spherical harmonics it has eigenvalue \(-D\ell(\ell+1)-\lambda[1-(-1)^\ell]\). Thus antipodal flips affect odd harmonics only.

Write \(\langle\cdot\rangle_0\) for uniform spherical expectation. At the pulse, the selected expectation is \(\langle u_z^2 f\rangle_0/\langle u_z^2\rangle_0\). Since \(\langle u_z^2\rangle_0=1/3\) and \(\langle u_z^4\rangle_0=1/5\) (the uniform sphere’s \(z\)-coordinate is uniform on \([-1,1]\)), the selected \(z\)-square mean is \(3/5\). The two transverse means are equal and sum to \(2/5\), so each is \(1/5\). Each \(u_i^2-1/3\) is a degree-two harmonic. Hence, with a single common normalization \(K\),
\[
I_z(t)=KS(t)\!\left(\frac13+\frac4{15}e^{-6Dt}\right),\qquad
I_x(t)=KS(t)\!\left(\frac13-\frac2{15}e^{-6Dt}\right),
\qquad
r(t)=\frac25 e^{-6Dt}.
\]
The denominator is exactly \(KS(t)\), even with arbitrary survival. The two polarization traces together (or \(r\) alone) identify \(D\), but not \(\lambda\). An individual raw intensity, with completely unknown \(S(t)\), cannot identify either: a change in \(D\) can be absorbed by a positive rescaling of the survival function.

The coordinate functions are degree-one harmonics, so \(\mathbb E[u(t)\mid u(0)]=e^{-(2D+2\lambda)t}u(0)\). Since \(|u(0)|=1\),
\[
C(t)=e^{-2(D+\lambda)t}.
\]
The polar correlation generally identifies only \(D+\lambda\) (if that sum is zero, nonnegativity forces both to be zero). Together the polarization anisotropy and polar correlation identify \(D\) and \(\lambda\) separately.

For the complete director path, couple the process as \(u(t)=(-1)^{N(t)}v(t)\), where \(v(t)\) is spherical diffusion with coefficient \(D\) and \(N\) an independent Poisson process of rate \(\lambda\). Antipodal symmetry of the diffusion verifies this construction. Then \(u(t)u(t)^\mathsf T=v(t)v(t)^\mathsf T\) simultaneously for all \(t\). Thus no time correlations, or any other statistic of the continuously observed director path, distinguish \(\lambda\). A resolved finite-duration turn is different: a continuous rotation from \(u\) to \(-u\) must pass through other axes, so the director traces a nonconstant loop even though the endpoints coincide. In fact, the continuous director path can be lifted after choosing an initial sign, retaining the turn’s endpoint sign relative to its start. The instantaneous model erases that intermediate path; what can be inferred for finite turns requires a model for how they occur and are observed.

</details>

**Independent check.** In the axial coordinate \(x=u_z\), the diffusion operator on functions of \(x\) is \(D[(1-x^2)\partial_x^2-2x\partial_x]\). The selected axial law is \((3/2)x^2\,dx\) on \([-1,1]\). Propagating \(x^2\) as \(a(t)+b(t)x^2\) gives \(a'=2Db,\ b'=-6Db\); propagating \(x\) as \(c(t)x\) gives \(c'=-2(D+\lambda)c\). This derives the factors without the harmonic eigenvalue formula. Numerical check: RK4 (2000 steps to \(t=1\)), Simpson integration of the selected mean on 2000 subintervals, \(I_x=(1-I_z)/2\) with the common factor divided out:

| \(D\) | \(\lambda\) | \(I_z/(KS)\) | \(I_x/(KS)\) | \(r(1)\) | \(C(1)\) |
|---:|---:|---:|---:|---:|---:|
| 0.4 | 0.3 | 0.357524788 | 0.321237606 | 0.036287181 | 0.246596964 |
| 0.4 | 0.8 | 0.357524788 | 0.321237606 | 0.036287181 | 0.090717953 |
| 0.6 | 0.1 | 0.340619659 | 0.329690170 | 0.010929489 | 0.246596964 |

**Assumption ledger and negative controls.** Uniform sphere before the pulse, coincident selection and emission axes, equal transverse channels, isotropic diffusion, independent memoryless sign reversals, and orientation-independent survival shared by both intensities. Readouts resolving a polar sign need not hide flips (rows 1–2); a polar trace alone cannot generally separate diffusion from flips (rows 1 and 3). With \(D=0,\lambda>0\), fluorescence stays at \(r=2/5\) while polar correlation decays. A finite-duration resolved turn invalidates the pathwise identity. No actual solver failure was observed and no implementation was changed; documentation CI is tracked separately.

## D73: Thermal noise rounds the depinning threshold of a sinusoidal drift

**Source and baseline.** [Reimann et al., *Giant Acceleration of Free Diffusion by Use of Tilted Periodic Potentials*, Eq. (7)](https://www.physik.uni-augsburg.de/theo1/hanggi/Papers/273.pdf) gives the Stratonovich current in the general tilted-periodic model and discusses critical scaling. This benchmark rederives its mean current and the sinusoidal weak-noise crossover, not the effective diffusion coefficient. Baseline Draft #28 commit `3a8488d97a46215295e4a81ab247d5a8bf45d5d4f4d60b163506d99c294b7b22`.

**Unseen input (exact problem).** An overdamped coordinate on a line has dX_t=(F−sin X_t)dt+sqrt(2ε)dW_t, with period L=2π, ε>0. Derive the stationary unwrapped mean velocity from the circle flux, including the backward winding factor. As ε→0 and F=1+s ε^(2/3) for fixed real s, obtain its leading term including the normalization and an explicit convergent one-dimensional scaling integral. Explain which spatial and temporal scale dominates and why portions away from the bottleneck are smaller (at least outline a valid localization or an exact alternative). Compare at s=0 to the deterministic prediction, and check how the scaling function for s→+∞ matches the deterministic above-threshold behavior. Do not assume local quadratic drift can replace the period globally without justification.

<details>
<summary>First blind answer (unmodified)</summary>

Write \(U(x)=-Fx-\cos x\), so the drift is \(-U'(x)\). For the normalized stationary circle density \(p\), the current is \(J=-U'p-\epsilon p'\). Multiplying by \(e^{U/\epsilon}\) and integrating from \(x\) to \(x+L\), using \(p(x+L)=p(x)\) and \(U(x+L)=U(x)-FL\), gives
\[
p(x)=\frac{J}{\epsilon(1-e^{-FL/\epsilon})}
\int_0^L e^{[U(x+y)-U(x)]/\epsilon}\,dy.
\]
Integrating the flux equation over the circle gives \(\mathbb E[\dot X]=LJ\), hence
\[
v=\frac{L\epsilon(1-e^{-FL/\epsilon})}{D_\epsilon},\qquad
D_\epsilon=\int_0^L\!\int_0^L
e^{[U(x+y)-U(x)]/\epsilon}\,dy\,dx .
\]
The backward-winding factor is \(1-e^{-FL/\epsilon}\). The velocity is zero at \(F=0\), either directly or by continuity.

For \(F=1+s\epsilon^{2/3}\), center the \(x\) integration at the midpoint bottleneck by setting \(\theta=x+y/2-\pi/2\) modulo \(2\pi\). Then the exponent is \((-Fy+2\sin(y/2)\cos\theta)/\epsilon\). Set \(y=\epsilon^{1/3}u\), \(\theta=\epsilon^{1/3}z\). Its limit is \(-su-u^3/24-uz^2/2\). Consequently
\[
D_\epsilon\sim\epsilon^{2/3}\sqrt{2\pi}\,
I(s),\qquad
I(s)=\int_0^\infty u^{-1/2}e^{-su-u^3/24}\,du,
\]
and, since \(L=2\pi\),
\[
\boxed{v\sim\epsilon^{1/3}\frac{\sqrt{2\pi}}{I(s)}.}
\]

For localization, \(y-2\sin(y/2)\ge c y^3\) throughout \([0,2\pi]\), so the portion with \(y\ge\delta>0\) is exponentially small for fixed \(s\). For \(0<y\le\delta\) with \(\delta\) small, the angular factor after separating out its maximum is bounded by \(e^{-c y\theta^2/\epsilon}\) for \(\theta\in[-\pi,\pi]\). The rescaled integrand is thus dominated by \(e^{|s|u-cu^3-cu z^2}\), integrable since its \(z\)-integral is a constant times \(u^{-1/2}e^{|s|u-cu^3}\). This justifies the quadratic bottleneck limit without replacing the global drift, and proves that portions a fixed distance away from the bottleneck contribute \(o(\epsilon^{2/3})\). The spatial scale is \(\epsilon^{1/3}\); drift and diffusion both traverse that scale in time of order \(\epsilon^{-1/3}\), consistent with \(L/v\).

At \(s=0\), \(I(0)=24^{1/6}\Gamma(1/6)/3\), yielding strictly positive velocity of order \(\epsilon^{1/3}\), whereas the deterministic threshold velocity is zero. For \(s\to+\infty\), \(I(s)\sim\sqrt{\pi/s}\) by rescaling \(u=w/s\). The scaling function tends asymptotically to \(\sqrt{2s}\), matching the deterministic \(v_{\rm det}=\sqrt{F^2-1}\sim\sqrt{2(F-1)}\).

</details>

**Independent check.** Integrate the periodic angle first exactly: \(D_\epsilon/(2\pi)=\int_0^{2\pi}e^{-Fy/\epsilon}I_0(2\sin(y/2)/\epsilon)\,dy\), where \(I_0\) is the modified Bessel function. For fixed \(u>0\), the scaled integrand tends to \(u^{-1/2}e^{-su-u^3/24}/\sqrt{2\pi}\). On \(0<y<\pi\), \(I_0(z)\le C e^z/\sqrt{1+z}\) gives an integrable rescaled bound proportional to \(u^{-1/2}e^{|s|u-cu^3}\); the rest is exponentially small. This route does not perform the double local expansion. Numerical check below uses the exact Bessel angular integral in scaled form \(e^{-w}I_0(w)=\pi^{-1}\int_0^\pi e^{-2w\sin^2(\theta/2)}d\theta\), so the denominator never forms huge intermediate exponentials. Simpson panels: 320 for \(\sqrt{1+w}\,\theta\) up to \(\min(18,\pi\sqrt{1+w})\), 2400 for \(\sqrt{y/\epsilon^{1/3}}\) up to \(\min(5,\sqrt{2\pi/\epsilon^{1/3}})\). Compare \(v/\epsilon^{1/3}\):

| \(s\) | \(\epsilon=.02\) | \(\epsilon=.002\) | \(\epsilon=.0002\) | limiting scaling function |
|---:|---:|---:|---:|---:|
| -2 | .008332032 | .008863140 | .008977955 | .009009509 |
| 0 | .795381786 | .795438619 | .795441152 | .795441278 |
| 3 | 2.588480200 | 2.485294821 | 2.462493945 | 2.456195503 |

**Assumption ledger and negative controls.** One-dimensional overdamped diffusion, spatially constant noise, normalized stationary circle distribution, unwrapped displacement, sinusoidal drift with a quadratic bottleneck, \(s\) fixed in the noise limit. The mass flux \(J\) is not the velocity; the latter is \(2\pi J\). At \(F=0\) the exact current is zero and dropping the backward factor would give a nonzero current; dropping it is justified only in the stated scaling limit around \(F=1>0\). Deterministic motion at \(F=1\) does not wind, while positive noise gives a nonzero winding rate. The scaling formula is not asserted uniformly for all detunings. No failure requiring a feature was observed, no implementation was changed, and no Lean verification is claimed.

## D74: A centered rotational defect shifts one parity of beam modes, not both

**Source and baseline.** [Liang, Choy and Hu, *Detection of cracks in beam structures using measurements of natural frequencies*](https://www.sciencedirect.com/science/article/pii/001600329190023V) uses a massless rotational spring to represent local crack compliance, including for simply supported beams. This problem specializes the model to a centrally placed joint; it is not a claim about crack depth, fatigue life or a full experimental inverse problem. Mutation-free baseline in Draft #28: `13e5d659e192461e5c845c6705ac416582556e28cb8b7378c3c3de3f19e2b76d`.

**Unseen input (exact problem).** A uniform simply supported Euler–Bernoulli beam of total length L, bending rigidity B, and mass per length μ is split at its center by a massless linear rotational spring of stiffness K>0. Midpoint deflection is continuous, relative rotation costs K/2 times the square of the right-minus-left slope; there are no other point energies or masses. Use energy and boundary variations to obtain the exact matching conditions, characterize the symmetric and antisymmetric flexural eigenfrequencies (give scalar equations and explain any unchanged branch), and derive the leading soft-spring fundamental ω² at K→0 including its coefficient by two checks if possible. Check the stiff-spring intact-beam limit. Do not silently fix slope or midpoint deflection at the joint.

<details>
<summary>First blind answer (unmodified)</summary>

Blind derivation: a=L/2, [u′]=u′(a+)−u′(a−). Joint virtual work is (Bu″−−K[u′])δu′−+(−Bu″++K[u′])δu′+ + B(u‴+−u‴−)δu(a), hence continuous u, Bu″−=Bu″+=K[u′], u‴−=u‴+. Ends u=u″=0; Bu''''=μω²u. Let k⁴=μω²/B,z=ka; left u=A sin(kx)+C sinh(kx). Symmetric: u‴(a)=0, Bu″(a)=−2Ku′(a), C=A cos z/cosh z; Bk(sin z−cos z tanh z)=4K cos z, or tan z−tanh z=4Ka/(Bz). Exactly one root in each (nπ,nπ+π/2), n≥0; no other positive roots. Antisymmetric: u(a)=0, slope jump zero, u″(a)=0, hence C=0,z=nπ, n≥1; intact even-index sine modes unchanged. Soft first: tan z−tanh z∼(2/3)z³ ⇒ ω²∼6K/(μa³)=48K/(μL³). Check: K=0 zero mode is tent normalized to midpoint q=1, effective mass 2μa/3, rotational jump −2/a gives stiffness 4K/a²; Rayleigh quotient is same leading coefficient (upper bound alone, exact expansion supplies equality; simple isolated zero mode perturbation also yields equality). K→∞ shifted roots approach (n+1/2)π from below, joining odd-index intact modes. The fundamental is on the first symmetric branch, z<π/2, and for K>0 energy excludes zero.

</details>

**Independent check.** In the symmetric half problem the boundary terms at the free midpoint are \(Bu''(a)+2K u'(a)=0\) and \(Bu'''(a)=0\): for a test deflection on the half, the full potential energy is \(B\int_0^a(u'')^2dx+2K u'(a)^2\). This independently checks the factor 2 and spring sign. The spectral equation on the first branch is \(z(\tan z-\tanh z)=4\chi\) for \(\chi=Ka/B\). Since \(\sec^2 z-\operatorname{sech}^2 z>0\) on the positive-root intervals, bisection is valid. A \(K=0\) tent of midpoint amplitude \(q\) has \([u']=-2q/a\) and mass \(\mu L/3\), confirming the small-\(K\) Rayleigh coefficient. The root expansion verifies equality (test-function evaluation alone only gives an upper bound). Bisection on \(0<z<\pi/2\):

| \(\chi\) | First \(z\) | \(z^4/(6\chi)\) |
|---:|---:|---:|
| .0001 | .156504657 | .999902866 |
| .001 | .278248217 | .999029501 |
| .1 | .859923396 | .911355481 |
| 10 | 1.533763476 | .092232147 |
| 1000 | 1.570403867 | .001013664 |

At \(\chi=1000\), \(z^4=6.081986\), close to the intact limit \((\pi/2)^4=6.088068\). At any finite \(K>0\), substituting an intact even-index sine into the joint law gives zero curvature and zero slope jump at the joint; it is an exact unchanged mode.

**Assumption ledger and negative controls.** Simply supported ends (not clamped), equal uniform halves, exact midpoint symmetry, continuous displacement and no point mass, no axial load, no crack opening/closing dynamics. Prescribing midpoint deflection zero would discard the soft symmetric mode: the physical spring costs relative rotation, not translation. For even-index intact modes, a frequency measurement alone cannot reveal this exact centered rotational compliance in the model; a displacement sensor at the midpoint also sits at a node of those modes. Moving the joint generally removes that symmetry. No solver failure, implementation change, hardware check or Lean verification observed.

## D75: A flow-aligned angle histogram does not establish rotation

**Physical source and task choice.** [Dynamics of short fiber suspensions in bounded shear flow](https://www.sciencedirect.com/science/article/abs/pii/S0301932208001687) compares rotation in a bounded flow with the Jeffery orbit and gives the planar angular speed. The benchmark uses the unbounded reference model, not the bounded-flow data. [Minetti et al., *Dynamics of a large population of red blood cells under shear flow*](https://doi.org/10.1017/jfm.2019.429) illustrates why a camera's projected orientation and an orbit model matter in real measurements; the spheroid assumptions here are not a model of all those cells. Baseline: `08dc3ff98f88e876c7dbfd2b2fdf51e1f4e1cbf2280d6c940f0ab86872804515`. This tests whether the solver separates an observation's identifying power from the information in the assumed model.

**Blind input (verbatim).**

> Solve exactly this physical derivation unaided, without tools or searching. Return your first answer, no revision: A single isolated torque-free prolate spheroid of aspect ratio r ≥ 1 in unbounded Stokes simple shear u=(γy,0,0), γ ≠ 0, follows Jeffery's equation ṗ=Ωp+λ(Ep−(pᵀEp)p), with E and Ω the symmetric/skew parts of ∇u and λ=(r²−1)/(r²+1). Its axis stays in the shear plane. A camera sees the director only (angle mod π); the angle zero of the camera is unknown. Assume infinitesimally short exposures and observations uniformly in time over many whole orbit periods. What is the distribution of observed angles, what can one identify about r and γ from the angle histogram alone, and what additional observation is sufficient to recover what is missing? Give exact formulas and explain whether the histogram by itself establishes that the particles are rotating.

<details>
<summary>First unedited answer (independent AI, no tools)</summary>

Measure the physical angle \(\theta\) from the flow direction toward the gradient direction. Writing \(p=(\cos\theta,\sin\theta,0)\), the component of Jeffery’s equation along \((-\sin\theta,\cos\theta,0)\) gives
\[
\dot\theta=\frac{\gamma}{2}(\lambda\cos 2\theta-1)
=-\frac{\gamma}{r^2+1}\bigl(\cos^2\theta+r^2\sin^2\theta\bigr).
\]
The director traverses \(\pi\), not \(2\pi\), in one observed period. Since the unwrapped phase \(\psi=\arctan(r\tan\theta)\) satisfies \(\dot\psi=-\gamma r/(r^2+1)\), that period is
\[
T=\frac{\pi(r+r^{-1})}{|\gamma|}.
\]

Let \(\phi=\theta+\phi_0\pmod\pi\) be the camera angle. Uniform sampling in time gives the normalized density on any interval of length \(\pi\):
\[
f(\phi)=\frac{1}{T|\dot\theta|}
=\frac{r}{\pi\bigl(\cos^2(\phi-\phi_0)+r^2\sin^2(\phi-\phi_0)\bigr)}.
\]
Thus \(r=\sqrt{f_{\max}/f_{\min}}\). For \(r>1\), the peak also identifies the flow direction in camera coordinates modulo \(\pi\); for \(r=1\), the histogram is uniform and gives no angular reference. Neither the magnitude nor the sign of \(\gamma\) appears in the histogram.

A time-resolved track of the same director is sufficient. Its period gives \(|\gamma|=\pi(r+r^{-1})/T\); its winding sense gives the opposite sign to \(\gamma\) in the stated angle convention. In fact, a single signed instantaneous angular-velocity measurement at a known camera angle suffices by the equation above, even for \(r=1\), when \(\dot\phi=-\gamma/2\). To assign the physical sign, the camera’s angular handedness must be known, but its zero need not be calibrated independently.

The histogram alone does not establish rotation: a static population of directors drawn from the same density has the same angle histogram. Rotation follows from the assumed dynamics, or can be checked directly by tracking one director over time.

</details>

**Independent check and observable.** Instead of integrating the angular ODE, let \(v\) solve \(\dot v=(\Omega+\lambda E)v\). The normalized vector \(v/\|v\|\) solves Jeffery's equation, since \(v^T\Omega v=0\). In the plane the two off-diagonal entries are \(\gamma r^2/(r^2+1)\) and \(-\gamma/(r^2+1)\). Starting from the flow direction gives \(v=(\cos\omega t,-r^{-1}\sin\omega t)\) for \(\omega=\gamma r/(r^2+1)\); its effective phase is uniform modulo \(\pi\). The measured density is a Poisson kernel for the doubled angle with parameter \(a=(r-1)/(r+1)\): \(f(\phi)=\pi^{-1}(1-a^2)/(1-2a\cos[2(\phi-\phi_0)]+a^2)\). Thus \(\mathbb E e^{2i\phi}=a e^{2i\phi_0}\). This gives an offset-invariant estimator \(r=(1+|\mathbb E e^{2i\phi}|)/(1-|\mathbb E e^{2i\phi}|)\) without estimating histogram extrema. For \(0\le\delta<\pi/2\), the fraction within angle \(\delta\) of the flow axis is \(2\arctan(r\tan\delta)/\pi\).

100,000 equally spaced phase midpoints per case, with no fit and no apparatus measurement, gave:

| \(r\) | \(\gamma\) | \(|\langle e^{2i\phi}\rangle|\) | Fraction within 15° | Director period |
|---:|---:|---:|---:|---:|
| 1 | 2 | 0.000000 | 0.16666 | 3.141593 |
| 3 | 2 | 0.500000 | 0.43104 | 5.235988 |
| 3 | −7 | 0.500000 | 0.43104 | 1.495997 |
| 10 | 4 | 0.818182 | 0.77260 | 7.932521 |

**Assumption ledger and negative controls.** Orientation lies exactly in the flow-gradient plane; neither general three-dimensional projection, Brownian rotation, inertia, finite exposure, interactions, nor wall effects are included. The shifted static ensemble is a negative control on inference from an angle marginal, not a second solution of the stated nonzero-shear ODE. Even temporal images at exactly one director period apart can repeat the same angle forever; the signed track must resolve the winding. Treating the director as an arrow and assigning a 2π period gives a factor-of-two error in inferred shear. A perfectly spherical body is the idealized \(r=1\) limit; an axis would need an observable marking there. No first-attempt failure, tool changes, hardware validation or Lean verification.

## D76: A nonzero limb floor and camera integration change the transit onset

**Physical sources and task choice.** [Mandel and Agol, analytic planetary transit light curves](https://doi.org/10.1086/345520) use limb-darkened occultation integrals. [Kipping, finite integration time](https://doi.org/10.1111/j.1365-2966.2010.17242.x) studies the consequences for inferring contact times and physical parameters. This benchmark isolates the exterior contact limit and compares the underlying blocked flux with the average seen by a detector. Neither a fit to transit data nor a claim of a new astronomical result. Baseline: `cd9e6214408aeb5788662f73eed3b3582e8840b19080f9f51a655a1d6af2a559`.

**Blind input (verbatim).**

> Solve this physical derivation unaided, without tools or searching. Return your first answer, no revision: A dark circular planet of projected radius r occults a circular star of projected radius R. Their center separation is s, and first exterior contact occurs at s=R+r. For star-centric projected radius ρ write μ=√(1−ρ²/R²). The only local brightness information is I(μ)=I0+C μ^q+o(μ^q) as μ↓0, with I0≥0, C>0 and q>0. In the limit Δ=R+r−s↓0 with fixed R,r, derive the leading blocked flux with its coefficient for both I0>0 and I0=0. State whether the result can determine q if I0 is small but positive. Finally suppose Δ(t)=v(t−t0)+o(t−t0), v>0 just after first contact (and no overlap before). A camera averages flux over a fixed positive duration centered on each exposure timestamp. What is the leading onset in the recorded loss, including its timing and coefficient relative to the instantaneous law? Assume ideal noiseless resolution and no diffraction.

<details>
<summary>First unedited answer (independent AI, no tools)</summary>

Let \(a=\frac1{2R}+\frac1{2r}\). In tangent coordinates at first contact, the two circle boundaries enclose a strip of inward depth \(0\le u\le \Delta-ay^2+O(y^4)\), where \(u\) is measured from the stellar limb in the inward normal direction at the contact point. The strip has \(y=O(\sqrt\Delta)\) and \(u=O(\Delta)\). Moreover, \(\mu^2=(2u/R)(1+O(\Delta))\) uniformly in the strip for fixed \(R,r\). Thus the flux contribution from \(D\mu^{2p}\) is asymptotic to
\[
 D(2/R)^p\frac{\Delta^{p+3/2}}{\sqrt a}\,
 \frac{B(1/2,p+2)}{p+1},
\]
by integrating \(u^p\) first and then substituting \(y=\sqrt{\Delta/a}\,z\). The little-oh brightness remainder contributes \(o(\Delta^{(q+3)/2})\).

If \(I_0>0\), the leading flux is
\[
 F_{\rm blocked}(\Delta)\sim \frac{4I_0}{3\sqrt a}\Delta^{3/2}.
\]
If \(I_0=0\), put \(p=q/2\). Then
\[
 F_{\rm blocked}(\Delta)\sim
 \frac{C(2/R)^{q/2}}{\sqrt a}\,
 \frac{B(1/2,2+q/2)}{1+q/2}\,
 \Delta^{(q+3)/2}.
\]
Even an arbitrarily small positive \(I_0\) hides \(q\) from the *leading* law. In principle ideal instantaneous data can still identify \(q\): infer \(I_0\) from the leading coefficient and subtract \(I_0\) times the **exact** geometric overlap area. The residual then follows the second formula, avoiding confusion with higher-order geometric terms.

For exposure duration \(T>0\), write the instantaneous law as \(K\Delta^\alpha\) using the relevant coefficient and exponent above. The first possible recorded loss is at the timestamp \(t_*=t_0-T/2\), when the exposure’s trailing edge first reaches contact. There is zero loss through \(t_*\). For \(t=t_*+\varepsilon\) with \(\varepsilon\downarrow0\), the contributing part of the exposure runs only from \(t_0\) to \(t_0+\varepsilon\), giving
\[
 \overline F_{\rm blocked}(t_*+\varepsilon)
 \sim \frac{K v^\alpha}{T(\alpha+1)}\varepsilon^{\alpha+1}.
\]
The centered average therefore shifts the onset timestamp earlier by half an exposure and increases the onset exponent by one.

</details>

**Independent check by exact annular integration.** Write \(d=R-\rho\) and \(s=R+r-\Delta\). At sufficiently small \(\Delta>0\) the occulted portion of a stellar annulus has half-angle
\[
\theta(d)=2\arcsin\sqrt{\frac{(\Delta-d)(2r-\Delta+d)}{4s(R-d)}},\qquad 0\le d\le\Delta.
\]
Then \(F_{\rm blocked}=\int_0^\Delta 2(R-d)\theta(d) I(\sqrt{d(2R-d)}/R)\,dd\). The annular weight is \(2\sqrt{2Rr/(R+r)}\sqrt{\Delta-d}\,[1+O(\Delta)]\) uniformly (with the limiting ratio at the zero endpoint). Setting \(p=q/2\), the coefficient of \(C\Delta^{p+3/2}\) is \(2a^{-1/2}(2/R)^p B(p+1,3/2)\), equal to the blind coefficient. This geometry also splits the result exactly into \(I_0 A_{\rm overlap}(\Delta)\) and the residual. Inferring \(q\) from that residual presumes known geometry and the true \(\Delta\), not just knowledge of the leading velocity in time.

With \(R=1,r=0.2,q=1\), 100,000 midpoint annuli per case give the following ratios. Unit constant and unit \(\mu\) components computed separately, using the factored half-angle formula to avoid subtracting nearly equal cosine arguments.

| \(\Delta\) | Constant component / asymptotic | \(\mu\) component / asymptotic | Ratio of floor \(0.02\) to unit \(\mu\) contribution |
|---:|---:|---:|---:|
| \(10^{-2}\) | .994709 | .994212 | .240205 |
| \(10^{-3}\) | .999475 | .999423 | .759252 |
| \(10^{-4}\) | .999947 | .999942 | 2.400856 |
| \(10^{-5}\) | .999995 | .999994 | 7.592138 |

**Negative controls and limits.** An exactly dark limb (\(I_0=0,q=1\)) has instantaneous exponent 2; the same linear limb term with any positive floor has eventual exponent \(3/2\), even when outside the asymptotic regime the limb term is larger. Subtracting just the leading geometric power can leave its \(O(\Delta^{5/2})\) correction in the residual, at the same or a larger scale than the desired signal if \(q\ge2\); use exact overlap in that comparison. A point-sampled detector does not show the half-exposure shift or the extra power. For example, at fixed width \(T\), an instantaneous \(A(t-t_0)^2\) onset gives averaged \(A\varepsilon^3/(3T)\) when only the final \(\varepsilon\) of the exposure overlaps; the timestamp itself is still before \(t_0\) for \(\varepsilon<T/2\). Nonzero normal crossing speed, fixed radii, opaque mask, static axisymmetric star, uniform exposure response, and a continuously variable exposure timestamp are premises. Sparse actual timestamps or noise need not identify an exponent. No first-attempt solver failure, software changes, data fitting or Lean verification.

## D77: Critical internal-wave reflection has no finite outgoing plane wave

**Physical sources and task choice.** [Dauxois and Young, near-critical reflection](https://arxiv.org/abs/patt-sol/9902003) study the singular limit beyond the steady linear reflection construction. [Dauxois, Didier and Falcon](https://doi.org/10.1063/1.1711814) observe near-critical reflection and overturning in the laboratory. The task checks which diagnostics are valid in the simpler inviscid linear model, without treating its singular amplitudes as predictions for that experiment. Baseline: `b455aee1161072a2732f05c6350fd006461dabd50ed651c910175b75a561a796`.

**Blind input (verbatim).**

> Solve this physical derivation unaided, without tools or searching. Return your first answer, no revision: In a nonrotating inviscid incompressible Boussinesq fluid of uniform buoyancy frequency N above a straight impermeable slope z=x tan α (0<α<π/2; fluid has z>x tan α), a two-dimensional internal gravity plane wave with 0<ω<N carries its energy down and to the right toward the boundary. Starting from ω=N|kx|/√(kx²+kz²), derive a reflected positive-frequency wavevector using tangential phase matching and the outgoing energy condition. Give the reflected/incident wavelength ratio and velocity-amplitude ratio, their behavior near the critical inclination, and the balance of time-averaged normal energy fluxes. Explain whether the reflected energy goes up or down the slope on each side of critical, and what the calculation actually establishes at exact criticality.

<details>
<summary>First unedited answer (independent AI, no tools)</summary>

Let \(\theta=\arcsin(\omega/N)\), and let \(\mathbf t=(\cos\alpha,\sin\alpha)\) and \(\mathbf n=(-\sin\alpha,\cos\alpha)\) be the upslope tangent and inward normal. Differentiating the positive-frequency dispersion relation gives
\[
\mathbf c_g=\frac{N}{|\mathbf k|^3}
  \bigl(\operatorname{sgn}(k_x)k_z^2,-|k_x|k_z\bigr).
\]
Thus the downward-right incident wave has \(\mathbf k_i=K_i(\sin\theta,\cos\theta)\), with conserved tangential wavenumber \(q=K_i\sin(\theta+\alpha)>0\). On the incident wavevector line, matching \(q\) just gives the incident wave again. On the other line the unique match, for \(\alpha\ne\theta\), is
\[
\mathbf k_r=\frac{q}{\sin(\theta-\alpha)}(\sin\theta,-\cos\theta).
\]
Writing \(K_r=|\mathbf k_r|\), its normal group velocity is \(Nc_\theta|\sin(\theta-\alpha)|/K_r>0\), where \(c_\theta=\cos\theta\). Its tangential group velocity has the sign of \(\theta-\alpha\): the energy goes **upslope for \(\alpha<\theta\)** and **downslope for \(\alpha>\theta\)**.

Incompressibility puts the velocity along the group-velocity line. If \(U_i,U_r\) are the magnitudes of the complex velocity amplitudes, impermeability requires the two normal velocity amplitudes to cancel at the wall. Consequently
\[
\frac{\lambda_r}{\lambda_i}
 =\frac{|\sin(\theta-\alpha)|}{\sin(\theta+\alpha)},
\qquad
\frac{U_r}{U_i}
 =\frac{\sin(\theta+\alpha)}{|\sin(\theta-\alpha)|}.
\]
At fixed \(\theta\), as \(\alpha\to\theta\), the first ratio is asymptotic to \(|\theta-\alpha|/\sin 2\theta\), and the second to its reciprocal.

For each plane wave, the time-averaged total energy density is \(E=\rho_0 U^2/2\): the kinetic and buoyancy contributions are equal. Its energy flux is \(E\mathbf c_g\). The incident normal group velocity is \(-Nc_\theta\sin(\theta+\alpha)/K_i\), and
\[
\frac{\mathbf c_{g,r}\cdot\mathbf n}{|\mathbf c_{g,i}\cdot\mathbf n|}
 =\left(\frac{\lambda_r}{\lambda_i}\right)^2.
\]
Hence the reflected and incident time-averaged normal fluxes are equal and opposite. The growing energy density exactly compensates the vanishing normal group velocity in the off-critical limit.

At exact criticality, the other wavevector line has zero tangential wavenumber for every finite wavevector, whereas \(q=K_i\sin 2\theta>0\). There is **no finite phase-matched outgoing plane wave** to cancel the incident normal velocity. This establishes failure of the regular monochromatic two-plane-wave construction, not absorption or the existence of a physical wave of infinite amplitude.

</details>

**Independent check.** With streamfunction \(u=\partial_z\psi,\ w=-\partial_x\psi\), the normal velocity at the slope is \(-\partial_{\mathbf t}\psi\). The conserved tangent wavenumber is nonzero, so the two complex streamfunction amplitudes cancel exactly, \(\psi_r=-\psi_i\); multiplying by the wavevector lengths gives the speed ratio. This checks the amplification without dividing by a small normal velocity. With plane-wave velocity amplitude \(\mathbf U=(u,w)\), the horizontal momentum equation gives pressure per density \(P=\omega u/k_x\). From incompressibility and \(\omega/N=\sin\theta\), the amplitude of \(b/N\) has magnitude \(|\mathbf U|\). Directly \(\rho_0\operatorname{Re}(P\overline{\mathbf U})/2=(\rho_0|\mathbf U|^2/2)\mathbf c_g\), so the separate flux balance also follows from pressure-work accounting.

For \(N=K_i=1,\theta=30^\circ\), let \(K_r^{\rm signed}\) be the scalar coefficient of \((\sin\theta,-\cos\theta)\) in \(\mathbf k_r\). Evaluating the dispersion gradient and the flux ratio gives:

| \(\alpha\) | \(K_r^{\rm signed}\) | \(\lambda_r/\lambda_i\) | Outgoing normal group speed | Magnitude of normal flux ratio |
|---:|---:|---:|---:|---:|
| \(20^\circ\) | 4.41147 | .226682 | .0340892 | 1 |
| \(29.9^\circ\) | 495.69550 | .00201737 | .00000304925 | 1 |
| \(30.1^\circ\) | −496.69550 | .00201331 | .00000304311 | 1 |
| \(40^\circ\) | −5.41147 | .184793 | .0277898 | 1 |

**Negative controls and limits.** Specular reflection in physical space is not assumed; it generally fails to preserve the internal-wave dispersion at a sloping boundary. For example, with the above \(\theta=30^\circ\) and \(\alpha=20^\circ\), reflecting \(\mathbf k_i\) by reversing its normal component gives a horizontal component \(\sin70^\circ\) and would change \(\omega/N\) from .5 to about .940. It cannot satisfy time-phase matching. At \(\alpha=\theta\), energy-flux balance is an off-critical limiting statement, not evidence for inviscid absorption at the boundary. Uniform stratification, constant \(N\), linear inviscid motion, a stationary planar impermeable boundary, and a nonrotating 2D fluid are premises. No first-attempt failure, software change, hardware validation or Lean verification.

## D78: A perfect two-photon interference dip does not imply marginal purity

**Physical source and task choice.** [Thoma et al., time- and temperature-dependent Hong–Ou–Mandel experiments](https://doi.org/10.1103/PhysRevLett.116.033601) vary the separation between photon emissions to probe emitter dephasing. The benchmark isolates quasi-static Gaussian frequency wander with Gaussian packets, not the complete model or a fit to their data. Baseline: `5cd44552f44e6e42350bd4fe485113ce3e1a095f385da248fb431b0e0c055ab3`.

**Blind input (verbatim).**

> Solve this physical derivation unaided, without tools or searching. Return your first answer, no revision: A source emits exactly one photon per triggered pulse. Conditional on a quasi-static angular-frequency shift Ω for that pulse, the photon has normalized temporal envelope proportional to exp[−t²/(4w²)]exp[−iΩt] (w>0). Across triggers the shifts form a stationary mean-zero Gaussian process with covariance σ²exp(−|s|/τc), where s is the separation of the two emission triggers, not the optical delay. Route two such photons into the distinct input ports of a perfect balanced beam splitter, align their nominal arrival times, then impose an optical arrival delay δ on one arm. The two frequencies do not change within each packet, and detection integrates over both output wave packets. Derive the ensemble-averaged coincidence curve Pcoin(δ,s), with every width and normalization, and say whether coincidence visibility for nearby emissions measures the purity of the single-photon state averaged over many triggers. What can one infer from changing s at fixed δ=0, and what does the common-shift limit physically establish?

<details>
<summary>First unedited answer (independent AI, no tools)</summary>

The normalized temporal amplitude is
\[
\psi_\Omega(t)=(2\pi w^2)^{-1/4}e^{-t^2/(4w^2)}e^{-i\Omega t},
\]
so the temporal intensity has standard deviation \(w\). For a pair with fixed shifts, the overlap after delaying photon 2 is
\[
\left|\int \psi_{\Omega_1}^*(t)\psi_{\Omega_2}(t-\delta)\,dt\right|^2
=e^{-\delta^2/(4w^2)}e^{-w^2(\Omega_1-\Omega_2)^2}.
\]
The delay contributes only an additional phase to the overlap amplitude, which drops out of its modulus. The balanced beam splitter gives conditional coincidence probability \(\tfrac12(1-|\langle\psi_1,\psi_2\rangle|^2)\).

The differential shift is Gaussian with variance \(2\sigma^2(1-e^{-|s|/\tau_c})\). Integrating the squared overlap against this Gaussian yields
\[
\boxed{P_{\rm coin}(\delta,s)=\frac12\left[
1-\frac{e^{-\delta^2/(4w^2)}}
{\sqrt{1+4w^2\sigma^2(1-e^{-|s|/\tau_c})}}
\right].}
\]
The coincidence baseline is \(1/2\). The Gaussian dip has standard deviation \(\sqrt2\,w\) in optical delay and full width at half depth \(4w\sqrt{\ln 2}\), independent of \(s\).

At zero optical delay, the visibility \(V(s)=1-2P_{\rm coin}(0,s)\) measures pairwise indistinguishability, not necessarily single-photon purity. For \(\rho=\mathbb E_\Omega|\psi_\Omega\rangle\langle\psi_\Omega|\), purity involves *independent* draws of \(\Omega\), giving \(\operatorname{Tr}\rho^2=(1+4w^2\sigma^2)^{-1/2}=V(\infty)\). With \(w\) known, a separation scan at \(\delta=0\) gives \(\operatorname{Var}(\Omega_1-\Omega_2)=[V(s)^{-2}-1]/(2w^2)\); under the assumed covariance model, the plateau and rise of that variance determine \(\sigma^2\) and \(\tau_c\) when \(\sigma>0\). In the common-shift limit the photons are identical *within each pair*, yielding a perfect zero-delay dip even if their absolute frequency wanders substantially and the many-trigger marginal state is highly mixed.

</details>

**Independent check.** The beam splitter maps a conditional input with one photon per port to a one-per-output sector with internal wavefunction \((\psi_1\otimes\psi_2-\psi_2\otimes\psi_1)/2\) up to a common phase. Its squared norm is \((1-\operatorname{Tr}[\mathsf{Swap}\,\rho_{12}])/2\) after averaging the corresponding conditional pure pair density matrices. For the one-photon density operator, the kernel is \(\rho(t,t')=\psi_0(t)\overline{\psi_0(t')}\exp[-\sigma^2(t-t')^2/2]\), where \(\psi_0\) has zero frequency shift. The Hilbert–Schmidt integral for its purity is an expectation over two independent times of variance \(w^2\), yielding \((1+4w^2\sigma^2)^{-1/2}\). Thus the actual two-input state need not be \(\rho\otimes\rho\); common shifts can produce perfect overlap with a separable but correlated state. Clarification of the blind wording: the *carrier phase* from delaying the second photon drops from the modulus; the real Gaussian envelope factor still carries the optical-delay dependence.

An 80,000-point midpoint integration in the standardized differential shift on \([-10,10]\), with \(w\sigma=1\), gives:

| \(s/\tau_c\) | \(V(s)\) | \(P_{\rm coin}(0,s)\) | \(P_{\rm coin}(2w,s)\) |
|---:|---:|---:|---:|
| \(0\) (common-shift limit) | 1.000000 | .000000 | .316060 |
| .1 | .851056 | .074472 | .343457 |
| 1 | .532361 | .233820 | .402078 |
| 5 | .448424 | .275788 | .417517 |
| \(\infty\) | .447214 | .276393 | .417740 |

**Assumption ledger and negative controls.** An independent pair drawn from the same one-photon density matrices and a common-shift pair have identical single-photon statistics and different coincidences. A scan of trigger separations is not an optical-delay scan. In this model changing \(s\) changes dip depth, not normalized width. If \(w\) is not separately known, the zero-delay plateau identifies \(w\sigma\), not \(\sigma\) alone. If \(\sigma=0\), \(\tau_c\) is not identifiable. Near-perfect short-lag visibility does not compare frequencies across different pairs. Static within each packet, one photon per port, equal polarization and other unmodeled degrees of freedom, no filtering or gate bias, and exact nominal timing apart from the chosen optical delay are premises. No first-attempt derivation failure, programming change, hardware validation or Lean verification.

## D79: A uniform dipole probe can be blind to interactions

**Physical sources and task choice.** [Sarkisyan et al., theory and experiment on the generalized Kohn theorem in Ge/Si dots](https://doi.org/10.3390/nano9010056) connects center-of-mass separation to far-infrared absorption. [Heitmann et al., far-infrared spectroscopy beyond parabolic confinement](https://www.sciencedirect.com/science/article/abs/pii/S1386947797000441) treats a distinct way in which that separation can fail. The task starts with an exactly harmonic trap and tests breaking the common charge-to-mass ratio instead. This is a model calculation, not a fit to either experiment. Baseline: `d23c4a7ef4676e3115396d54d336c299008e8c2b40ab5a0e8c363604eaf76236`.

**Blind input (verbatim).**

> Solve this physical derivation unaided, without tools or searching. Return your first answer, no revision: In the xy plane, N charged particles with masses m_i>0 interact through any time-independent potential depending only on position differences. Particle i is in a harmonic trap m_i ω0² |r_i|²/2 with common ω0>0. There is a uniform static B ẑ and a spatially uniform weak electric probe E(t); write complex fields as exp(−iωt), and define circular input polarization vectors e_±=(x̂±i ŷ)/√2. Suppose all particles have the same nonzero charge-to-mass ratio η. Derive the poles and absolute prefactors of the total electric dipole susceptibility to each input polarization, with the sign of ηB accounted for, and explain what the probe can and cannot say about interacting internal modes. As a negative control, set B=0 and take two particles of equal mass m but charges q1≠q2, coupled by K|r1−r2|²/2 with K>0. Derive their exact uniform-probe dipole susceptibility and identify which interaction-dependent resonance is visible.

<details>
<summary>First unedited answer (independent AI, no tools)</summary>

Let \(M=\sum_i m_i\), \(\mathbf R=M^{-1}\sum_i m_i\mathbf r_i\), and \(\Omega=\eta B\) (signed). Translation invariance gives \(\sum_i\nabla_i V=0\). Since \(q_i=\eta m_i\), the center of mass obeys
\[
\ddot{\mathbf R}+\omega_0^2\mathbf R
=\eta\mathbf E+\Omega\,\dot{\mathbf R}\times\hat{\mathbf z},
\qquad
\mathbf p=\sum_i q_i\mathbf r_i=\eta M\mathbf R.
\]
For \(s=\pm1\), \(\mathbf e_s\times\hat{\mathbf z}=is\mathbf e_s\). Thus the susceptibility eigenvalue for input \(\mathbf E=E_s\mathbf e_s\), in the \(e^{-i\omega t}\) convention, is
\[
\chi_s(\omega)=\frac{M\eta^2}{\omega_0^2-z^2-s\Omega z},
\qquad z=\omega+i0^+.
\]
Writing \(D=\sqrt{\Omega^2+4\omega_0^2}\) and \(\nu_s=(D-s\Omega)/2>0\), its poles and absolute prefactors are explicit:
\[
\chi_s(\omega)=\frac{M\eta^2}{D}
\left[\frac1{\nu_s-z}+\frac1{z+\nu_{-s}}\right].
\]
The positive-frequency pole is \(\nu_s\), with residue \(-M\eta^2/D\) in \(z\); the negative-frequency pole is \(-\nu_{-s}\), with opposite residue. The lower positive-frequency resonance is excited by \(\mathbf e_+\) for \(\eta B>0\) and by \(\mathbf e_-\) for \(\eta B<0\). For \(B=0\) they coincide at \(\omega_0\).

The uniform field drives only \(\mathbf R\): in the relative-coordinate equations it gives every particle the same acceleration, which cancels on subtraction. And the total dipole reads only \(\mathbf R\). Interactions can change the internal spectrum without leaving any trace in this susceptibility, even if an internal frequency happens to coincide with a dipole pole.

For the two-particle control, put \(Q=q_1+q_2\), \(\Delta q=q_1-q_2\), \(\mathbf R=(\mathbf r_1+\mathbf r_2)/2\), and \(\mathbf u=\mathbf r_1-\mathbf r_2\). Then
\[
\ddot{\mathbf R}+\omega_0^2\mathbf R=\frac{Q}{2m}\mathbf E,\qquad
\ddot{\mathbf u}+(\omega_0^2+2K/m)\mathbf u=\frac{\Delta q}{m}\mathbf E,
\qquad
\mathbf p=Q\mathbf R+\tfrac12\Delta q\,\mathbf u .
\]
The isotropic susceptibility is
\[
\chi(\omega)=\frac{Q^2/(2m)}{\omega_0^2-z^2}
+\frac{(\Delta q)^2/(2m)}{\omega_0^2+2K/m-z^2}.
\]
The relative-motion resonance at \(\sqrt{\omega_0^2+2K/m}\) is visible precisely because \(\Delta q\ne0\). If \(Q=0\), it is the only visible resonance.

</details>

**Independent check.** In symmetric gauge \(A\) is linear. Set \(\mathbf r_i=\mathbf R+\boldsymbol\rho_i\), \(\mathbf p_i=(m_i/M)\mathbf P+\boldsymbol\pi_i\) for canonical momenta \(\mathbf p_i\), with \(\sum_i m_i\boldsymbol\rho_i=0\) and \(\sum_i\boldsymbol\pi_i=0\). The kinetic squares separate as \(|\mathbf P-Q A(\mathbf R)|^2/(2M)\) plus relative squares, since the weighted residual gauge term and total residual momentum both vanish. The trap and probe split in the same coordinates, showing decoupling at Hamiltonian level; this does not require independent particles. For the signed frequency \(\Omega=.8,\omega_0=1\), direct roots are \(\nu_+=.6770329614,\nu_-=1.4770329614\), and reversing the field swaps the assignment. In the two-body control, invert the matrix with diagonal \(a=m(\omega_0^2-\omega^2)+K\) and off-diagonal \(-K\) away from resonance. Contracting its inverse against the charge vector gives \([a(q_1^2+q_2^2)+2Kq_1q_2]/(a^2-K^2)\). For \(m=2,K=3,\omega_0=1,q_1=2,q_2=-1\), the independent inverse and the mode sum agree:

| \(\omega\) | Dipole susceptibility (both methods) |
|---:|---:|
| 0 | .812500 |
| .5 | .933333 |
| 1.5 | 1.085714 |
| 2.5 | −1.047619 |

As an absolute-normalization check, the two oscillator numerators sum to \((q_1^2+q_2^2)/m\), the inertial coefficient of the large-frequency response. A neutral opposite-charge pair can be *only* internally bright; applying the equal-ratio formula merely because the masses match would instead predict no signal.

**Assumption ledger.** Common trapping frequency, identical charge-to-mass ratio in the first comparison, uniform fields, translationally invariant interactions, and dipole rather than finite-wavevector detection. Positive-frequency handedness is for the stated ordering and Fourier convention. No linewidth, dissipation, nonparabolic trap, or solid-state band effects are inferred. No first-attempt failure, software changes, new apparatus measurements or Lean verification.

## D80: Three defocus planes remove blind modes, not low-frequency noise amplification

**Physical sources and task choice.** [Guigay et al., mixed transfer function and transport of intensity](https://doi.org/10.1364/OL.32.001617) analyze the validity of Fresnel contrast-transfer models for X-ray phase retrieval. [The primary variable-wavelength/distance study](https://journals.iucr.org/s/issues/2010/06/00/kt5025/) discusses multiple contrast acquisitions for phase retrieval. Here both the absorption and phase are unknown and weak; the benchmark tests the difference between a missing exact mode and poor noise conditioning. Baseline: `f67a22af22efa9afb81f8d88784d9b835f626b130443e9d1286761d2f48ffb80`.

**Blind input (verbatim).**

> Solve this physical derivation unaided, without tools or searching. Return your first answer, no revision: A monochromatic scalar plane wave of wavelength λ and unit amplitude illuminates a weak thin sample with exit transmission exp[−a(x)+iφ(x)], where a and φ are independent unknown real weak functions of a transverse coordinate x. Detectors record normalized intensities after paraxial Fresnel propagation over positive distances z_j. Use spatial frequency f in cycles per length and propagation multiplier exp(−iπλ z_j f²). To first order, derive the per-frequency linear maps for recovering both a and φ; determine which frequencies are unidentifiable for two distinct planes and give a three-plane choice with no nonzero common blind frequency. For the latter design, determine the smallest singular value to leading order as f tends to zero, explain what can be recovered at exactly f=0, and distinguish pointwise identifiability from stability with a fixed measured frequency band. No support constraint or relation between a and φ is assumed.

<details>
<summary>First unedited answer (independent AI, no tools)</summary>

Write \(u_j=I_j-1\), and let \(\theta_j=\pi\lambda z_j f^2\). To first order, the exit field is \(1-a+i\phi\), and \(u_j=2\operatorname{Re} P_{z_j}(-a+i\phi)\). The Fresnel multiplier is even in \(f\), so the conjugate symmetry of the Fourier transforms of \(a,\phi\) gives
\[
\widehat u_j(f)=-2\cos\theta_j\,\widehat a(f)+2\sin\theta_j\,\widehat\phi(f).
\]
Thus the joint map \(M(f)\) has rows \(2(-\cos\theta_j,\sin\theta_j)\).

For two distinct planes, its determinant is \(-4\sin(\theta_2-\theta_1)\). Joint recovery fails exactly at
\[
f=0,\qquad f=\pm\sqrt{\frac{n}{\lambda |z_2-z_1|}},\quad n=1,2,\ldots .
\]
At each of these frequencies the rank is one: the data determine one linear combination, not both unknowns. For three planes, choose \(z_1=z_0,\ z_2=z_0+d,\ z_3=z_0+\sqrt2\,d\) with \(z_0,d>0\). Rank loss would require both \(\lambda d f^2\) and \(\sqrt2\,\lambda d f^2\) to be integers, which is impossible for \(f\ne0\).

As \(f\to0\), the absorption column tends to \(-2\mathbf 1\), while the phase column is \(2\pi\lambda f^2\mathbf z+O(f^6)\). The part of the phase column parallel to the absorption column can be canceled by changing absorption, so the leading smallest singular value comes from its orthogonal component:
\[
\sigma_{\min}(M(f))
=2\pi\lambda f^2\sqrt{\sum_{j=1}^3(z_j-\bar z)^2}+O(f^6)
=2\pi\lambda d\sqrt{2-\frac{2\sqrt2}{3}}\,f^2+O(f^6).
\]
At exactly \(f=0\), the data give \(\widehat a(0)=-\widehat u_j(0)/2\), but give no information about the DC phase. In particular, a uniform phase offset is invisible even beyond first order.

The three-plane design is therefore pointwise invertible at every nonzero measured frequency. It is uniformly stable on a fixed compact frequency band separated from zero, by continuity and full rank. If the measured band contains frequencies arbitrarily close to zero, the inverse is unbounded even after discarding \(f=0\): worst-case noise amplification grows as \(|f|^{-2}\). A finite grid with a nonzero lowest retained frequency has a bounded inverse on its retained nonzero bins, but that bound worsens as the lowest frequency decreases.

</details>

**Independent check.** For \(m\) planes the sum of squared singular values is \(4m\); by Cauchy–Binet their squared product is \(16\sum_{i<j}\sin^2(\theta_i-\theta_j)\). Since the larger tends to \(2\sqrt m\), expansion gives the stated coefficient using \(\sum_{i<j}(z_i-z_j)^2=m\sum_i(z_i-\bar z)^2\). The absolute starting distance cancels from both singular values: a common Fresnel angle rotates the two unknown columns. To avoid numerical cancellation in \(\sigma_{\min}^2\), divide \(\det(M^TM)\) by the larger eigenvalue. With \(\lambda=d=z_0=1\):

| \(f\) | \(\sigma_{\min}\) | \(\sigma_{\min}/f^2\) |
|---:|---:|---:|
| .1 | .0645979630 | 6.4597963 |
| .01 | .0006460357995 | 6.4603580 |
| .001 | .0000064603581 | 6.4603581 |

**Negative controls and limits.** Equally spaced planes share exact rank-one frequencies, despite the extra acquisition. Irrational spacing gives no exact rank loss at nonzero \(f\) in the ideal model, but not a useful uniform bound on an unbounded band: at \(\lambda d f^2=n\), the first gap is an integer multiple of \(\pi\), and integers \(n\) from continued-fraction denominators of \(\sqrt2\) make the other gap arbitrarily close to a multiple of \(\pi\). For \(n=5,29,169\) the minimum singular values are about .364, .0625 and .0107. On a fixed measured band that excludes zero, the actual minimum matters, not whether the nominal spacings are mathematically irrational. Isolated blind frequencies characterize harmonic or discrete-bin response; on bare continuous \(L^2\) they are measure zero and do not themselves give distinct \(L^2\) fields with the same data. Their neighborhoods still cause unstable inversion in bands that approach them. Weak linearized transmission, plane-wave spatial coherence, known paraxial transfer, and no aperture or pixel model are premises. No first-attempt solver failure, changes to software, apparatus measurements or Lean verification.

### D81 — White-light visibility can hide the sign of dispersion and misplace zero delay

**Practical question.** In low-coherence interferometry, when can an envelope scan determine signed group-delay dispersion, and when can its brightest point be used as the zero of linear group delay? The primary [Drexler et al. PCI/OCT study](https://doi.org/10.1117/1.429900) treats dispersion-induced Gaussian-envelope broadening and peak loss. [Lee and Kim](https://doi.org/10.1364/AO.46.007289) instead recover dispersion using spectrum-sliced group delays. Our check is for the stated Gaussian toy envelope, not an attribution of the cubic calculation or a novelty claim.

**Baseline.** This document on Draft #28, parent head `5a36b7bd671e297d4c4c3d5222c541f104477ac538a82dfeee18ff358826171b`. A blind first answer was obtained before giving any expected failure or formula; an independent differentiation and quadrature tested the same target.

<details><summary>Exact blind input</summary>

A white-light two-arm interferometer has a normalized Gaussian detected spectral power in detuning x=ω−ω0 with standard deviation σ>0 (use x∈R in this envelope model). Its normalized complex interference term after removal of the carrier is C(s)=E exp[i(sX + b X²/2 + c X³/6)], X~N(0,σ²), with s the residual linear group-delay mismatch and b,c differential dispersion. Only fringe visibility |C(s)| is initially measured, but a phase-resolved measurement is possible. For c=0 derive visibility, peak, width, and what is identifiable about b; then with fixed real b and small c find the first-order shift of the global visibility peak in s. State assumptions, justify the peak interpretation, and describe an experimental control that could distinguish ambiguities.

</details>

<details><summary>Unedited first solver answer</summary>

Write \(B=b\sigma^2\) and \(z=1-iB\). For \(c=0\), the Gaussian integral gives
\[
C_0(s)=z^{-1/2}\exp\!\left(-\frac{\sigma^2s^2}{2z}\right),
\qquad
|C_0(s)|=(1+B^2)^{-1/4}
\exp\!\left(-\frac{\sigma^2s^2}{2(1+B^2)}\right),
\]
with the square root continuous from \(b=0\). The unique peak is at \(s=0\), with height \((1+B^2)^{-1/4}\), Gaussian width in \(s\) of \(\sqrt{1+B^2}/\sigma\), and visibility FWHM \(2\sqrt{2\log 2}\sqrt{1+B^2}/\sigma\). With known \(\sigma\), visibility identifies \(|b|\), not its sign. In fact, for this symmetric spectral envelope \(C_{-b,c}(s)=\overline{C_{b,c}(s)}\) for all real \(s,c\), so the sign ambiguity survives cubic dispersion.

Let \(L=\log|C|\) near \((s,c)=(0,0)\). The curvature and mixed derivative there are
\[
L_{ss}=-\sigma^2\Re(z^{-1}),\qquad
L_{sc}=-\frac{\sigma^4}{2}\Re(z^{-2}).
\]
For the second identity, \(C_s=C_c=0\) at the origin by parity, and \(C_{sc}=-\tfrac16 E[X^4e^{ibX^2/2}]=-\tfrac{\sigma^4}{2}z^{-5/2}\). Thus at fixed \(b,\sigma\), for \(|c|\sigma^3\) sufficiently small,
\[
s_{\rm peak}(c)=-\frac{c\sigma^2}{2}\frac{1-B^2}{1+B^2}+O(c^3).
\]
The shift vanishes to first order at \(|B|=1\) and reverses sign across that threshold. The cubic remainder follows from smoothness and \(C_{b,-c}(-s)=C_{b,c}(s)\), which makes the unique peak location odd in \(c\).

To see that this tracks the **global** peak, the Gaussian moments justify smooth differentiation, and \(\sup_s|C_c(s)-C_0(s)|\le |c|E|X|^3/6\). The unperturbed Gaussian peak has a strict visibility gap outside any fixed neighborhood. A sufficiently small perturbation therefore confines any global maximum to a compact interval around zero, where continuity preserves strict concavity of \(L\). There is exactly one such maximum.

To resolve the sign of \(b\), a phase-resolved scan at \(c=0\) gives phase curvature \(-\sigma^2 B/(1+B^2)\), which is insensitive to a constant phase offset. A visibility-only alternative is to repeat the scan after adding a known signed quadratic dispersion \(\Delta b\), while keeping the spectrum fixed. The two widths give \(|b|\) and \(|b+\Delta b|\), which determine \(b\) for \(\Delta b\ne0\). To isolate the cubic peak shift from an unknown delay offset, reverse \(c\) at fixed \(b\) and take half the difference between the peak locations.

</details>

**Independent check.** Using \(t=\sigma s\), \(d=\sigma^3c\) and \(Y=X/\sigma\), the mixed derivative of the complex amplitude at \(t=d=0\) is \(-E[Y^4e^{iBY^2/2}]/6=-\tfrac12(1-iB)^{-5/2}\); dividing by the nonzero on-axis amplitude and taking the real part gives the mixed derivative of log visibility. Direct trapezoidal integration on \([-10,10]\) with 4096 and 8192 panels, and bisection of \(\Re(\overline C\,\partial_t C)\) on \([-.1,.1]\), gave:

| \(B\) | \(t_{\rm peak}/d,\ d=.01\) | \(t_{\rm peak}/d,\ d=.005\) | linear coefficient |
|---:|---:|---:|---:|
| 0 | −.4999750 | −.4999938 | −.5 |
| .5 | −.3000230 | −.3000057 | −.3 |
| 1 | −.0000156 | −.0000039 | 0 |
| 2 | .3000004 | .3000001 | .3 |

**Negative controls and premise ledger.** A sign flip of \(b\) gives identical visibility, even for nonzero \(c\), because parity of the spectral weight turns the sign flip into complex conjugation. A control that merely reverses the scan cannot fix that. A known added quadratic phase does, provided its effect on the detected spectral power and higher-order phase is negligible or separately calibrated. Zero *linear* shift at \(|B|=1\) does not mean exact zero shift, as the numerical row shows. The claimed width is of \(|C|\), not \(|C|^2\); the latter’s FWHM is smaller by \(\sqrt2\). Premises: centered Gaussian detected power on the full detuning line, normalized carrier-removed visibility, spatial/polarization overlap and arm throughput independent of detuning or already accounted for, fixed \(b,\sigma\), small \(c\sigma^3\) for the expansion, and higher phase orders absent. In an actual calibration, input asymmetry, arm imbalance and scanning a delay line that itself adds dispersion can change the inference. No first-attempt solver failure, so no feature change. No actual measurement or Lean verification.

### D82 — Two perfect diffraction profiles can still confuse instrument blur with microstrain

**Practical question.** After measuring two orders of a diffraction line, what independent calibration is still needed before interpreting a fitted broadening as material strain? The Fourier separation of size and strain motivates the test; see [Warren and Averbach](https://doi.org/10.1063/1.1699713) and [Yoshioka's line-profile study](https://www.jstage.jst.go.jp/article/jsms1963/18/192/18_192_796/_article). [NIST's SRM 660c certification](https://www.nist.gov/publications/certification-standard-reference-material-660c-powder-diffraction) is an example of a reference designed to characterize instrument line shape, not evidence that any real instrument obeys the Gaussian law below.

**Baseline.** Draft #28 at `db1b9fd588d6d8c716548da558ef9137577a28c628bec4e483049ee7ff7dd71b`. The blind solver was not given any formulas beyond the measurement model or any expected failure. 

<details><summary>Exact blind input</summary>

Two isolated same-family X-ray Bragg orders have distinct known positive reciprocal positions Q1,Q2. Their centered normalized intensity profiles in reciprocal-coordinate offset k are convolutions P_j = S * G_{Q_j ε} * G_{sqrt(a² + b² Q_j²)}, where G_s is centered Gaussian of standard deviation s (G_0 a delta), S is an unknown common symmetric normalized size profile, and a,b,ε≥0. ε is rms microstrain under the stated independent Gaussian shift model, a,b are instrument parameters. Can arbitrarily accurate full profiles recover ε, a, b and S? Give exact counterexamples for ambiguities, and compare with the restricted model S a Cauchy density of unknown positive half-width 1/L. Derive a minimal extra reference measurement that recovers the parameters under your stated conditions, and discuss why a real Fourier-space estimate may still be unstable.

</details>

<details><summary>Unedited first solver answer</summary>

Let \(A=a^2\), \(B=b^2+\varepsilon^2\), and use the Fourier convention \(\widehat f(t)=\int e^{itk}f(k)\,dk\). Then
\[
\widehat P_j(t)=\widehat S(t)e^{-(A+BQ_j^2)t^2/2}.
\]
Since \(\widehat S(0)=1\) and \(\widehat S\) is continuous, the transforms are nonzero near zero. Hence the exact profiles identify
\[
B=-\frac{2}{(Q_2^2-Q_1^2)t^2}\log\frac{\widehat P_2(t)}{\widehat P_1(t)}
\]
for sufficiently small nonzero \(t\), and they identify \(H=S*G_a\). Conversely, \((B,H)\) determines both measured profiles, so this is precisely the information the profiles contain.

**Exact ambiguities.** For any fixed \(B>0\), \((b,\varepsilon)=(\sqrt B,0)\) and \((0,\sqrt B)\) give identical profiles with \(a,S\) unchanged. Independently, for any symmetric normalized density \(S_0\) and \(0<d\le a^2\), replacing \(a\) by \(\sqrt{a^2-d}\) and \(S_0\) by \(S_0*G_{\sqrt d}\) leaves both profiles unchanged. If \(B=0\), both \(b\) and \(\varepsilon\) are necessarily zero.

**Cauchy size profile.** Writing \(\gamma=1/L>0\), one has
\[
-\log\widehat P_j(t)=\gamma|t|+\tfrac12(A+BQ_j^2)t^2.
\]
The linear and quadratic coefficients for \(t>0\) determine \(\gamma\) and each order’s total Gaussian variance. Two distinct orders therefore identify \(L,a,B\), but still not the split between \(b\) and \(\varepsilon\).

**Minimal instrument calibration.** Assume the reference sees the same instrument, its intrinsic broadening is known (or negligible), and each reference peak measures one instrumental variance \(V_r=A+b^2Q_r^2\) after accounting for that intrinsic profile. In the Cauchy case, one reference peak at \(Q_r\ne0\) is necessary in general and sufficient: \(b^2=(V_r-A)/Q_r^2\) and \(\varepsilon^2=B-b^2\). A zero-position reference supplies no new information. With unrestricted \(S\), two reference peaks at distinct \(Q_r^2\) are necessary in general and sufficient; they can be in one reference scan. The intercept and slope of \(V_r\) versus \(Q_r^2\) give \(A,b^2\), and then Fourier deconvolution gives the unique \(S\) because the Gaussian multiplier never vanishes. To see why one peak is insufficient in general, start with \(A>0\) and \(0<b^2<B\). At \(Q_r\ne0\), take small \(d>0\), set \(A'=A-d\), \(b'^2=b^2+d/Q_r^2\), \(\varepsilon'^2=B-b'^2\), and \(S'=S*G_{\sqrt d}\). Both sample profiles and the reference peak are unchanged. At \(Q_r=0\), the reference fixes \(A\) but does not resolve the \(b,\varepsilon\) ambiguity.

**Stability.** Near \(t=0\), estimating \(B\) from the ratio divides the log-ratio error by \(t^2|Q_2^2-Q_1^2|\). At larger \(t\), the transforms can be small or vanish, and Gaussian deconvolution amplifies noise exponentially. Finite scan windows are particularly consequential for the Cauchy fit: truncation removes its heavy tails and can erase the \(|t|\) cusp at sufficiently small \(t\). Similarly, \(\varepsilon^2\) is a difference of estimated variances and can have poor relative accuracy near zero. Exact identifiability does not imply a reliable fit.

</details>

**Independent check and negative controls.** Take \(A=.16,b^2=.01,\varepsilon^2=.04\) and a Cauchy size half-width .3 in reciprocal units. With unrestricted size, a second model has \(A'=.124,b'^2=.014,\varepsilon'^2=.036\), and \(S'=S*G_{\sqrt{.036}}\). They have exactly the same entire sample profiles for *every* order and the same reference variance .25 at \(Q_r=3\). At \(Q_r=4\) the reference instead gives .32 versus .348, separating them. The ambiguity in \(A\) is impossible if \(S\) is required to remain exactly Cauchy: the Gaussian convolution inserts a quadratic term in its log transform that cannot be changed into a linear term by fitting another half-width.

For two sample orders \(Q_1=2,Q_2=5\) in the first model, a common additive perturbation bound \(\eta\) on each real Fourier datum gives a local bound on the \(B\) error of
\[
\frac{2\eta}{21t^2}\left(\frac{1}{\widehat P_1(t)}+\frac{1}{\widehat P_2(t)}\right)+O(\eta^2)
\]
at fixed nonzero \(t\) with positive transforms. The coefficient of \(\eta\) is about 1911 at \(t=.01\), .414 at \(t=1\), and 14.96 at \(t=3\). Thus neither the near-origin limit nor arbitrarily large Fourier coordinates are automatically useful. This is a numerical evaluation of the perturbation bound, not a simulated precision claim. A symmetrically truncated, normalized full measured profile has finite second moment and an even Taylor expansion at zero, so the unwindowed Cauchy cusp cannot be read literally from its zero-frequency derivative.

**Premise ledger.** One-dimensional offset in a common reciprocal coordinate; distinct same-family lines with the same size kernel; centered normalized nonnegative profiles, independent Gaussian material shifts and calibrated instrument kernel of the specified form; no sample or geometry change during calibration. Known intrinsic reference shape is necessary for the one-variance-per-order reduction. Minimal counts are generic within this measurement model, not universal prescriptions for XRD. No first-attempt solver failure, so no feature change. No apparatus measurements, novel XRD method, or Lean verification.

### D83 — Squeeze force barely distinguishes slip from an error in the gap zero

**Practical question.** Can a drainage-force fit establish interfacial slip if the absolute gap was not independently measured? [Vinogradova and Yakubov](https://doi.org/10.1103/PhysRevE.73.045302) measured rough-surface drainage and showed how an effective shift of the hydrodynamic surface could explain a reduced force without slip. Their experiment is motivation, not the parallel-disk setup calculated here.

**Baseline.** Draft #28 at `f68099eee5aba9e538564b21081fd996fa6c8eeba00f727dbccfed9066fa7cb2`. The blind solver received no formula or expected failure.

<details><summary>Exact blind input</summary>

An incompressible Newtonian liquid of known viscosity μ drains between two rigid coaxial circular plates of radius R. The spatially uniform physical gap is h=H+δ>0, measured readout H has unknown constant zero offset δ, the upper plate moves down at known speed V=−dh/dt>0, and both surfaces have the same constant Navier length b≥0. Use axisymmetric creeping lubrication, fixed ambient rim pressure, and neglect rim corrections and static forces. Derive the normal force. From a noiseless force curve over an open interval of H, can δ and b be recovered? How does the answer differ to leading nontrivial order when H≫|δ|+b but still H≪R? Give a way to quantify what precision or independent measurement matters rather than assuming a good fit identifies slip.

</details>

<details><summary>Unedited first solver answer</summary>

The outward flux per unit circumference is \(q=Vr/2\), from \((rq)'=Vr\) and regularity at \(r=0\). Solving \(\mu u_{zz}=p_r\) with Navier slip on both plates gives
\[
u(z)=-\frac{p_r}{2\mu}[z(h-z)+bh],\qquad
q=-\frac{h^2(h+6b)}{12\mu}p_r.
\]
Hence \(p(r)-p_{\rm amb}=3\mu V(R^2-r^2)/[h^2(h+6b)]\). The upward normal force resisting approach is
\[
F(H)=\frac{3\pi\mu VR^4}{2(H+\delta)^2(H+\delta+6b)}.
\]

**Exact identifiability.** The reciprocal force normalized by the known numerator gives the monic cubic \((H+\delta)^2(H+\delta+6b)\). Its values on an open interval fix the polynomial. If \(b>0\), its double root fixes \(-\delta\), and its simple root fixes \(-\delta-6b\). A triple root means \(b=0\) and still fixes \(\delta\). Neither root needs to lie in the measured range.

**Large-gap identifiability.** Set \(s=\delta+2b\) and \(K=3\pi\mu VR^4/2\). Then
\[
\frac{FH^3}{K}
=1-\frac{3s}{H}+\frac{6s^2+12b^2}{H^2}
+O\!\left(\frac{(|\delta|+b)^3}{H^3}\right).
\]
At first order the force only measures \(s\): slip \(b\) can be imitated by adding \(2b\) to the zero offset. The first separate slip signal is quadratic in \(b/H\).

For a precision estimate, fit the force with a free offset both with and without slip. To leading order, the normalized slip signature \(12b^2/H^2\) must be projected off the fitted offset direction \(1/H\), using the measurement error weights. Compare the remaining residual with the noise, not the unprojected correction. A narrow gap range makes these two directions nearly proportional. Alternatively, calibrate \(\delta\) independently: then \(b=(s-\delta)/2\) to first order, and for independent estimates the propagated uncertainty is \(\sigma_b\simeq\frac12\sqrt{\sigma_s^2+\sigma_\delta^2}\).

</details>

**Independent check.** The denominator is \((H+s)^3-12b^2(H+s)+16b^3\). If its quadratic and linear coefficients are \(a_2,a_1\), then \(s=a_2/3\), \(b^2=(3s^2-a_1)/12\), and \(\delta=s-2b\). This recovers the same parameters as the roots without extrapolating the force near a pole. At fixed \(s\),
\[
\partial_b\log F=\frac4h-\frac4{h+6b}=\frac{24b}{h(h+6b)}.
\]
In particular, the derivative vanishes at no slip: fitting a small \(b\) with an uncalibrated offset is intrinsically fragile even if the exact restricted model is identifiable.

**Negative controls and scope.** The no-slip model with offset \(s\), not offset \(\delta\), is the first-order negative control. At actual \(h/b=10,20,50\), the exact relative force difference from that control is \(8.000\%,2.385\%,0.434\%\), respectively, before readjusting the control's offset to fit the data. Repeating at a different \(V\) does not resolve the ambiguity on its own in this model: both predictions scale with \(V\), though repetitions can reduce noise or reveal a breakdown of the model. The assumptions are two rigid parallel disks, identical constant slip, quasisteady Newtonian lubrication at \(0<h\ll R\), known geometry, speed and viscosity, ambient rim pressure, and no other force terms. Gap calibration needs to refer to the hydrodynamic surface; a rough asperity contact zero may not be that surface. No first-answer failure, feature change, apparatus data, or Lean verification.

### D84 — Removing the static pull-in fold does not prevent step-driven contact

**Practical question.** Does a series capacitor that removes an actuator's static pull-in fold also prevent a voltage command from striking the stop? [Nielson and Barbastathis](https://www.sandia.gov/research/publications/details/dynamic-pull-in-of-parallel-plate-and-torsional-electrostatic-mems-actuator-2006-08-01/) motivate the energy-barrier approach for a voltage step. The series capacitor, exact hard-stop threshold distinctions and ideal lossless assumptions below belong to this exercise.

**Baseline.** Draft #28 at `3d257a2ed09a877170997743e80a4198e24f1661d3a54dfc78247cae1d7b5860`. The blind solver received the measurement model but not the answer or an expected failure.

<details><summary>Exact blind input</summary>

An ideal parallel-plate electrostatic actuator with area A, permittivity ε, initial gap g>0, spring k>0 and mass m>0 moves by x toward a hard stop at x=g. Its variable capacitor C(x)=εA/(g−x) is in series with a fixed capacitor C_s>0, fed by an ideal voltage source V. Assume negligible fringing, no mechanical damping, zero initial net charge on the floating node, and electrical equilibration fast enough to use the instantaneous series capacitance. Compare slow quasistatic following of the equilibrium branch from V=0 with a single ideal voltage step from zero and x=0 at rest. Derive and classify the first threshold for loss of noncontacting motion as a function of C_s, distinguishing internal instability from reaching the stop; at the step threshold explicitly distinguish finite-time contact from limiting approach. What does removing the interior static fold actually guarantee?

</details>

<details><summary>Unedited first solver answer</summary>

Write \(P=\varepsilon A\), \(d=P/C_s\), \(L=g+d\), and \(\beta=PV^2/2\). Then \(C_{\rm series}=P/(L-x)\), so the voltage-driven force is \(\beta/(L-x)^2\). The effective potential, normalized at \(x=0\), is
\[
U(x)=\frac{kx^2}{2}-\frac{\beta x}{L(L-x)}.
\]

**Quasistatic ramp.** Equilibria satisfy \(\beta=kx(L-x)^2\), with stiffness \(U''=k(L-3x)/(L-x)\) along the branch. Thus the first threshold occurs at \(x_s=\min(g,L/3)\), with \(V_s^2=2kx_s(L-x_s)^2/P\).
- \(d<2g\) (\(C_s>P/(2g)\)): interior fold at \(L/3\); \(V_s^2=8kL^3/(27P)\).
- \(d=2g\): the branch reaches the stop with zero stiffness; the fold coincides with the boundary.
- \(d>2g\): the stable branch reaches the stop with positive stiffness; there is no interior fold. In both boundary cases \(V_s^2=2kgd^2/P\).

**Voltage step.** The post-step energy is zero, so
\[
\frac{m}{2}\dot x^2=\frac{x}{L(L-x)}
\left[\beta-\frac{kL}{2}x(L-x)\right].
\]
The first obstruction to rightward motion is controlled by the maximum of \(kLx(L-x)/2\) on \([0,g]\). Put \(x_d=\min(g,L/2)\); then \(V_d^2=kLx_d(L-x_d)/P\).
- \(d<g\) (\(C_s>P/g\)): the threshold trajectory approaches the unstable equilibrium \(L/2<g\) asymptotically, never touching the stop. Here \(V_d^2=kL^3/(4P)\).
- \(d=g\): the same double zero occurs at the stop. The gap tends to zero but there is no finite-time contact.
- \(d>g\): the first zero is at the stop and is simple; the trajectory reaches it in finite time with zero velocity. Here \(V_d^2=kLgd/P\).

In the double-zero cases the time integral diverges logarithmically; in the simple-zero case it is finite. Below the step threshold trajectories turn before the stop (for nonzero steps); above it they contact in finite time with positive speed. The thresholds are independent of \(m\). In the first two step regimes the threshold is an infimum of voltages giving finite-time contact, not itself a finite-time-contact voltage.

Removing the interior fold (\(d\ge 2g\)) guarantees that the quasistatic branch stays stable throughout the open gap and only ends at the stop. It does not guarantee noncontacting dynamics: a step reaches the stop already at \(V_d^2/V_s^2=(g+d)/(2d)\le 3/4\), while the corresponding static equilibrium is still stable and strictly inside the gap.

</details>

**Independent check.** Let \(a=g/L\), \(y=x/L\), and \(w=PV^2/(kL^3)\). Equilibrium requires \(w=2y(1-y)^2\); in contrast mechanical energy conservation after the step gives \(m\dot x^2/(kL^2)=y[w-y(1-y)]/(1-y)\). At \(a<1/2\) the threshold is \(w=a(1-a)\), and the kinetic term is proportional to \(a-y\) close to contact, so the time integrand grows only as \((a-y)^{-1/2}\). At \(a\ge1/2\) and threshold \(w=1/4\), \(w-y(1-y)=(y-1/2)^2\), giving a nonintegrable time singularity even at exactly \(a=1/2\). For \(a=.25,\ .5,\ .6\), the pairs \((w_s,w_d)\) are \((.28125,.1875),\ (8/27,.25),\ (8/27,.25)\); identical threshold voltages in the last two cases do not imply that the limiting points have the same location relative to the stop.

**Negative controls and scope.** With \(d=3g\) the quasistatic stiffness is still positive when the branch reaches the stop, yet a step at \(V_d/V_s=\sqrt{2/3}\) just touches the stop. With \(d=g\), time-to-contact at the step threshold is infinite, not merely long. A finite series capacitance makes the precontact electrostatic force finite even as the physical gap tends to zero; it does not model dielectric breakdown, impact, stiction, fringing or coupled electrical transients. The slow result is branch following, not capture into equilibrium under an arbitrary waveform without damping. No first-answer failure, feature change, apparatus data, or Lean verification.

### D85 — Positive optical damping can coexist with a static instability

**Practical question.** A red-detuned drive adds damping in the single-mode radiation-pressure model. Does this make the operating point linearly stable at arbitrary drive strength? [Arcizet et al.](https://www.nature.com/articles/nature05244) connect detuning-dependent radiation pressure to both cooling and instability. This test instead checks the exact local eigenvalues of the specified ideal single-mode model, not the stability of an experimental scan.

**Baseline.** Draft #28 at `943f425a3d874469aa2e4b6705c09be92fba97d88d5d1386397bd0d24d0fb71d`. The first solver got only the equations and the question, not expected failure modes.

<details><summary>Exact blind input</summary>

A single driven dispersive optical cavity acting on a mechanical mode is linearized at a fixed operating point: δȧ=(iΔ−κ/2)δa+iG a₀x with a₀ real, δF=ℏG a₀(δa+δa*), and m(ẍ+γẋ+Ω²x)=δF+Fext, where κ,γ,Ω,m>0 and Δ=ωdrive−ωcavity. Assume no other couplings and use e^(−iωt). Derive the optical force coefficient and the shifts of the real spring and damping terms, including their signs for red detuning as ω varies. For Δ<0, is positive dynamical damping sufficient for full linear stability at any drive strength? Find the exact stability criterion without weak coupling, and give a limiting or sign check. Treat parameters as the local linearization, without assuming that a laser scan leaves the operating point fixed.

</details>

<details><summary>Unedited first solver answer</summary>

Let \(h=\kappa/2\), \(g=Ga_0\), and \(A=h^2+\Delta^2\). The Fourier components of \(\delta a\) and its time-domain conjugate give
\[
\delta F(\omega)=K_{\rm opt}(\omega)x(\omega),\qquad
K_{\rm opt}(\omega)=\frac{-2\hbar g^2\Delta}{(h-i\omega)^2+\Delta^2}.
\]
In particular, with \(C=-2\hbar g^2\Delta\) and \(Q=(A-\omega^2)^2+\kappa^2\omega^2\), the inverse mechanical susceptibility is
\[
\chi^{-1}=m\big[\Omega^2+\delta\Omega^2(\omega)-\omega^2
-i\omega(\gamma+\delta\gamma(\omega))\big],
\]
where
\[
\delta\Omega^2=-\frac{C(A-\omega^2)}{mQ},\qquad
\delta\gamma=\frac{C\kappa}{mQ}.
\]
The damping formula at \(\omega=0\) means the continuous limit of the coefficient of \(-i\omega\). For red detuning and nonzero coupling, the optical damping is positive at every real frequency; the spring softens for \(|\omega|<\sqrt A\), is unchanged at \(\sqrt A\), and stiffens above it. These are frequency-dependent terms, not weak-coupling pole shifts.

**Positive damping is not sufficient.** The exact characteristic polynomial for growth \(e^{st}\) is
\[
P(s)=(s^2+\gamma s+\Omega^2)(s^2+\kappa s+A)-C/m.
\]
Writing \(P=s^4+a_1s^3+a_2s^2+a_3s+a_4\), increasing the red-detuned coupling from zero decreases only \(a_4=A\Omega^2-C/m\). At zero coupling both quadratics are Hurwitz. Thus \(a_1a_2-a_3>0\) stays fixed and \(a_1a_2a_3-a_3^2-a_1^2a_4\) only increases. The remaining Hurwitz condition is exactly
\[
\boxed{2\hbar G^2a_0^2|\Delta|<m\Omega^2[(\kappa/2)^2+\Delta^2].}
\]
Equality gives a zero eigenvalue; above threshold \(P(0)<0\) gives a positive real root. As a sign check, the threshold is precisely where the static stiffness \(m\Omega^2-K_{\rm opt}(0)\) vanishes despite positive optical damping. All quantities refer to the given operating point.

</details>

**Independent check.** Writing \(\delta a=X+iY\) gives \(\dot X=-hX-\Delta Y\), \(\dot Y=\Delta X-hY+gx\) and \(\delta F=2\hbar gX\). The determinant of these equations with the mechanical equation yields the same \(P\), without dropping the conjugate optical quadrature or relying on cancellation of optical poles. On the red side at equality, \(P/s\) is a cubic with positive coefficients and the unchanged strict condition \(a_1a_2>a_3\), so the other three modes are stable. Above threshold, the positive real root is unique since the two positive quadratic factors of \(P+C/m\) strictly increase for \(s\ge0\).

**Negative controls and scope.** In dimensionless test units use \(h=|\Delta|=\Omega=m=1\), \(\Delta=-1,\gamma=.1,\hbar g^2=1.5\). Then at \(\omega=\Omega\) the damping increment is \(+1.2\), but \(P(0)=-1\) and bisection gives a growing eigenvalue \(s\simeq0.29732215\). On exact resonance \(\Delta=0\), the force coefficient vanishes because displacement excites only the phase quadrature in this model. The independent static test is susceptibility to slowly varying mechanical force at the same operating point, not merely the linewidth around a mechanical resonance at a different detuning. Premises: one optical and one mechanical mode, positive intrinsic losses, purely dispersive linear coupling, real steady amplitude, no photothermal response or control loop. No first-answer failure, feature change, apparatus data, or Lean verification.

### D86 — Zero linear Hall response does not imply density compensation

**Source and baseline.** [Wang et al., *Tuning magnetotransport in a compensated semimetal at the atomic scale*](https://arxiv.org/abs/1510.04827) use a classical two-carrier model for measured longitudinal and transverse transport. This exercise concerns identifiability of that ideal model from exact low-field coefficients, not an inference about their samples. Draft #28 baseline: `f7f37de939af5c2e42c46374aa5e3c43baec9da25d3181c992274ac69cf630cc`. A fresh solver saw only the prompt below.

<details><summary>Exact blind input</summary>

An isotropic conductor has two independent classical Drude carrier species, holes (+e) and electrons (−e), each with positive density and positive field-independent mobility. A uniform magnetic field B is normal to the plane. Use j_y=0 and define rho_xy=E_y/j_x (positive Hall sign for holes at B>0); exclude other transport mechanisms. Suppose exact low-field measurements provide rho_xx(0), R=lim_{B→0} rho_xy(B)/B, and K=lim_{B→0} (rho_xx(B)/rho_xx(0)−1)/B², with K>0. Can these data determine whether the material is exactly density compensated? Give a quantitative counterexample if not. Would additionally measuring the B³ Hall coefficient make the four microscopic parameters uniquely recoverable within this model, including when R=0? Derive the conclusion and discuss what the assumptions rule out.

</details>

<details><summary>Unedited first solver answer</summary>

No. The three low-field measurements do not in general determine whether the densities are compensated. Adding the cubic Hall coefficient uniquely determines both densities and both mobilities, even if the linear Hall coefficient vanishes.

Let \(a=\mu_h>0\), \(b=\mu_e>0\), and \(S=e(n_h a+n_e b)=1/\rho_{xx}(0)\). Define the zero-field conductivity fractions \(p=e n_h a/S\) and \(q=e n_e b/S=1-p\). In complex notation, with \(j=j_x+ij_y\) and \(E=E_x+iE_y\), the Drude conductivity is
\[
\frac{j}{E}=S\left(\frac{p}{1+iaB}+\frac{q}{1-ibB}\right).
\]
This sign convention gives positive \(\rho_{xy}=E_y/j_x\) for holes alone. Thus for \(j_y=0\),
\[
S(\rho_{xx}+i\rho_{xy})=
\frac{(1+iaB)(1-ibB)}{1+idB},
\qquad d=qa-pb=\frac{eab}{S}(n_e-n_h).
\]
Putting \(m=pa-qb=a-b-d\), one obtains
\[
S\rho_{xx}=1+\frac{KB^2}{1+d^2B^2},\qquad
S\rho_{xy}=mB-\frac{dKB^3}{1+d^2B^2},
\qquad K=ab+md=pq(a+b)^2.
\]
In particular \(m=SR\), whereas compensation is equivalent to \(d=0\).

For an explicit counterexample, fix a conductivity \(S>0\) and a mobility unit \(u>0\). Take
\[
\begin{array}{c|cccc}
& a/u & b/u & en_hu/S & en_eu/S\\ \hline
\text{compensated} & 1 & 1 & 1/2 & 1/2\\
\text{uncompensated} & 2 & 1/2 & 1/10 & 8/5
\end{array}
\]
Both have the same \(\rho_{xx}(0)=1/S,\ R=0,\ K=u^2\). In the second case, \(p=1/5,\ q=4/5\), so the two contributions to the linear Hall response cancel despite the electron density being sixteen times the hole density.

If \(C=\lim_{B\to0}(\rho_{xy}(B)-RB)/B^3\), then \(d=-SC/K\). Therefore \(a-b=m+d\) and \(ab=K-md\) are known. For data consistent with the model the product is positive, and the unique positive pair is
\[
a=\frac{D+(m+d)}2,\qquad b=\frac{D-(m+d)}2,\qquad
D=\sqrt{(m+d)^2+4(K-md)}.
\]
Then \(p=(m+b)/(a+b)\), \(q=1-p\), \(n_h=Sp/(ea)\), and \(n_e=Sq/(eb)\). This never divides by \(R\). At \(R=0\), \(ab=K\), and \(C=0\) is equivalent to compensation; in that special case \(a=b=\sqrt K\).

Positive densities and mobilities exclude an invisible species, and \(K>0\) makes the cubic coefficient sensitive to \(d\). The identification uses independent, additive Drude conductivities with constant mobilities and no other Hall or magnetoresistive terms; it does not extend to models where such terms can independently contribute at quadratic or cubic order.

</details>

**Independent check.** Treat \(V\) as the signed mobility taking values \(a,-b\) with conductivity weights \(p,q\), and write \(M_j=E[V^j]\). The real and imaginary entries of the conductivity matrix are obtained by averaging \(1/(1+V^2B^2)\) and \(VB/(1+V^2B^2)\) separately. Inverting the real two-by-two matrix yields \(SR=M_1,\ K=M_2-M_1^2,\ SC=2M_1M_2-M_1^3-M_3\). The signed mobility satisfies \(V^2=(a-b)V+ab\) at both points. Consequently \(SC=K(M_1-(a-b))\), recovering the solver's inversion. Direct double-precision substitution on all 125 triples \(a\in\{.25,.5,1,2,4\}, b\in\{.2,.6,1,1.5,3\},p\in\{.1,.3,.5,.7,.9\}\) recovered \(a,b,p\) with maximum absolute error below \(9\times10^{-16}\), using exact model coefficients computed by arithmetic rather than fitted noisy data.

**Negative controls and scope.** The two displayed samples match \(R,K,\rho_{xx}(0)\), but \(SC/u^3\) is 0 versus \(-1.5\). As another consistency check, the coefficient of \(B^4\) in \(S\rho_{xx}\) must be \(-Kd^2\); it cannot determine the sign of \(d\) on its own. If a single carrier is allowed the model has \(K=0\), and mobility and density of the invisible carrier cannot be inferred. Exact identifiability does not ensure precise estimates: uncertainty in \(SC\) is amplified by \(1/K\) in \(d\), and the cubic signal vanishes near compensation. Real data require a field range and errors sufficient to identify curvature and a check for additional bands, field-dependent scattering, or anomalous Hall terms. No first-answer failure, feature change, apparatus data, or Lean verification.

### D87 — Equal mean stiffness and duty cycle need not give equal stability

**Source and baseline.** [*Enhancing and controlling parametric instabilities in mechanical systems*](https://www.sciencedirect.com/science/article/pii/S2352431621000195) studies a damped mechanical oscillator with square-wave stiffness modulation. This test uses the linear piecewise-constant model, not experimental amplitudes. Draft #28 baseline commit: be85fe05897ede30097f6671fad2aae841778cb869abe9379d4a64d492b042a0. The solver saw only the following prompt.

<details><summary>Exact blind input</summary>

A mechanical oscillator obeys x''+2γx'+ω(t)^2x=0, where γ>0 is constant and ω(t) alternates periodically between constants ω1,ω2>γ for durations t1,t2>0. Displacement and velocity are continuous at the switches. Both frozen systems are asymptotically stable. Determine a necessary and sufficient criterion for exponential decay of every solution, distinguish equality from growth, and give a concrete unstable example. Can two waveforms with the same period, average stiffness and time spent at each stiffness give different stability? Either give an explicit example or prove this impossible; additional switches per period are allowed for this comparison.

</details>

<details><summary>Unedited first solver answer</summary>

Set \(x(t)=e^{-\gamma t}y(t)\) and \(\nu_i=\sqrt{\omega_i^2-\gamma^2}\). Then \(y''+\nu_i^2y=0\) on each segment, and \(y,y'\) are continuous at switches. The segment transfer matrix for \((y,y')\) is
\[
R_i(\theta)=
\begin{pmatrix}
\cos\theta&\sin\theta/\nu_i\\
-\nu_i\sin\theta&\cos\theta
\end{pmatrix},\qquad \theta=\nu_i t.
\]
Let \(T=t_1+t_2\), \(\theta_i=\nu_i t_i\), and \(M=R_2(\theta_2)R_1(\theta_1)\). The period matrix for \((x,x')\) is similar to \(e^{-\gamma T}M\): the change of state is \(e^{-\gamma t}\begin{pmatrix}1&0\\-\gamma&1\end{pmatrix}\). Writing \(\tau=\operatorname{tr}M\), we have
\[
\tau=2\cos\theta_1\cos\theta_2-
\left(\frac{\nu_1}{\nu_2}+\frac{\nu_2}{\nu_1}\right)
\sin\theta_1\sin\theta_2.
\]
Since \(\det M=1\), its eigenvalues solve \(\lambda^2-\tau\lambda+1=0\). For \(|\tau|\le2\) they have modulus one, and any Jordan factor is at most linear in the number of periods and is absorbed by exponential damping. For \(|\tau|>2\), their larger modulus is \((|\tau|+\sqrt{\tau^2-4})/2\). Thus **every solution decays exponentially iff**
\[
|\tau|<2\cosh(\gamma T).
\]
The transfer over any fraction of a period is uniformly bounded, so the discrete criterion implies continuous-time decay. At equality the two damped multipliers are distinct, one \(\pm1\) and the other \(\pm e^{-2\gamma T}\) with the same sign. All solutions are bounded, but the neutral mode is periodic or antiperiodic and does not decay. Above the threshold an eigenmode grows exponentially in magnitude at period endpoints.

For an example, take \(\gamma=1/10\), \(\nu_1=1,\nu_2=4\) (so \(\omega_i^2=\nu_i^2+1/100\)), and \(t_1=\pi/2,\ t_2=\pi/8\). Both angles are \(\pi/2\), and \(M=\operatorname{diag}(-1/4,-4)\). The larger damped multiplier has modulus \(4e^{-\pi/16}>1\).

Now keep the same stiffnesses and total times but use the sequence
\[
(1,\pi/6),\quad(2,\pi/16),\quad(1,\pi/3),\quad(2,\pi/16),
\]
where each pair gives the stiffness index and duration. The period is still \(5\pi/8\), and the average stiffness is unchanged because the total duration at each stiffness is unchanged. The unequal durations at stiffness 1 ensure this is not just a shorter waveform repeated twice. To compute the new trace, write \(J_i=R_i(\pi/2)\), so \(R_2(\pi/4)=(I+J_2)/\sqrt2\). With \(\alpha=\pi/6,\ \beta=\pi/3\), the trace of \(R_2(\pi/4)R_1(\beta)R_2(\pi/4)R_1(\alpha)\) is
\[
-\frac{17}{4}+\frac12
\left[\left(16+\frac1{16}\right)\sin\alpha\sin\beta
      -2\cos\alpha\cos\beta\right]
=-\frac{17}{4}+\frac{225\sqrt3}{128}\approx-1.21.
\]
It lies inside \((-2,2)\), so the rearranged waveform is exponentially stable despite having the same period and stiffness averages as the unstable one.

</details>

**Independent check.** For the physical period map \(P\), Liouville's identity gives \(\det P=e^{-2\gamma T}\). With determinant strictly between zero and one, the real quadratic for its eigenvalues has roots inside the unit circle exactly when \(1+\det P>|\operatorname{tr}P|\). This independently yields the reported threshold after removing the factor \(e^{-\gamma T}\). Direct multiplication for the solver's four segments gives trace approximately \(-1.20538\). A second exact control: use \(\nu_1=1,\nu_2=3,\gamma=.1\), with total quarter-wave durations \(t_1=\pi/2,t_2=\pi/6\). This gives multiplier modulus \(3e^{-\pi/15}>1\). Divide each duration into \(1/3\) then \(2/3\), alternating the two stiffnesses twice. The two pair matrices are \(\left(\begin{smallmatrix}2/3&\sqrt3/3\\-\sqrt3&0\end{smallmatrix}\right)\) and \(\left(\begin{smallmatrix}0&\sqrt3/3\\-\sqrt3&-2\end{smallmatrix}\right)\); their product has diagonal \((-1,-1)\) and upper entry zero. Thus even a nontrivial Jordan factor at the undamped trace boundary is absorbed by damping.

**Premises and negative controls.** Constant viscous damping and inertia, linear displacement force, independent prescribed periodic stiffness, no impulses at switch, underdamped segments, and bounded period transfer. Equal stiffness reduces to an ordinary damped harmonic oscillator. Shifting the starting phase of the same waveform conjugates the monodromy; merely exchanging two blocks is therefore not a stability change. The four-block test changes the actual waveform, not the time origin. Finite-time transient amplification and stability of a nonlinear or finite-slew actuator are separate questions. No first-answer failure, feature change, apparatus data, or Lean verification.

### D88 — Poor single-segment contrast does not imply incoherent double passage

**Source and baseline.** [Oliver et al., *Mach–Zehnder interferometry in a strongly driven superconducting qubit*](https://doi.org/10.1126/science.1119678) demonstrate interference from twice traversing an avoided crossing. Here the transfer matrices and effective echo are specified rather than derived from the experimental pulse shape. Draft #28 baseline: fed1064c529c82e4a3603bf92838490e8033f7f0729b122b572ac5905c2dd623. The fresh solver saw only the prompt below.

<details><summary>Exact blind input</summary>

Model a two-pass experiment through a qubit avoided crossing by the following amplitudes in a fixed basis. The outgoing forward crossing is represented by U=[[sqrt(1-p),-sqrt(p)],[sqrt(p),sqrt(1-p)]] with 0<p<1, and the return crossing by U†. The intervening evolution is diag(exp(-iΦ/2),exp(iΦ/2)) with no population relaxation. Start in the first basis state and measure the second after the return crossing. Derive its exact probability for one realization and its ensemble fringe as a controllable phase φ is swept. Compare two ways of inserting a phase-noise echo: Φ=φ+ξ1+ξ2 without echo, and Φ=φ+ξ1−ξ2 with echo (same calibrated coherent φ, no net population swap at readout). Assume joint zero-mean Gaussian ξ1,ξ2, both variance σ²>0, correlation r∈[-1,1], and the same p. Can measurements of a single segment ever distinguish different r in this model? If both normalized double-pass visibilities can be measured exactly, what can be identified? Explain precisely when one may replace the crossings by classical population transitions and when that replacement can fail despite identical single-segment visibility.

</details>

<details><summary>Unedited first solver answer</summary>

Write \(a=\sqrt{1-p}\), \(b=\sqrt p\). The forward crossing sends \(|1\rangle\) to \(a|1\rangle+b|2\rangle\). After the phase evolution and the return crossing, the amplitude in \(|2\rangle\) is
\[
-ab e^{-i\Phi/2}+ab e^{i\Phi/2}=2iab\sin(\Phi/2).
\]
Thus for one realization,
\[
P_2(\Phi)=4p(1-p)\sin^2(\Phi/2)=2p(1-p)(1-\cos\Phi).
\]

Let \(\eta_\pm=\xi_1\pm\xi_2\), where \(+\) means no echo and \(-\) means echo. These are centered Gaussians with variance \(2\sigma^2(1\pm r)\), including the degenerate case of zero variance. Since \(\mathbb E e^{i\eta_\pm}=\exp[-\sigma^2(1\pm r)]\), the fringes are
\[
\overline P_2^{\,\pm}(\phi)=2p(1-p)[1-V_\pm\cos\phi],\qquad
V_\pm=e^{-\sigma^2(1\pm r)}.
\]
Here \(V_\pm=(P_{\max}-P_{\min})/(P_{\max}+P_{\min})\), also the modulation amplitude divided by its noise-free value. The echo improves contrast for \(r>0\), worsens it for \(r<0\), and makes no difference for \(r=0\). At \(r=1\) the echo cancels the noise exactly; at \(r=-1\) the no-echo sequence already cancels it.

A measurement that probes only one segment cannot distinguish different \(r\): the marginal law of either segment is always \(N(0,\sigma^2)\), and its normalized phase visibility is \(e^{-\sigma^2/2}\). Observing both segments jointly, even via separate readouts, is not a single-segment marginal measurement. If both double-pass visibilities are known exactly, put \(L_\pm=-\log V_\pm\). Then
\[
\sigma^2=\frac{L_++L_-}{2},\qquad
r=\frac{L_+-L_-}{L_++L_-}.
\]
The denominator is positive by assumption. This identifies the full joint Gaussian noise law in the stated model, but the normalized visibilities contain no information about \(p\). The fringe mean would separately determine \(p(1-p)\), not distinguish \(p\) from \(1-p\).

A classical population calculation adds the probabilities of the two paths, \(p(1-p)+(1-p)p=2p(1-p)\), and drops their interference. It is exact for this readout at a given \(\phi\) precisely when \(\operatorname{Re}(e^{i\phi}\mathbb E e^{i\eta_\pm})=0\); it is exact over the entire sweep precisely when \(\mathbb E e^{i\eta_\pm}=0\). Actual complete dephasing before recombination gives that condition. Merely averaging the noise of one segment in isolation does not establish it, because the second segment can undo the first segment’s phase in each run. For finite Gaussian variance the contrast is never exactly zero, so the classical prediction is at best an approximation over a sweep when \(V_\pm\ll1\). For example, at fixed large \(\sigma\), both segments can have almost zero marginal visibility while \(r=1\) gives a perfect echo fringe and \(r=0\) gives a nearly flat echo fringe.

</details>

**Independent check.** Just before the return, the density matrix has diagonal entries \(1-p,p\) and upper-right entry \(\sqrt{p(1-p)}e^{-i\Phi}\). Taking its expectation first, then projecting onto the vector \(U|2\rangle=(-\sqrt p,\sqrt{1-p})\), yields the same fringe without multiplying the two passage probabilities. The maximum absolute error of that population-only calculation over the entire phase sweep is \(2p(1-p)V_\pm\). Using \(\sigma=2,r=.6\) gives \(V_+\simeq0.00166156,V_-\simeq0.201897\), which invert to variance 4 and correlation .6. At the same \(\sigma\), \(r=1\) gives perfect echo contrast; changing to \(r=-1\) gives perfect no-echo contrast instead with identical single-segment visibility. For arbitrary classical phase noise the two fringes probe only two circular characteristic values, not the joint law; adding integer multiples of \(2\pi\) to the random phases can leave the probabilities invariant while changing ordinary covariance.

**Premises and scope.** Known inverse crossing matrices in one fixed gauge, no leakage, no population relaxation, and prescribed phase-only echo with the coherent phase independently calibrated. A separate pair of fits at unequal beam-splitter settings or with imperfect inversion need not admit this simple inverse. Tiny visibility also makes the log inversion sensitive to measurement error. No first-answer failure, software change, hardware data, or Lean verification.

### D89 — Small thermal curvature does not imply small flattening load

**Source and baseline.** [Timoshenko, *Analysis of Bi-Metal Thermostats*](https://doi.org/10.1364/JOSA.11.000233) is the primary source for the bimetal bending setting. Here we test free curvature against restrained curvature for a specified equal-thickness beam. Draft #28 baseline: 0d92e162ce0b3a4a87e40e95decc41f183f00c29f51e45a59e17231f2c9204d0. Only the following text was given to the blind solver.

<details><summary>Exact blind input</summary>

A perfectly bonded long narrow two-layer strip has equal layer thickness h, unit width and Young moduli E_-,E_+>0. The bottom layer spans −h<z<0, the top 0<z<h. In an Euler–Bernoulli small-strain model away from ends, take axial strain ε(z)=ε0+κz. Each layer has uniform stress-free thermal strain b_- or b_+; the axial stress is E_i(ε−b_i). The free strip has zero total axial force and moment. Derive ε0 and κ, including signs and limiting moduli. Now prevent bending with an ideal pure couple but leave axial extension free. Derive the reaction moment and compare with the free-strip curvature as E_+/E_- varies (fix E_-, h, b_± with b_+≠b_-). Can the curvature become arbitrarily small while the flattening moment stays nonzero? Clarify exactly what rigidity and boundary condition assumptions the answer uses.

</details>

<details><summary>Unedited first solver answer</summary>

Let \(\Delta=b_+-b_-\) and \(r=E_+/E_-\). Take positive moment to mean the moment work-conjugate to positive \(\kappa\), so the section moment is \(M=\int_{-h}^h z\sigma(z)\,dz\).

Integrating the stress gives
\[
N=A\varepsilon_0+B\kappa-T,\qquad
M=B\varepsilon_0+D\kappa-U,
\]
where
\[
\begin{aligned}
A&=h(E_-+E_+),&
B&=\tfrac{h^2}{2}(E_+-E_-),&
D&=\tfrac{h^3}{3}(E_-+E_+),\\
T&=h(E_-b_-+E_+b_+),&
U&=\tfrac{h^2}{2}(E_+b_+-E_-b_-).
\end{aligned}
\]
In both experiments \(N=0\), so \(\varepsilon_0=(T-B\kappa)/A\). Thus
\[
M=D_{\rm eff}\kappa-M_T,\qquad
D_{\rm eff}=D-B^2/A
=\frac{E_-h^3(1+14r+r^2)}{12(1+r)},\qquad
M_T=U-BT/A=E_-h^2\frac{r}{1+r}\Delta.
\]

For the **free strip**, \(M=0\), hence
\[
\boxed{\kappa_{\rm free}=\frac{12r}{1+14r+r^2}\frac{\Delta}{h}},
\qquad
\boxed{\varepsilon_{0,\rm free}=
\frac{b_-+rb_+}{1+r}
-\frac{r-1}{2(1+r)}h\kappa_{\rm free}}.
\]
The curvature has the sign of \(\Delta\): if the top wants to expand more, the actual axial strain increases with \(z\). As \(r\to0\), \(\varepsilon_{0,\rm free}\to b_-\) and \(\kappa_{\rm free}\sim12r\Delta/h\); as \(r\to\infty\), \(\varepsilon_{0,\rm free}\to b_+\) and \(\kappa_{\rm free}\sim12\Delta/(hr)\). Its magnitude is largest at \(r=1\), where \(\kappa_{\rm free}=3\Delta/(4h)\).

For the **flattened strip**, \(\kappa=0\), so \(\varepsilon_{0,\rm flat}=(b_-+rb_+)/(1+r)\). The applied couple, in the stated section-moment convention, is
\[
\boxed{M_{\rm flat}=-M_T=-E_-h^2\frac{r}{1+r}\Delta
=-D_{\rm eff}\kappa_{\rm free}.}
\]
The strip exerts the opposite couple on the fixture. At fixed \(E_-,h,b_\pm\), as \(r\to0\) both the free curvature and the flattening moment vanish. As \(r\to\infty\), the curvature vanishes but the flattening moment tends to \(-E_-h^2\Delta\ne 0\). The difference is that \(D_{\rm eff}\sim E_+h^3/12\) diverges in the second limit.

Here \(D_{\rm eff}\) is the bending rigidity **at zero axial force**, equivalently \(\int E(z)(z-B/A)^2\,dz\), not the rigidity \(D\) at fixed interface strain. The model assumes perfect bonding, a common Euler–Bernoulli strain profile, and a pure couple that holds the interior flat without imposing any axial force or prescribed extension. A fixture that also prevents axial extension gives a different reaction. The infinite-modulus result is a limit of this linear beam model away from the ends; it makes no claim about local fixture stresses.

</details>

**Independent check.** With weighted centroid \(z_c=h(r-1)/(2(1+r))\), expand the strain around \(z_c\) and minimize \(\tfrac12\int E(\varepsilon-b)^2dz\). Extension and curvature decouple. The thermal first moment about \(z_c\) is \(h\,\Delta\) times the reduced axial stiffness \((hE_-)(hE_+)/(hE_-+hE_+)\). The mechanical second moment decomposes into each layer's own \(h^3 E_i/12\) and the positive parallel-axis term \(h^3 E_-E_+/(E_-+E_+)\). These reproduce both equations. In fact \(\kappa_{\rm free}(r)=\kappa_{\rm free}(1/r)\) but \(|M_{\rm flat}(r)|/|M_{\rm flat}(1/r)|=r\) when \(E_-\) is fixed. At \(r=100\) and \(0.01\) the identical normalized free curvature is \(0.1052539\), whereas normalized couple magnitudes are \(0.990099\) and \(0.00990099\).

**Negative controls and scope.** At \(b_+=b_-\) the force-free straight strip has no thermal stress. In contrast, imposing both \(\kappa=0\) and \(\varepsilon_0=0\) creates \(N=-T,\ M=-U\) about the interface; shifting the moment origin then matters because \(N\) need not vanish. Fixing the interface strain is not the stated pure-couple boundary condition. The beam model excludes end stresses, transverse constraint effects, debonding and changes of section modulus with temperature. No first-answer failure, feature change, apparatus data, or Lean verification.

### D90 — Zero steady reflection is not optimal pulse storage

**Source and baseline.** [Bader et al., *Efficient coupling to an optical resonator by exploiting time-reversal symmetry*](https://arxiv.org/abs/1309.6167) investigate coupling with finite-duration rising pulses. The model below treats inaccessible decay as an internal-loss port; it does not interpret the paper's measured efficiency as a general identity. Draft #28 baseline: 3848a14153bcd9733d6bf10a9b36b6ed80543e87b94abc6e66da358c1061779e.

<details><summary>Exact blind input</summary>

A resonant single-mode cavity has a single accessible port with external energy-decay rate κe>0, and internal loss κi≥0. In a rotating frame its complex amplitude satisfies da/dt=−(κe+κi)a/2+sqrt(κe)s(t), while reflected amplitude is s_out=s−sqrt(κe)a. Stored energy is |a|² and incident power is |s|². The cavity is empty at t=−T, and a pulse on [−T,0] has fixed incident energy Ein>0; no other drive. Derive the maximum stored energy fraction at t=0 and all optimizing pulses. Does the optimizer make reflection vanish throughout the loading interval; in what limit or under what additional condition is that intuition valid? Contrast maximum storage with zero steady reflected power on resonance, and use an energy-balance or limiting check. No bandwidth or peak-power constraint.

</details>

<details><summary>Unedited first solver answer</summary>

Let \(\kappa=\kappa_e+\kappa_i\) and \(T>0\). The cavity amplitude at the end of the pulse is
\[
a(0)=\sqrt{\kappa_e}\int_{-T}^0 e^{\kappa t/2}s(t)\,dt.
\]
By Cauchy–Schwarz, the maximum stored energy fraction is
\[
\boxed{\frac{|a(0)|^2_{\max}}{E_{\rm in}}
=\frac{\kappa_e}{\kappa}(1-e^{-\kappa T}).}
\]
Equality holds exactly for the rising exponentials
\[
s(t)=e^{i\phi}\sqrt{\frac{\kappa E_{\rm in}}{1-e^{-\kappa T}}}\,e^{\kappa t/2},
\qquad -T\le t\le 0,
\]
up to arbitrary constant phase \(\phi\) and changes on sets of measure zero.

**Maximum storage does not generally mean zero reflection.** For the optimal pulse,
\[
\frac{s_{\rm out}(t)}{s(t)}
=\frac{\kappa_i}{\kappa}+\frac{\kappa_e}{\kappa}e^{-\kappa(t+T)}.
\]
The cavity starts empty, so initially it cannot cancel the incident field. In the long-pulse limit, at fixed time relative to the pulse end, the reflected amplitude fraction tends to \(\kappa_i/\kappa\). Thus the optimizer becomes reflectionless for a lossless cavity driven by a rising exponential from the infinite past. More generally, exact cancellation requires \(s=\sqrt{\kappa_e}a\), which forces \(\dot a=(\kappa_e-\kappa_i)a/2\). Starting from an empty cavity at finite time gives only the zero solution; a suitably preloaded cavity can instead follow this cancellation trajectory.

**Zero steady reflection is a different criterion.** A constant resonant drive gives \(s_{\rm out}/s=(\kappa_i-\kappa_e)/\kappa\) in steady state, so reflection vanishes at critical coupling, \(\kappa_e=\kappa_i\). The incident power then goes entirely into internal loss, not into increasing the stored energy. At that same coupling the optimal long pulse stores only half its incident energy.

The balance
\[
\frac{d}{dt}|a|^2=|s|^2-|s_{\rm out}|^2-\kappa_i|a|^2
\]
checks both conclusions. In particular, with no internal loss the optimal finite pulse reflects exactly the fraction \(e^{-\kappa_e T}\), which vanishes as \(T\to\infty\).

</details>

**Independent check.** Let \(k(t)=\sqrt{\kappa_e}e^{\kappa t/2}\). Decompose the input into its projection on \(k\) and an orthogonal remainder in the pulse's energy inner product. The remainder contributes exactly zero to the terminal amplitude, so spending any part of the energy on it strictly loses terminal storage. Integrating the power balance for the long optimal pulse gives the incident-energy fractions \(\kappa_e/\kappa\) stored, \((\kappa_i/\kappa)^2\) reflected, and \(\kappa_i\kappa_e/\kappa^2\) internally dissipated during loading; they sum to one. As a finite check, for \(\kappa_e=\kappa_i=1,T=2\) and unit input energy, the stored fraction is \(0.49084218\); midpoint integration over 10,000 steps gives \(0.29189363\) reflected and \(0.21726419\) internally lost. The balance closes to \(4\times10^{-9}\).

**Premises and negative controls.** Emptiness at finite start is crucial: the zero-output differential equation then has only the zero trajectory, regardless of pulse shape. A preloaded cancelling drive need not optimize the empty-start problem, and neither need a steady critically coupled drive with zero reflection. The lossless case has no zero steady reflection at positive external coupling but can approach full loading as \(T\) grows. The model assumes constant rates, resonance, a linear single mode, no other coherent input, and temporally unconstrained incident amplitude in \(L^2\). Stored energy is measured before ringdown, not eventual absorption into the loss channel. No first-answer failure, feature change, apparatus data, or Lean verification.

### D91 — A coating neutral to a uniform temperature gradient is visible to a quadrupole

**Practical question.** Can a single isotropic coating that hides an inclusion from a uniform heat-flow measurement also hide it from a curved incident temperature field? The physical starting point is the Hashin coated-sphere example of neutrality to a uniform field, discussed by [Bolaños and Vernescu](https://doi.org/10.1098/rsos.140394). This test examines a different incident field under the same transmission model.

<details>
<summary>Exact blind prompt</summary>

An infinite isotropic thermal conductor of conductivity k0 contains a concentric spherical inclusion: the core 0&lt;r&lt;a has conductivity k1 and the shell a&lt;r&lt;b has conductivity k2. All conductivities are positive, 0&lt;a&lt;b, there are no sources, and temperature and normal heat flux are continuous across both interfaces. For two separate experiments the imposed background at infinity is Tinc = r^l P_l(cos theta), first l=1 and then l=2 (unit amplitude; the difference from Tinc tends to zero). Find the exterior scattered coefficient in each case, in the convention T−Tinc = A_l (b/r)^(l+1) b^l P_l(cos theta) for r&gt;b. Choose k0 so that the exterior perturbation in the first experiment is identically zero. Can that same choice also make the second experiment neutral for a nontrivial core/shell contrast? Give a proof covering both signs of k1−k2, not only an example.

</details>

<details>
<summary>Unedited first response (independent solver)</summary>

Let \(x=a/b\), \(d=k_1/k_2-1>-1\), and define the effective conductivity for the \(l\)-th spherical harmonic by
\[
K_l=k_2\left[1+
\frac{d\,x^{2l+1}}{1+\frac{l}{2l+1}d(1-x^{2l+1})}\right].
\]
Then the scattered coefficients in the requested convention are
\[
A_1=\frac{k_0-K_1}{2k_0+K_1},
\qquad
A_2=\frac{2(k_0-K_2)}{3k_0+2K_2}.
\]
Dipole neutrality fixes \(k_0=K_1\). This also gives quadrupole neutrality **only if \(k_1=k_2\)**. In fact, after setting \(k_0=K_1\), the sign of \(A_2\) is the sign of \(k_1-k_2\).

To derive the formulas, suppress the \(P_l(\cos\theta)\) factor and write the radial solutions in the core and shell as \(Cr^l\) and \(Br^l+Dr^{-l-1}\), respectively. Continuity of temperature and of \(k\partial_r T\) at \(a\) gives
\[
D=B a^{2l+1}q_l,\qquad
q_l=\frac{l(k_2-k_1)}{l k_1+(l+1)k_2}.
\]
The shell flux-to-temperature ratio at \(b\) is therefore \(lK_l/b\), with
\[
K_l=k_2\frac{1-\frac{l+1}{l}q_l x^{2l+1}}{1+q_l x^{2l+1}},
\]
which simplifies to the expression above. At \(b\) the exterior temperature and radial derivative, with the same harmonic suppressed, are \(b^l(1+A_l)\) and \(b^{l-1}[l-(l+1)A_l]\). Thus
\[
k_0[l-(l+1)A_l]=lK_l(1+A_l),
\]
giving both coefficients.

For strict noncoincidence, set \(u=x^3\), \(v=x^5\). The sign of \(K_1-K_2\) is the sign of
\[
d\left[u-v+dB_*\right],
\qquad B_*=\frac25u(1-v)-\frac13v(1-u),
\]
because the two denominators defining \(K_1,K_2\) are positive. Since \(0<v<u<1\), we have \(B_*>0\). For every \(d>-1\),
\[
u-v+dB_*>u-v-B_*=\frac{x^3}{15}(9-10x^2+x^5)>0.
\]
The last polynomial is zero at \(x=1\) and strictly decreasing on \((0,1)\), since its derivative is \(5x(x^3-4)\). Hence \(K_1-K_2\) has the sign of \(d\) for either sign of the contrast, and it vanishes only when \(d=0\).

</details>

**Independent check.** With \(r/b\) as radial variable, impose the four interface equations directly on amplitudes \(C,B,D,A_l\), including continuity of \(k\partial_r T\). The core boundary eliminates the singular shell amplitude with \(D/B=-l(k_1-k_2)x^{2l+1}/[lk_1+(l+1)k_2]\); the two outer equations then give the reported coefficient. For the strict comparison, clearing denominators and dividing the contrast out gives the positive factor \(x^3[(1-x^2)+d(6-5x^2-x^5)/15]\). At the smallest limiting contrast \(d=-1\) the bracket is \((9-10x^2+x^5)/15>0\); its slope as a function of \(d\) is positive on \(0<x<1\). Solving the four equations numerically with pivoting on 210 cases (\(x=0.15,0.25,0.5,0.7,0.95\); \(k_1=0.04,0.15,0.5,1,2,10,100\); \(k_2=0.2,1,3\); \(l=1,2\)) agreed with the closed forms within \(6\times10^{-16}\) absolute error.

**Premises and negative controls.** Replacing the entire inclusion with a homogeneous sphere of conductivity \(K_1\) is exact for the exterior dipole experiment, but would incorrectly predict quadrupole neutrality at \(k_0=K_1\). For \(x=1/2,k_2=1\), the tuned dipoles have \(A_1=0\) in every case, while \(k_1=4,1/4,1\) give \(A_2\simeq 0.05509250,-0.03802443,0\), respectively. Rotating the uniform gradient cannot detect the contrast in this concentric isotropic model; changing the harmonic degree can. Strict non-neutrality does not guarantee a measurable signal: it decays as \(r^{-3}\) and vanishes as the contrast or core volume vanishes, or as the shell disappears. Assumptions are steady conduction, no sources in the transmission regions, perfect interfaces, and a single homogeneous isotropic shell; the result says nothing about multilayer coatings or transient heat flow. No first-answer failure, feature change, apparatus data, or Lean verification.

### D92 — Bounded thermistor heating does not rule out two stable temperatures

**Practical question.** A series resistor caps thermistor power, but does that guarantee a unique calibration temperature at each supply voltage? [Keskin's thermistor model](https://www.sciencedirect.com/science/article/pii/S0924424704006326) motivates the lumped heat balance. The exponential in temperature *rise* below is an idealized constitutive law, not a claim that a real thermistor obeys it over an unlimited range.

<details>
<summary>Exact blind prompt</summary>

A lumped thermistor has resistance R(T)=R0 exp[−a(T−Ta)] with R0,a&gt;0, thermal capacity C&gt;0, and heat-loss power G(T−Ta), G&gt;0. It is driven by an ideal DC voltage V&gt;0 through a temperature-independent series resistor Rs&gt;0. Only the power dissipated in the thermistor heats it. In this idealized model (law assumed for every T≥Ta), find the sharp threshold on Rs/R0 separating circuits that have a unique equilibrium for every V from circuits that can have two locally attracting equilibrium temperatures at the same V. Derive the equilibrium and local stability picture including equality at the threshold. Does any nonzero Rs ruling out unbounded temperature imply that bistability is impossible? Explain.

</details>

<details>
<summary>Unedited first response (independent solver)</summary>

Let \(x=a(T-T_a)\), \(r=R_s/R_0\), and \(b=aV^2/(GR_0)\). The thermistor dissipates \(V^2R/(R_s+R)^2\), so
\[
\dot x=\frac GC\left[b\,\frac{e^{-x}}{(r+e^{-x})^2}-x\right].
\]
Thus equilibria solve
\[
b=F_r(x):=x\frac{(r+e^{-x})^2}{e^{-x}},\qquad x\ge0,
\]
and the sign of \(\dot x\) is the sign of \(b-F_r(x)\). In particular a simple root is locally attracting exactly when \(F_r'(x)>0\).

Differentiation gives
\[
F_r'(x)=(r+e^{-x})e^x\big[(1+x)r+(1-x)e^{-x}\big].
\]
This is positive for \(x\le1\). For \(x>1\) its sign is the sign of \(r-h(x)\), where
\[
h(x)=e^{-x}\frac{x-1}{x+1},\qquad
\frac{h'(x)}{h(x)}=-1+\frac{2}{x^2-1}.
\]
The function \(h\) vanishes in the limits at \(1\) and \(+\infty\), and has its unique, nondegenerate maximum at \(x_*=\sqrt3\). The sharp threshold is therefore
\[
\boxed{r_*=(2-\sqrt3)e^{-\sqrt3}.}
\]

- **\(r>r_*\):** \(F_r\) strictly increases from zero to infinity, so every voltage gives one equilibrium, which is locally exponentially attracting.
- **\(r=r_*\):** \(F_r\) still strictly increases, but \(F_r'\) vanishes at \(x_*\). The equilibrium there, at \(b=F_r(x_*)\), attracts from both sides despite the zero linearization. Indeed \(h''(x_*)<0\), so \(F_r'(x)\) has a quadratic zero, and the first nonzero term of the dynamics about the equilibrium is a negative multiple of \((x-x_*)^3\). All other equilibria at this ratio are locally exponentially attracting.
- **\(0<r<r_*\):** Let \(x_-<x_+\) be the two solutions of \(r=h(x)\). Then \(F_r\) has a local maximum at \(x_-\) and a local minimum at \(x_+\). For \(F_r(x_+)<b<F_r(x_-)\), there are three equilibria: the lower and upper are attracting, and the middle is repelling. Outside the closed interval there is one attracting equilibrium. At each endpoint there is one simple attracting equilibrium and one double, semistable equilibrium: the local maximum attracts from below, and the local minimum attracts from above. Convert any endpoint \(b\) to voltage using \(V=\sqrt{GR_0b/a}\), and any equilibrium \(x\) to temperature using \(T=T_a+x/a\).

Every positive \(R_s\) bounds heating power by \(V^2/(4R_s)\), since \((R+R_s)^2\ge4RR_s\). Consequently \(T-T_a\) stays below or equal to \(\max\{T(0)-T_a,V^2/(4GR_s)\}\). This rules out unbounded heating at fixed voltage, not bistability: for \(0<r<r_*\) the upper attractor is a finite hot equilibrium that coexists with the finite cool one.

</details>

**Independent check.** At an equilibrium, the slope of the dimensionless heat-balance vector field (with time in units of \(C/G\)) is \(x(1-r e^x)/(1+r e^x)-1\). A positive slope therefore requires \(x>1\) and \(r e^x<(x-1)/(x+1)\); the tangency condition independently recovers \(r_*\simeq0.0474058944\). For \(r=r_*\) the nullcline is strictly increasing except for the single horizontal tangent, so its sign on both sides gives attraction without requiring linearization. The cubic term then predicts local relaxation of order \(t^{-1/2}\) rather than exponential relaxation at the degenerate equilibrium. Bisection directly in the heat balance at \(b=0.35\) gives \(x=0.58600405,\,2.07664588,\,4.25140279\) for \(r=0.02\); the corresponding slopes are approximately \(-0.455,+0.505,-1.715\). At the same \(b\) but \(r=0.06\), the sole root is \(x\simeq0.46382184\) with negative slope.

**Premises and negative controls.** A finite upper bound on the temperature is not a uniqueness test. Conversely, the zero slope at the exact threshold is not evidence of a second state or of instability. Ideal fixed current reverses the feedback: the heating becomes \(I^2 R(T)\), a decreasing function, and intersects the increasing cooling power once. This is a one-temperature model with instantaneous electrical response, fixed \(T_a,G\), a thermally isolated series resistor, and no material degradation. No first-answer failure, feature change, apparatus data, or Lean verification.

### D93 — A Faraday mirror compensates a static reciprocal link, not arbitrary changes between passes

**Practical question.** When is a round-trip polarizing beam splitter reading immune to fiber polarization changes, and what falls outside that guarantee? [Pistoni and Martinelli](https://doi.org/10.1364/OL.16.000711) experimentally investigated reciprocal-birefringence compensation in a retracing fiber. This test fixes the port conventions before distinguishing polarization, returned power, and an actual change between traversals.

<details>
<summary>Exact blind prompt</summary>

A coherent two-polarization optical link carries an input Jones vector u from port A to a remote reflector at B. Use paired reciprocal mode bases, such that for a static reciprocal single-mode fiber with forward Jones matrix J the reverse matrix is J^T, not J^†. J may be any invertible complex 2×2 matrix, including polarization-dependent loss. At B put an ideal Faraday mirror represented in these bases by F=[[0,−1],[1,0]]. A PBS at A transmits one fixed linear polarization and routes its orthogonal polarization to a return detector. What round-trip Jones matrix does the link have? What is and is not compensated, and would saying that the return equals the Hermitian-orthogonal state for every elliptical launch be correct in these coordinates? Finally, if the fiber changes during the round trip and the two traversals are described by J_f and J_b^T with J_b not necessarily equal to J_f, give a necessary and sufficient condition for exact compensation for all launch states and a counterexample with lossless matrices.

</details>

<details>
<summary>Unedited first response (independent solver)</summary>

The round-trip Jones matrix is \(J^T FJ=(\det J)F\). In fact,
\[
\begin{pmatrix}a&c\\ b&d\end{pmatrix}
\begin{pmatrix}-c&-d\\ a&b\end{pmatrix}
=\begin{pmatrix}0&-(ad-bc)\\ ad-bc&0\end{pmatrix}.
\]
Thus the normalized return has the same polarization as \(Fu\), independently of the static reciprocal fiber. If the PBS launches its first linear eigenpolarization \(e_1\), the return is \((\det J)e_2\), so an ideal PBS routes all *surviving* return power to the detector. Polarization-dependent loss no longer distorts the normalized round-trip Jones state, but lost power is not recovered: for singular values \(s_1,s_2\), the round-trip power factor is \(|\det J|^2=s_1^2s_2^2\). The determinant’s scalar phase is not compensated either.

In these coordinates, \(Fu\) is **not** generally Hermitian-orthogonal to \(u\). The identity is \(u^TFu=0\), whereas for \(u=(a,b)^T\), \(u^\dagger Fu=\bar b a-\bar a b\), which need not vanish. The Hermitian-orthogonal state is represented by \(F\bar u\). For example \(u=(1,i)^T/\sqrt2\) satisfies \(Fu=-iu\). For a linear launch, where \(u\) is real up to phase, the two notions agree.

For unequal traversals,
\[
J_b^TFJ_f=(\det J_b)FJ_b^{-1}J_f.
\]
Exact polarization compensation for every launch therefore holds iff \(J_f=cJ_b\) for a nonzero scalar \(c\). Even if the requirement only specifies the output ray for each launch separately, it implies a common scalar: \(F^{-1}J_b^TFJ_f\) must preserve every line, so it is scalar (apply it to two basis vectors and their sum). For a lossless counterexample take \(J_f=I\) and \(J_b=F\), both unitary. Then \(J_b^TFJ_f=I\), so even the PBS’s linear launch returns in the original polarization rather than the detector’s orthogonal channel.

</details>

**Independent check.** The form \(w^TFu\) is alternating and transforms by the determinant; reciprocal propagation pulls back precisely this bilinear form. For a diagonal reciprocal retarder \(J=\operatorname{diag}(e^{i\delta},e^{-i\delta})\), the correct reverse rule gives \(J^TFJ=F\), while substituting \(J^\dagger\) gives off-diagonals \(-e^{-2i\delta},e^{2i\delta}\), generically changing rays. If only the backward traversal has that retardance, use \(u=(1,1)^T/\sqrt2\) at the PBS. The return in its launch channel is \(u^\dagger J_b^TFu=-i\sin\delta\), and the desired channel has power \(\cos^2\delta\). At \(\delta=0.1\) rad the launch channel contains \(0.99667\%\) of the returned power even though both passes are individually lossless. This diagnostic also shows why testing only \(e_1\) does not establish compensation for all states: the mismatched diagonal example still returns that particular input in the desired channel.

**Premises and negative controls.** Compensation means an undistorted return *ray relative to the known mirror action*; it does not guarantee the scalar phase or gain. Neither a circular-coordinate state that returns in the same ray, nor small measured leakage on just one linear input, contradicts the fixed-basis calculation. The two-mode coherent model omits depolarization, mode conversion out of the two-dimensional space, mirror imperfections and time dependence within each individual traversal. No first-answer failure, feature change, apparatus data, or Lean verification.

### D94 — Reversing thermal layers preserves DC resistance but not AC admittance

**Practical question.** Can a front-only thermal measurement tell which layer faces the probe, when static through-thickness resistance cannot? The transfer-matrix setup follows the physical method used in [thermal quadrupole calculations for multilayer materials](https://www.sciencedirect.com/science/article/pii/S1290072914000416). Here the diagnostic is the *difference* on reversal with a fixed-temperature rear face.

<details>
<summary>Exact blind prompt</summary>

Two homogeneous solid layers, thicknesses L1,L2&gt;0, conductivities k1,k2&gt;0 and volumetric heat capacities c1,c2&gt;0, form a one-dimensional composite slab. The interface has perfect thermal contact, no internal generation, and lateral losses are absent. The rear face is an ideal bath with zero temperature perturbation. At the front prescribe a unit-amplitude sinusoidal temperature perturbation with time convention exp(i omega t), and measure complex heat flux entering the slab (per area). Compare front thermal admittances Y12 and Y21 when either layer is at the front, with all other conditions the same. Is the order invisible because the DC thermal resistance is the same? Derive the first nonzero low-frequency order difference (including its sign convention), and give a necessary and sufficient condition for the two orders to be exactly indistinguishable by this front experiment at every frequency. Justify sufficiency at every frequency, not only for the low-frequency term.

</details>

<details>
<summary>Unedited first response (independent solver)</summary>

Let \(q=-kT'\) be positive into the slab, and suppress the factor \(e^{i\omega t}\). For layer \(j\), set \(\gamma_j^2=i\omega c_j/k_j\), \(a_j=\cosh(\gamma_jL_j)\), and \(s_j=\sinh(\gamma_jL_j)\). The right-to-left transfer matrix for \((T,q)\) is
\[
M_j=\begin{pmatrix}
a_j&s_j/(k_j\gamma_j)\\
k_j\gamma_js_j&a_j
\end{pmatrix}.
\]
Since the rear temperature is zero, the front admittance for order \(12\) is \((M_1M_2)_{22}/(M_1M_2)_{12}\). The denominator is common to both orders:
\[
B=a_1s_2/(k_2\gamma_2)+a_2s_1/(k_1\gamma_1).
\]
Thus
\[
Y_{12}-Y_{21}=
\frac{s_1s_2}{B}\left(\frac{k_1\gamma_1}{k_2\gamma_2}
-\frac{k_2\gamma_2}{k_1\gamma_1}\right).
\]
Here \(B\ne0\) for real \(\omega\): otherwise there would be a nonzero solution with both endpoint temperatures zero, whereas integration by parts and continuity of temperature and flux at the interface give \(-\int k|T'|^2=i\omega\int c|T|^2\), forcing \(T=0\).

Writing \(R_j=L_j/k_j\) and \(C_j=c_jL_j\), the expansion is
\[
Y_{12}-Y_{21}=i\omega\frac{C_1R_2-C_2R_1}{R_1+R_2}+O(\omega^2)
=i\omega\frac{L_1L_2(k_1c_1-k_2c_2)}{k_1k_2(R_1+R_2)}+O(\omega^2).
\]
The DC value is \(1/(R_1+R_2)\) for both. With the stated flux and time conventions, the imaginary part of the difference at small positive frequency has the sign of \(k_1c_1-k_2c_2\), unless it vanishes identically.

The orders are indistinguishable at every frequency exactly when the thermal effusivities \(\sqrt{k_jc_j}\) are equal. Necessity follows from the linear term and strictly positive thicknesses. Sufficiency follows from the exact formula: using a common square root, \(k_j\gamma_j=\sqrt{i\omega}\sqrt{k_jc_j}\), so the difference vanishes identically at nonzero frequency, and the DC values already agree.

</details>

**Independent check.** With \(s=i\omega\), differentiating the heat equation at \(s=0\) and integrating by parts with the zero-frequency profile \(T_0\) gives \(dY/ds|_0=\int c T_0^2\,dx\). In thermal resistance coordinate \(r(x)=\int_0^x dx'/k(x')\), \(T_0=1-r/(R_1+R_2)\). Reversing the stack and reflecting back onto the original coordinate replaces \(T_0\) by \(1-T_0\); subtracting the squared profiles yields the same coefficient. For \((k_1,c_1,L_1)=(2,3,1.2)\), \((k_2,c_2,L_2)=(0.8,1.1,0.6)\), the predicted coefficient is \(1.70666667\). Direct multiplication at \(\omega=10^{-4}\) gives a real difference \(8.0782\times10^{-9}\) and an imaginary difference \(1.7066666618\times10^{-4}\). Changing only \(c_2\) to \(7.5\) matches the effusivities without matching the diffusivities, and gives zero difference to roundoff through \(\omega=0.7\). Analytically, in the matched case the two transfer matrices are exponentials of scalar multiples of the same matrix, so they commute.

**Premises and negative controls.** Equality of series resistances only controls DC. Matching diffusivities \(k/c\) is not the criterion: e.g. \(k_1=c_1=1,\ k_2=c_2=2\) gives the same diffusivity but different effusivities. The leading order-dependent signal is in quadrature under the specified time convention, so a measurement of the real part alone does not see it at linear order. The result concerns linear one-dimensional conduction, positive thicknesses, ideal contact, prescribed front temperature, and an ideal rear bath. No first-answer failure, feature change, apparatus data, or Lean verification.

### D95 — A nonzero attachment can leave the first two string frequencies unchanged

**Practical question.** Is matching two low resonances a reliable way to verify that a string has no added mechanical load? The fixed-end half-sine construction is the same one used in [Bachelet's analysis of a point-loaded string](https://www.giovannibachelet.it/MS2005/settimana_07/varie_su_corda_vibrante/string_difficile.pdf). Here a midpoint spring is added in parallel with the attachment's inertia.

<details>
<summary>Exact blind prompt</summary>

A uniform taut string of length L, tension S, and linear density rho has fixed ends and undergoes small transverse vibrations with no damping. At its midpoint, a point mass m&gt;0 moves with the string, and an ideal transverse spring of stiffness K&gt;0 connects this same point to a fixed support. Assume the attachment does not change the equilibrium tension. Can the first two eigenfrequencies, ordered by size, both be exactly the same as those of the unloaded string for a nonzero attachment? Derive the midpoint jump condition, find the tuning if it exists, and determine which of the first three frequencies first detects the attachment at that tuning. Give an exact interval for that shifted frequency, valid for every finite positive m, and justify the ordering rather than assuming a midpoint node cannot be overtaken by another mode.

</details>

<details>
<summary>Unedited first response (independent solver)</summary>

Yes. The unique tuning is \(K=m(\pi c/L)^2\), where \(c=\sqrt{S/\rho}\). The first two frequencies stay at \(\pi c/L\) and \(2\pi c/L\); the third shifts into the sharp interval \((2\pi c/L,3\pi c/L)\).

Writing the mode as \(u(x)e^{i\omega t}\), continuity at \(a=L/2\) and Newton’s law give
\[
S(u'(a+)-u'(a-))=(K-m\omega^2)u(a).
\]
Set \(z=\omega L/(2c)\). At each \(z=n\pi\), the two half-string solutions have zero midpoint displacement and derivative continuity fixes their relative amplitude, yielding one nodal eigenmode. Away from those points the fixed-end half-sines and the jump condition give
\[
\frac{4S}{L}z\cot z+K-m(2c/L)^2z^2=0.
\]
This expression decreases strictly on each interval between poles, since \((z\cot z)'=(\sin z\cos z-z)/\sin^2z<0\). It crosses zero exactly once on each interval: the first has positive left limit \(4S/L+K\), and all subsequent intervals have limits \(+\infty\) and \(-\infty\). No nonpositive \(\omega^2\) can occur, by positivity of the string-plus-spring energy. Hence the first root precedes the node at \(\pi\), and the next root follows it.

Setting the first root to \(\pi/2\) gives the stated tuning. The expression at \(3\pi/2\) is then strictly negative, so its second root lies strictly between \(\pi\) and \(3\pi/2\). The upper endpoint is approached as \(m\to0^+\) and the lower as \(m\to\infty\), with the tuning maintained.

</details>

**Independent check.** At the proposed tuning, the Rayleigh quotient minus the bare fundamental squared is
\[
\frac{S\int_0^L |u'|^2\,dx-(\pi c/L)^2\rho\int_0^L |u|^2\,dx}
{\rho\int_0^L|u|^2\,dx+m|u(a)|^2}\ge0,
\]
with equality for the bare fundamental. This independently verifies both the value and the position of the first frequency. For the next non-nodal frequency let \(\eta=m/(\rho L)\). Its equation on \((\pi,3\pi/2)\) reads \(\cot z=\eta(z-\pi^2/(4z))\); the left side decreases from infinity to zero, the right increases and is positive there. Bisection gives \(\omega_3/\omega_1=2.99733631,2.76972902,2.21987200,2.00269583\) for \(\eta=0.001,0.1,1,100\), respectively. The mode at \(z=\pi\) is nodal, not the limit attained by the third mode for any finite mass.

**Premises and negative controls.** The first frequency is unchanged because spring and inertial forces cancel at that frequency, not because the midpoint is a node. The second mode actually has a node and is unaffected for any \(m,K\) here. With only the point mass and no spring, the bare fundamental as a trial mode already gives a strict frequency decrease. At the tuned attachment, the retained first eigenfunction has added modal inertia, so identical eigenfrequencies do not imply identical forced-response amplitudes. The model assumes a point attachment, perfect fixed ends, unchanged uniform tension, no bending stiffness and no damping; a third resonance can be informative only if the apparatus excites and observes it. No first-answer failure, feature change, apparatus data, or Lean verification.

### D96 — Identical mean conductivity does not make differently oriented laminates equivalent

**Source and scope.** [Alali and Milton, Effective conductivities of thin-interphase composites](https://doi.org/10.1016/j.jmps.2013.08.022) uses a periodic cell and a perfect-interface reference to study thin interphases. This blind task uses only the perfect-interface, anisotropic cell model, with no interphase correction. Trial baseline: 281a3b95a493362a276b2a2d21a11579adba1d62eb32d59caa251912640f4101 on Draft #28. The solver had no tools, reference or additional clues.

<details>
<summary>Exact blind prompt</summary>

Solve the following problem independently and return your complete derivation. Do not use tools or outside references.

A 2D periodic conducting material consists of equal-width layers of two phases with conductivity matrices K± = [[a, ±b], [±b, c]] in laboratory x,y coordinates, where a,c>0 and b²<ac. There is perfect electrical contact and no interfacial resistance. Define the effective conductivity by imposing a macroscopic electric field via an affine potential plus a periodic corrector and averaging the current. Compare two samples made with identical phases and fractions: sample X has interfaces normal to x, sample Y has interfaces normal to y. Derive both full effective conductivity matrices from the local equations; explain whether and when a measurement along x alone distinguishes the samples, and whether the arithmetic mean of the tensors predicts that result. Include a concrete numerical check and distinguish cell-scale effective response from any assertion about finite electrodes.

</details>

<details>
<summary>Verbatim first solver answer</summary>

The two laminates have different effective tensors:
\[
K_{\rm eff}^{X}=
\begin{pmatrix}a&0\\0&c-b^2/a\end{pmatrix},
\qquad
K_{\rm eff}^{Y}=
\begin{pmatrix}a-b^2/c&0\\0&c\end{pmatrix}.
\]

Write the potential as \(u(\mathbf r)=-\bar{\mathbf E}\cdot\mathbf r+\phi(\mathbf r)\), with \(\phi\) periodic, so \(\mathbf E=\bar{\mathbf E}-\nabla\phi\), \(\mathbf J=K\mathbf E\), and \(\nabla\cdot\mathbf J=0\). Let \(s=\pm1\) label the layers, with \(\langle s\rangle=0\). At perfect interfaces the tangential field and normal current are continuous. For each laminate, constructing a corrector depending only on the normal coordinate suffices: the resulting field must be the cell solution, since the difference of any two periodic correctors has zero energy by testing its equation against itself, and \(K\) is positive definite.

**Sample X.** Take \(\phi=\phi(x)\). Then \(E_y=\bar E_y\), and conservation fixes \(J_x=q_x\) throughout the cell. In each layer,
\[
q_x=aE_x+sb\bar E_y,\qquad
E_x=\frac{q_x}{a}-\frac{sb}{a}\bar E_y.
\]
Averaging gives \(q_x=a\bar E_x\). The other current component is
\[
J_y=sbE_x+c\bar E_y
=\frac{sb}{a}q_x+\left(c-\frac{b^2}{a}\right)\bar E_y.
\]
The signed term averages to zero. The constructed normal field has the prescribed mean, so its deviation from that mean integrates to a periodic corrector.

**Sample Y.** Take \(\phi=\phi(y)\). Now \(E_x=\bar E_x\), and \(J_y=q_y\) is constant. Thus
\[
E_y=\frac{q_y}{c}-\frac{sb}{c}\bar E_x,\qquad
q_y=c\bar E_y,
\]
where the second equality follows by averaging. The longitudinal current is
\[
J_x=a\bar E_x+sbE_y
=\left(a-\frac{b^2}{c}\right)\bar E_x+\frac{sb}{c}q_y.
\]
Again the signed term averages to zero, and the normal field defines a periodic corrector.

**What an \(x\)-only measurement sees.** For nonzero imposed \(\bar E_x\), the measured ratio \(\bar J_x/\bar E_x\) is \(a\) for X and \(a-b^2/c\) for Y. They differ exactly when \(b\ne0\). Because both effective tensors are diagonal and positive definite, setting \(\bar E_y=0\) or imposing zero *average* transverse current gives the same result. The arithmetic mean \((K_++K_-)/2=\operatorname{diag}(a,c)\) predicts no difference. It happens to get X’s \(x\)-response right, but misses the layerwise transverse field in Y, whose sign reverses together with the off-diagonal conductivity. Their product therefore does not cancel.

For example, take \(a=4,c=3,b=2\) and \(\bar{\mathbf E}=(1,0)\). In X the layer currents are \((4,\pm2)\), with mean \((4,0)\). In Y the fields are \((1,\mp2/3)\), making the current \((8/3,0)\) in both layers. The full tensors are \(\operatorname{diag}(4,2)\) and \(\operatorname{diag}(8/3,3)\), whereas their common phase arithmetic mean is \(\operatorname{diag}(4,3)\).

These are periodic cell responses, not predictions for arbitrary finite electrodes. Electrode geometry, edge conditions, and the number and termination of layers can change a finite specimen’s voltage-to-current ratio. For instance, the solution for X has zero *average* transverse current but nonzero transverse current within each layer, so it does not directly satisfy pointwise insulation on a finite \(y\)-edge.

</details>

**Independent variational check.** In X, average the periodic trial field along \(y\); convexity of \(E^\mathsf{T}K(x)E\) cannot increase its energy under this averaging. The remaining admissible fields have components \((E_x+w(x),E_y)\), with \(\langle w\rangle=0\). Their energy is
\[
 a\langle(E_x+w+sbE_y/a)^2\rangle+(c-b^2/a)E_y^2.
\]
The lower bound \(aE_x^2+(c-b^2/a)E_y^2\) is attained by \(w=-sbE_y/a\). Averaging along \(x\) for Y yields the swapped argument; the square term is \(c\langle(E_y+w+sbE_x/c)^2\rangle\). With \((a,c,b)=(3,5,2)\) and \(\bar E=(1,0)\), the minimized energies are respectively \(3\) and \(11/5\); for Y the sign-changing transverse field has magnitude \(2/5\) and the normal current vanishes in each layer. Both tensors are positive and have determinant \(ac-b^2\).

**Premises and negative controls.** The contrast needs correlations between local fields and phase orientation; zero mean of the off-diagonal entries is insufficient. With \(b=0\) both become \(\operatorname{diag}(a,c)\) and the contrast vanishes exactly. The periodic \(x\)-response is not a finite-electrode prediction: X can carry locally nonzero transverse current with zero mean. Correct first answer, no system change, no Lean check, and no apparatus measurements.

### D97 — A rigid lid predicts the slow interface speed, not the leading instantaneous surface signal

**Source and scope.** [Duchêne, On the rigid-lid approximation for two shallow layers of immiscible fluids with small density contrast](https://arxiv.org/abs/1309.3115) analyzes the slow/fast decomposition for the shallow-water system. This only tests the linear initial-value calculation and which observable is retained. Trial baseline: 7d561e6094c353eddc8f49178fd3cf3980b49ae84ed7d01aa48e39752b899ca9 on Draft #28. The solver did not receive the source or use tools.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references, and return the complete derivation.

In a flat-bottom two-layer inviscid fluid with a free surface, upper depth h1, lower depth h2, and densities rho1<rho2, use the linear hydrostatic shallow-water model without surface tension. Let eta be upward free-surface displacement, zeta upward interface displacement, and take a single nonzero horizontal Fourier mode. Initially eta=0, zeta=A cos(kx), and both layer velocities vanish. Derive the two mode speeds and the exact time dependence of eta. In the limit delta=1-rho1/rho2 -> 0 at fixed positive depths, does the faster mode become negligible compared with the slower mode in (i) the interface displacement and (ii) the surface displacement? Explain whether a rigid-lid model that gets the slow speed right can predict the leading nonzero surface signal. Give a numerical or analytic negative control, and say what approximation is being made.

</details>

<details>
<summary>Verbatim first complete solver answer</summary>

The thickness perturbations are \(\eta-\zeta\) and \(\zeta\). With \(r=\rho_1/\rho_2=1-\delta\), the linearized continuity and momentum equations are
\[
(\eta-\zeta)_t=-h_1u_{1x},\quad \zeta_t=-h_2u_{2x},\qquad
u_{1t}=-g\eta_x,\quad u_{2t}=-g(r\eta_x+\delta\zeta_x).
\]
Consequently \((\eta,\zeta)_{tt}^{T}=gM(\eta,\zeta)_{xx}^{T}\), with
\[
M=\begin{pmatrix}h_1+rh_2&\delta h_2\\rh_2&\delta h_2\end{pmatrix}.
\]
Its trace is \(H=h_1+h_2\) and determinant is \(\delta h_1h_2\). Thus
\[
\lambda_\pm=\frac{H\pm\sqrt{H^2-4\delta h_1h_2}}2,\qquad
c_\pm=\sqrt{g\lambda_\pm},\qquad\omega_\pm=|k|c_\pm.
\]
Write \(D=\lambda_+-\lambda_-\). Apply the projector \(P_+=(M-\lambda_-I)/D\) and its complement to the initial amplitude \((0,A)^T\). Since both time derivatives vanish initially, each projected amplitude evolves by its cosine:
\[
\eta=A\cos(kx)\frac{\delta h_2}{D}
       (\cos\omega_+t-\cos\omega_-t),
\qquad
\zeta=A\cos(kx)\big[b\cos\omega_+t+(1-b)\cos\omega_-t\big],
\quad b=\frac{\delta h_2-\lambda_-}{D}.
\]
At fixed positive depths, \(\lambda_-=\delta h_1h_2/H+O(\delta^2)\) and \(b=\delta h_2^2/H^2+O(\delta^2)\). So the fast interface amplitude is negligible relative to the slow one. The two surface amplitudes, in contrast, are exactly equal in magnitude and opposite initially, both of order \(\delta A\).

The rigid-lid condition gives zero total horizontal flux for the nonzero Fourier mode. Writing the lid pressure perturbation as \(p\), momentum becomes \(u_{1t}=-p_x/\rho_1\), \(u_{2t}=-p_x/\rho_2-g\delta\zeta_x\). Eliminating \(p\) gives \(c_{\rm lid}^2=g\delta h_1h_2/(h_1+rh_2)\), which agrees with the leading \(c_-^2\). But this does not recover the leading instantaneous surface signal. At a crest and \(t=\pi/\omega_+\), the exact solution gives \(\eta/(A\delta)\to-2h_2/H\); the lid gives zero, and keeping only the exact slow contribution gives \(-h_2/H\), also failing the initially flat surface condition. A fast-time average is a different observable.

These results use linear small-amplitude, hydrostatic long-wave dynamics, neglecting viscosity and surface tension. The stated asymptotics are in small density contrast, and expanding the cosine phases at fixed time is not a uniform approximation over arbitrary times.

</details>

**Independent check.** Eliminate the interface amplitude from the two Fourier-mode acceleration equations. The surface amplitude \(F\) then solves \(F''''+gk^2 H F''+g^2 k^4\delta h_1h_2 F=0\). Directly from the continuity and momentum equations, the initial data are \(F=F'=F'''=0\) and \(F''=-gk^2\delta h_2 A\). The zero initial surface and vanishing odd derivatives force opposite cosine coefficients; the acceleration fixes the common magnitude. As a numerical check with \(g=h_1=h_2=|k|=1\) in the reduced equations and \(\delta=0.04\), the two squared speeds are \(0.02020410289\) and \(1.97979589711\). The faster-mode fraction of the initial interface amplitude is \(0.01010205144\) but the two signed surface coefficients are \(+0.02041241452A\) and \(-0.02041241452A\). The values are nondimensional algebra checks, not an assertion of long-wave accuracy at \(|k|h_i=1\); the same modal fractions hold for any nonzero \(k\) within this model.

**Premises and negative controls.** The claim concerns a flat initial surface and motionless layers, a hydrostatic long-wave approximation, a nonzero single Fourier mode, and a surface observable resolved on the fast timescale. In the same linear equations, instead prescribing an initial displacement in the slow eigenspace, still with zero velocities, removes the fast contribution exactly; initial data matter. Fast-time averaging, an instantaneous surface gauge, and the slow speed are different targets. The first answer was correct. No feature change, Lean check, or apparatus measurement.
