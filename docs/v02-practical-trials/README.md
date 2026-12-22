# D98 — A one-way passive two-port can emit correlated thermal noise

Companion to [the v0.2 practical checkpoint](../V02_PRACTICAL_CHECKPOINT.md). Primary reference: [Bosma, On the theory of linear noisy systems](https://doi.org/10.6100/IR109175). This tests the classical single-frequency covariance calculation, not the derivation of reservoir equilibrium or quantum noise. Baseline: 314fe332495dbcf63af0b29370ba1c72cb9f08dcb6c452e46be82eb499d37f1a. No tools, clues or sources were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references, then return a complete derivation.

An ideal matched two-port microwave isolator transmits port 1 to port 2 with unit amplitude and blocks the reverse wave. Use power-normalized traveling waves and the classical narrowband regime, with independent matched source noises at temperatures T1 and T2. The device is passive, linear and time invariant, all its hidden loss ports are at temperature Td, and a lossless scattering description exists after including those ports. Derive the observable output noise covariance in terms of the measured external S for a general passive two-port. Specialize to the ideal isolator, including whether the opposite port receives the blocked wave's noise and whether a noiseless device model can be consistent at common temperature. Then test a reflective one-way two-port S=[[1/3,0],[2/3,1/3]]: is modeling the device as two independent output noise sources adequate, and what does a differential output combiner (b1-b2)/sqrt(2) see with cold inputs? Distinguish incident, reflected, and internally emitted power, and make clear what the common hidden temperature assumption buys.

</details>

<details>
<summary>Verbatim first solver answer</summary>

Let \(a,b\in\mathbb C^2\) be the external incident and outgoing power-normalized waves, and \(h\) the incoming waves from the matched hidden reservoirs. Use one-sided noise power spectral densities per unit bandwidth. The first two rows of the lossless enlarged scattering description give
\[
b=Sa+Lh,\qquad SS^\dagger+LL^\dagger=I_2.
\]
The external and reservoir incident waves are independent, with \(\operatorname{Cov}(a)=k_{\mathrm B}\operatorname{diag}(T_1,T_2)\) and \(\operatorname{Cov}(h)=k_{\mathrm B}T_d I\). Hence
\[
\boxed{\operatorname{Cov}(b)=k_{\mathrm B}\left[
 S\operatorname{diag}(T_1,T_2)S^\dagger
 +T_d(I_2-SS^\dagger)\right].}
\]
These densities can be multiplied by the noise bandwidth in the narrowband approximation. The common hidden temperature is what makes the internal term identifiable from \(S\) alone: with unequal reservoir temperatures the term is \(k_{\mathrm B}L\operatorname{diag}(T_{d,j})L^\dagger\), and \(S\) fixes \(LL^\dagger\), not that weighted sum.

For the **ideal isolator**, \(S=\begin{pmatrix}0&0\\1&0\end{pmatrix}\), giving
\[
\operatorname{Cov}(b)=k_{\mathrm B}\operatorname{diag}(T_d,T_1).
\]
Port 2 receives port 1’s incident noise unchanged. A wave incident at port 2 is absorbed into the hidden channels, not reflected at port 2 or transmitted to port 1. Port 1 can nevertheless emit noise, but that radiation comes from the device reservoir, not from the blocked wave. At common temperature \(T\), the general formula gives \(k_{\mathrm B}TI_2\). A noiseless ideal isolator instead gives \(k_{\mathrm B}\operatorname{diag}(0,T)\), inconsistent with thermal equilibrium at positive \(T\).

For the **reflective one-way device**,
\[
S=\frac13\begin{pmatrix}1&0\\2&1\end{pmatrix},
\qquad
\operatorname{Cov}(Lh)=\frac{k_{\mathrm B}T_d}{9}
\begin{pmatrix}8&-2\\-2&4\end{pmatrix}.
\]
Independent internal sources assigned directly to the two outgoing ports reproduce the marginal powers but miss the negative cross-covariance. With cold inputs, the normalized differential output measures
\[
\operatorname{PSD}\!\left(\frac{b_1-b_2}{\sqrt2}\right)
=\frac{k_{\mathrm B}T_d}{18}(8+4+4)
=\frac89 k_{\mathrm B}T_d,
\]
rather than the independent-source prediction \(\frac23 k_{\mathrm B}T_d\).

For clarity, a unit **incident** wave at port 1 produces reflected power \(1/9\), transmitted power \(4/9\), and absorbed power \(4/9\). A unit incident wave at port 2 produces reflected power \(1/9\), zero transmitted power, and absorbed power \(8/9\). In contrast, the **internally emitted** powers per unit bandwidth at outgoing ports 1 and 2 are \(8k_{\mathrm B}T_d/9\) and \(4k_{\mathrm B}T_d/9\). Absorption is determined by the column deficits of \(S\), i.e. the diagonal of \(I-S^\dagger S\); emission is determined by the row deficits, i.e. the diagonal of \(I-SS^\dagger\). They need not agree port by port in a nonreciprocal device.

</details>

**Independent check.** Take the hidden coupling columns \((\sqrt8/3,-1/(3\sqrt2))^\mathsf T\) and \((0,\sqrt{7/18})^\mathsf T\). Together with the measured external columns, the two rows are orthonormal and can be completed to a unitary. Their normalized difference has hidden squared coefficients \(25/36,7/36\), totaling \(8/9\); their normalized sum gives \(9/36+7/36=4/9\). Thus independent output noises would falsely give \(2/3\) to both. When the hidden temperatures differ, swapping the hidden columns while keeping temperatures fixed changes the differential PSD even though the external \(S\) does not change.

**Premises and negative controls.** A common temperature across all inputs restores uncorrelated equilibrium outputs, not independent device emission. The differential readout is a matched linear combination without feedback. “Cold” neglects incident classical noise relative to \(k_{\mathrm B}T_d\), not vacuum fluctuations. The first answer was correct; no software change, Lean verification or hardware measurement.

## D99 — Distinct X-ray spectra need not identify two materials

**Source and scope.** [Alvarez, Invertibility of the dual energy x-ray data transform](https://doi.org/10.1002/mp.13255) analyzes when spectral transmission resolves basis coefficients and how noise can be amplified. This trial only considers ideal single-ray, finite-bin normalized transmissions; weights include the instrument's known spectral response. Trial baseline: 26e3f604236c7bf17d3b576b856392c1230ef9daf2fa30f3c0f3e106b6389a29 on Draft #28. No tools or sources were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references and return a complete derivation.

For one ray in a two-material spectral X-ray experiment, the ideal normalized transmissions are I_j(x,y)=sum_i w_{ji} exp(−a_i x−b_i y), j=1,2, with x,y≥0, known a_i,b_i>0, all weights w_{ji}>0, and each row of weights summing to one. The energy bins i are ordered. Assume that the ratios a_i/b_i are strictly decreasing. Determine whether a strictly monotone ratio w_{2i}/w_{1i} is enough to make the joint map globally one-to-one, and justify the global step rather than only checking the local Jacobian. If the monotonic ratio condition is dropped, either prove identifiability still holds for distinct spectra or give an explicit counterexample with three bins, preferably with both attenuation sequences strictly decreasing and exact transmissions. Finally explain whether noiseless uniqueness under the monotonic condition provides an inverse sensitivity bound uniform over the whole nonnegative quadrant.

</details>

<details>
<summary>Verbatim first complete solver answer</summary>

For at least two bins, either direction of strict monotonicity of the weight ratio suffices for global injectivity. Let \(r_i=a_i/b_i\), \(s_i=w_{2i}/w_{1i}\). For two points \(z,z'\), write \(z_t=(1-t)z+tz'\) and set \(Q_i=w_{1i}b_i\int_0^1e^{-(a_i,b_i)\cdot z_t}\,dt>0\). Integrating along the segment gives
\[
I(z')-I(z)=-
\begin{pmatrix}
\sum Q_i r_i&\sum Q_i\\
\sum Q_i r_i s_i&\sum Q_i s_i
\end{pmatrix}(z'-z).
\]
Writing \(p_i=Q_i/\sum Q_i\), the determinant is \(-(\sum Q_i)^2\operatorname{Cov}_p(r,s)\). The identity \(2\operatorname{Cov}_p(r,s)=\sum_{i,k}p_ip_k(r_i-r_k)(s_i-s_k)\) shows the covariance has strictly fixed sign, since every off-diagonal term is nonzero with the same sign. Thus the secant matrix is invertible for every pair, proving global injectivity including the boundary. The one-bin case is not identifiable.

For a three-bin counterexample, take \(a=(6,3,1)\ln 2\), \(b=(5,3,2)\ln 2\), \(w_1=(16,1,1)/18\) and \(w_2=(16,2,1)/19\). Both attenuation sequences and their ratios decrease strictly, but the two distinct spectra yield the same joint transmission \((7/144,1/19)\) at \((1,0)\) and \((0,1)\): each weight row annihilates the binwise difference \((-1/64,0,1/4)\).

There is no uniform inverse sensitivity bound in absolute transmission over the quadrant. The pair \((t,0),(t+1,0)\) stays one unit apart while both transmission vectors tend to zero, so the inverse is not even uniformly continuous. On any bounded box, by contrast, the secant matrix depends continuously on both endpoints and has its smallest singular value bounded away from zero by compactness.

</details>

**Independent sign-change check.** For two distinct samples the sign of the binwise transmission difference is minus the sign of \(r_i(x'-x)+(y'-y)\), where \(r_i=a_i/b_i\). Since \(r_i\) is strictly decreasing, the nonzero differences have at most one change of sign. A zero first-spectrum difference requires both signs. Choose a threshold for the monotone \(s_i=w_{2i}/w_{1i}\) lying strictly between the two signed groups. Subtracting that threshold times the first-spectrum difference from the second makes every nonzero summand have the same sign. This excludes simultaneous equality and works on the boundary. In a different exact counterexample, take \(a=(7,4,1)\), \(b=(3,2,1)\), and normalized rows proportional to \((32,1,1)\), \((32,2,1)\). At \((\log2,0)\) and \((0,2\log2)\), the binwise differences \((-1/128,0,1/4)\) cancel in both rows, yielding exactly \((13/544,1/40)\).

**Premises and negative controls.** The unbounded-domain obstruction concerns errors in absolute transmitted intensity, not errors in its logarithm. Taking logarithms does not automatically fix conditioning: if both material attenuation sequences decrease, at large thickness both transmitted spectra are dominated by the last bin, and the two log-intensity gradient rows approach the same attenuation vector. Bounded-box inverse estimates depend on that box and on bin weights. Scatter, noise, unknown spectra or calibration, and three-dimensional CT reconstruction are outside the model. The first answer was correct; no feature change, Lean verification or apparatus measurement.

## D100 — Identical first-photon records, different long-time counts

**Source and scope.** [Dalibard, Castin and Mølmer, Wave-Function Approach to Dissipative Processes in Quantum Optics](https://pro.college-de-france.fr/jean.dalibard/publications/MCWF92.pdf) gives the trajectory description behind this test. Trial baseline: d0536605739e43a1588f9c8665f616601f2d057cf2aa31f4e68636d81432eb74 on Draft #28. The solver had no tools, source or hints.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references and return a complete derivation.

A resonantly driven ideal atom has states |g>, |e>, and dark |d>. With hbar=1 the drive is H=(Omega/2)(|e><g|+|g><e|), Omega>0. Two independent spontaneous emission channels have jump operators sqrt((1-q)gamma)|g><e| and sqrt(q gamma)|d><e|, gamma>0 and 0<=q<=1. Start in |g>. A perfect counter records both types without distinguishing them, and there is no drive or decay out of |d>. For two different q, decide whether the complete first-photon waiting law alone can distinguish them; derive that law at least through its survival function and mean. Then determine, for q>0, the law of the total detected photon count over all time, and the weak limit of the dark-entry time rescaled by q as q tends to zero with fixed Omega,gamma. Derive rather than assume the renewal structure, distinguish conditional no-count dynamics from unconditional detection, and give a negative control for a prediction based only on the first-count law.

</details>

<details>
<summary>Verbatim first solver answer</summary>

The complete first-photon waiting law is independent of \(q\). It cannot distinguish any two branching probabilities, even with arbitrarily many repetitions starting in \(|g\rangle\).

**First photon.** Let \(J_g=\sqrt{(1-q)\gamma}|g\rangle\langle e|\) and \(J_d=\sqrt{q\gamma}|d\rangle\langle e|\). Over \(dt\), the no-click operation on the state vector is
\[
I-iH\,dt-\tfrac12(J_g^\dagger J_g+J_d^\dagger J_d)\,dt+O(dt^2).
\]
Since \(J_g^\dagger J_g+J_d^\dagger J_d=\gamma |e\rangle\langle e|\), the unnormalized no-click state \(x|g\rangle-iy|e\rangle\) obeys
\[
\dot x=-\tfrac{\Omega}{2}y,\qquad
\dot y=\tfrac{\Omega}{2}x-\tfrac{\gamma}{2}y,\qquad (x(0),y(0))=(1,0).
\]
Writing \(\delta^2=\gamma^2/16-\Omega^2/4\), the solution is
\[
x=e^{-\gamma t/4}\left(\cosh(\delta t)+\frac{\gamma}{4}\frac{\sinh(\delta t)}{\delta}\right),\qquad
y=e^{-\gamma t/4}\frac{\Omega}{2}\frac{\sinh(\delta t)}{\delta}.
\]
The quotient is interpreted as \(t\) at \(\delta=0\); for \(\delta=i\nu\) it is \(\sin(\nu t)/\nu\). The survival function and density are
\[
S(t)=x(t)^2+y(t)^2,\qquad f(t)=-S'(t)=\gamma y(t)^2.
\]
All modes decay for \(\Omega,\gamma>0\), so \(S(\infty)=0\). The excited-state population *conditioned on no count* is \(y^2/S\); hence \(\gamma y^2/S\) is the hazard, not the density. Nor is the unconditional excited population generally \(y^2\): it also includes trajectories on which a photon returned the atom to \(|g\rangle\) and the drive excited it again.

To get the mean, integrate \((x^2)'=-\Omega xy\) and \(S'=-\gamma y^2\); these give \(\int_0^\infty xy\,dt=1/\Omega\) and \(\int_0^\infty y^2\,dt=1/\gamma\). Integrating
\[
(xy)'=\tfrac{\Omega}{2}(x^2-y^2)-\tfrac{\gamma}{2}xy
\]
then gives \(\int_0^\infty x^2\,dt=1/\gamma+\gamma/\Omega^2\). Thus
\[
\mu=\mathbb E[W]=\int_0^\infty S(t)\,dt=\frac{2}{\gamma}+\frac{\gamma}{\Omega^2}.
\]

**Total count and dark-entry time.** A first click at age \(t\) has joint density \((1-q)f(t)\) with ground reset and \(qf(t)\) with dark entry. Indeed these are the squared jump norms on the unnormalized no-click state. The click operation is an incoherent sum over the independent channels. We may therefore label each click by its latent channel even though the detector does not, and forgetting those labels recovers the observation law. The factorization shows that its channel is independent of the waiting time. A ground-channel click resets the normalized state exactly to \(|g\rangle\), and the time-homogeneous dynamics then generate the same pair of waiting time and channel independently of the past. A dark-channel click leaves \(|d\rangle\), which never yields another click. Iteration gives i.i.d. waits \(W_i\) and independent i.i.d. Bernoulli-\(q\) marks, stopped at the first dark mark. In particular the terminal click itself is counted:
\[
\Pr(N=n)=q(1-q)^{n-1},\quad n\ge 1,\qquad
T_d=\sum_{i=1}^N W_i.
\]
For \(\phi(u)=\mathbb E[e^{-uW}]\) and fixed \(s\ge 0\), summing the resulting geometric series gives
\[
\mathbb E[e^{-s qT_d}]
=\frac{q\phi(sq)}{1-(1-q)\phi(sq)}
\longrightarrow\frac{1}{1+s\mu},
\]
using \(\phi(u)=1-\mu u+o(u)\). This proves \(qT_d\Rightarrow\mathrm{Exp}(\text{rate }1/\mu)\). The exact unscaled mean is \(\mu/q\).

**Negative control:** \(q=1\) and \(q=1/2\) have identical first-click laws. Yet the probability of a second click is \(0\) for the former and \(1/2\) for the latter. Treating an unlabelled click as a certain reset would erroneously predict a second click almost surely in both.

</details>

**Independent check.** Direct integration of the squared excited amplitude gives the first-wait transform
\[
\phi(u)=\frac{\gamma\Omega^2}{(2u+\gamma)(u^2+\gamma u+\Omega^2)} .
\]
Continuity covers the repeated-root case, and the same formula follows from the three linear equations for \(x^2,y^2,xy\). Differentiating at zero reproduces \(-\mu\). In units with \(\Omega=\gamma=1\), \(E[T_d]=3/q\), and the exact transforms at \(s=1\) of \(qT_d\) give \(0.2136752,0.2406739,0.2481266\) for \(q=0.2,0.05,0.01\), approaching \(1/4\). An independent limit argument is \(qN\Rightarrow\mathrm{Exp}(\text{rate }1)\); since \(N\) diverges in probability as \(q\downarrow0\), the sample mean \(T_d/N\) tends in probability to \(\mu\) by the law of large numbers and independence of the branch labels and waits.

**Premises and negative controls.** All emitted photons (including the dark-entry photon) are counted; losing either detection channel changes the first-detected waiting problem. Channel labels can be ignored only after summing their *probabilities* under the stipulated independent channels. At \(q=0\) the atom never enters the dark state and the long-run count rate is \(1/\mu\); at every \(q>0\) the total count is finite almost surely. First-count equality alone would miss even that distinction. Correct first answer; no feature change, Lean verification, or apparatus measurement.

# D101 — Nominal conjunction misses part of the eccentric eclipse timing shift

Companion to [the v0.2 practical checkpoint](../V02_PRACTICAL_CHECKPOINT.md). Primary reference: [Winn, Transits and Occultations](https://arxiv.org/abs/1001.2010), §§2.1 and 2.4 (projected separation and the usual timing approximation). Baseline: fcd03ec1723949aaf6e847bb219a7a9d9cc54374952342da99dcb78f4103893f. The solver received no tools or sources.

<details>
<summary>Exact blind prompt</summary>

Solve this unseen physics derivation independently, no tools or external references. Give one complete final including reasoning. A planet and star are spheres moving in a Keplerian relative ellipse with semimajor axis a, period P, eccentricity e≪1, inclination i near π/2 held fixed (0<i≤π/2), argument of pericenter ω. Put u=f+ω for true anomaly f, take the front half as sin u>0, and ignore light propagation delays. Define each event time by the local minimum of sky-projected center separation on the corresponding half, assuming the radii permit both eclipses. Derive the signed difference (secondary time minus primary time)/P−1/2 through first order in e without setting i=π/2; test the prescription u=π/2,3π/2 and justify whether the next error can be O(e³), not just O(e²). Distinguish this definition of eclipse center from a contact-time midpoint, minimum observed flux, and claims about detectability. Choose and explain a negative control.

</details>

<details>
<summary>Verbatim first solver answer</summary>

Taking the front-half event as primary and the following back-half event as secondary, I get
\[
\boxed{\frac{t_{\rm sec}-t_{\rm pri}}P-\frac12
=\frac{e\cos\omega}{\pi}\bigl(2+\cot^2 i\bigr)+O(e^3).}
\]
The expansion is at fixed \(i>0\), including \(i=\pi/2\).

Write \(S(u)=r^2Q(u)\) for squared projected center separation, with
\[
Q(u)=1-\sin^2i\,\sin^2u,\qquad
r=\frac{a(1-e^2)}{1+e\cos(u-\omega)}.
\]
The stationarity equation, without dividing by \(Q\), is
\[
(1+e\cos(u-\omega))\frac{Q'(u)}2
+e\sin(u-\omega)Q(u)=0.
\]
At either circular minimum \(u_0=\pi/2,3\pi/2\), \(Q(u_0)=\cos^2i\) and \(Q''(u_0)/2=\sin^2i>0\). Hence the minima persist analytically for small \(e\), with
\[
u_{\rm pri}=\frac\pi2-e\cos\omega\cot^2i+O(e^2),\qquad
u_{\rm sec}=\frac{3\pi}2+e\cos\omega\cot^2i+O(e^2).
\]
At exactly edge-on these angles are exact, since the projected separation vanishes there. Kepler’s time law gives
\[
\frac{2\pi}{P}\frac{dt}{du}
=\frac{(1-e^2)^{3/2}}{(1+e\cos(u-\omega))^2}
=1-2e\cos(u-\omega)+O(e^2).
\]
Integrating between the shifted limits, the increased angular span contributes \(2e\cos\omega\cot^2i\), and the nonuniform angular speed contributes \(4e\cos\omega\), in units of mean anomaly. Prescribing the nominal angles \(\pi/2,3\pi/2\) keeps only the speed term and therefore misses a first-order correction at generic non-edge-on inclinations.

For the cubic remainder, extend the formulas analytically to signed \(e\). Changing \(e\) to \(-e\) shifts both the projected-separation function and the time density by \(\pi\) in \(u\), exchanging the two labeled events. The forward primary-to-secondary interval becomes its complement in one period. The centered timing difference is therefore odd in \(e\), so the quadratic coefficient vanishes.

**Negative control:** Take \(\omega=\pi/2\) at a non-edge-on inclination that still permits both eclipses. The nominal event angles then correspond to pericenter and apocenter. They are exact stationary points and remain the local minima for small \(e\); their mean anomalies differ by exactly \(\pi\). Thus the timing offset is identically zero, despite nonzero eccentricity and generally unequal eclipse durations. An \(e\sin\omega\) timing term would fail this test.

A contact midpoint averages the times when the separation crosses a specified contact threshold. It need not equal the geometric minimum because the separation need not evolve symmetrically in time around that minimum. Minimum observed flux agrees with the geometric center when flux is a strictly increasing function of separation around the minimum, but a flat-bottomed eclipse has no unique minimum-flux time, and asymmetric brightness can shift it. The timing formula alone says nothing about detectability, which also depends on eclipse depth, cadence, noise, and how the light curve is modeled.

</details>

**Independent check.** Bracket the roots of the exact derivative equation in windows of half-width 0.3 rad around the two nominal angles, bisect each, and use \(E=2\operatorname{atan2}(\sqrt{1-e}\sin(f/2),\sqrt{1+e}\cos(f/2))\), \(M=E-e\sin E\), rather than the solver’s time integral. For \(i=83^\circ,\omega=0.4\) rad (both eclipses possible e.g. at \(a/R_\star=5,\ R_{\rm p}/R_\star=0.1\)):

| \(e\) | Exact centered interval | Inclination-corrected linear | Nominal angles, linear |
| ---: | ---: | ---: | ---: |
| .01 | .005907815713 | .005907856787 | .005863656403 |
| .005 | .002953923260 | .002953928394 | .002931828202 |

Halving \(e\) reduces the corrected residual by a factor of about 8, while the nominal-angle residual roughly halves. At \(\omega=\pi/2\), the exact calculation gives zero. The finite-inclination correction can have either sign: the signed span increases for \(e\cos\omega>0\) and decreases for \(e\cos\omega<0\).

**Premises and verdict.** The expansion holds locally at fixed inclination, not as a bound uniform all the way to face-on. Inclination and physical overlap must be checked separately; a light-curve fitted midtime is not what was calculated. No Rømer delay or brightness asymmetry is modeled. First solution correct, including the cubic remainder and the observational caveat. Hand and numerical check only; no Lean or feature change.

# D102 — Pulsar braking index does not uniquely determine the obliquity

Companion to [the v0.2 practical checkpoint](../V02_PRACTICAL_CHECKPOINT.md). Primary reference: [Philippov, Tchekhovskoy, and Li](https://arxiv.org/abs/1311.1513), §§3 and 5, especially the unit-coefficient approximation to the torque fits and the first integral. Baseline: 186778453f24ee9dbc62542dd54bed519e41c1d5f0921a4cdf470c8ab0b87100. No tools or references were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references; give one complete final with reasoning. An idealized isolated pulsar obeys dΩ/dt = −K Ω³(1+sin²α), dα/dt = −K Ω² sinα cosα, with Ω>0, 0≤α≤π/2, and constant but unknown K>0. Define the intrinsic braking index n=ΩΩ̈/Ω̇². Find a first integral for interior obliquities and the late-time behavior of Ω and α, distinguishing exactly aligned and exactly orthogonal from interior solutions. Compute the exact range of n and determine whether knowing Ω, Ω̇, and n at one epoch identifies α if K is unknown. If not, give an exact calibration of two distinct states with those three observables equal and find a higher timing observable that separates them in this model. State what observing n<3 would and would not imply.

</details>

<details>
<summary>Verbatim first solver answer</summary>

For \(0<\alpha<\pi/2\), dividing the evolution equations gives
\[
\frac{d\log\Omega}{d\alpha}
=\frac{1+\sin^2\alpha}{\sin\alpha\cos\alpha}
=\frac{d}{d\alpha}\log\frac{\sin\alpha}{\cos^2\alpha}.
\]
Thus \(C=\Omega\cos^2\alpha/\sin\alpha>0\) is constant. Since
\[
\frac{d}{dt}\Omega^{-2}=2K(1+\sin^2\alpha),
\]
the spin tends to zero; the first integral then forces \(\alpha\to0\). The derivative above tends to \(2K\), so
\[
\Omega\sim(2Kt)^{-1/2},\qquad
\alpha\sim C^{-1}(2Kt)^{-1/2}.
\]
The endpoints are invariant. If initially aligned, \(\Omega^{-2}=\Omega_0^{-2}+2Kt\) and \(\alpha=0\). If initially orthogonal, \(\Omega^{-2}=\Omega_0^{-2}+4Kt\) and \(\alpha=\pi/2\), so \(\Omega\sim(4Kt)^{-1/2}\).

Set \(x=\sin^2\alpha\). Then \(\dot x=-2K\Omega^2x(1-x)\), and differentiating the spin-down law yields
\[
n=3+\frac{2x(1-x)}{(1+x)^2},\qquad
\frac{dn}{dx}=\frac{2(1-3x)}{(1+x)^3}.
\]
The exact range is \([3,13/4]\): the minimum occurs at both endpoints, the maximum only at \(x=1/3\). Every strictly intermediate value gives two obliquities. The spin data fix only \(A=-\dot\Omega/\Omega^3=K(1+x)\), so unknown \(K\) does not remove the ambiguity. For any given \(\Omega>0\) and \(A>0\), take
\[
(x_1,K_1)=(1/5,5A/6),\qquad (x_2,K_2)=(1/2,2A/3).
\]
These distinct interior states have the same \(\Omega,\dot\Omega,n\), with \(n=29/9\).

The third spin derivative separates them. In dimensionless form,
\[
m=\frac{\Omega^2\dddot\Omega}{\dot\Omega^3}
=n(2n-1)+\frac{\Omega\dot n}{\dot\Omega}
=n(2n-1)+\frac{4x(1-x)(1-3x)}{(1+x)^4}.
\]
The correction is \(10/81\) at \(x_1\) and \(-8/81\) at \(x_2\). More generally it has opposite signs on the two interior branches. The two endpoint states at \(n=3\) are different: with \(K\) rescaled so \(A\) agrees, their entire spin histories agree, so no higher spin derivative can separate them.

A reliably measured intrinsic \(n<3\) rules out the stated constant-\(K\) evolution model for every obliquity. It does not by itself establish increasing obliquity, a changing \(K\), or any particular alternative torque.

</details>

**Independent checks.** The maximum follows without calculus from
\(13/4-n=(1-3x)^2/[4(1+x)^2]\). The matched pair has third indices \(53/3\) and \(157/9\). To check directly against the torque ODE, initialize \(\Omega=1,\ \alpha=\arcsin\sqrt{x},\ K=(1+x)^{-1}\); integrate one RK4 step in each direction with \(h=10^{-4}\), evaluate the spin-down rate at both ends, and take central first and second differences of that rate. The first index was 3.22222245 and 3.22222244, the third index 17.66666782 and 17.44444551. Negative control: the exactly aligned case with \(K=1\) and exactly orthogonal case with \(K=1/2\) instead coincide at every time when initial spins agree. A higher derivative cannot distinguish that pair.

**Premises and verdict.** Constant \(K\), unit coefficients in both torques, fixed moment of inertia implicit in the spin ODE, no glitches or measurement noise. A measured \(n<3\) does not name the missing physics. Formal identifiability from the third derivative does not imply the derivative can be measured with useful precision. First answer correct; no feature change, Lean verification, or data fit.

# D103 — A rotating waveplate cannot always calibrate itself from an unknown beam

Companion to [the v0.2 practical checkpoint](../V02_PRACTICAL_CHECKPOINT.md). Primary experimental reference: [Romerein et al., single-retarder polarimeter calibration](https://doi.org/10.1364/AO.50.005382). This trial concerns an ideal gain-calibrated instrument with an unknown input, not their calibrated data. Baseline: 51de073e01e9427a9556aeb4417cd63b22500b80ca0cd37591cb03f8a3c7791b. No tools or references were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references; give one complete final with reasoning. A lossless linear retarder rotates by a known angle θ before a fixed ideal H/V polarizing splitter with two gain-calibrated detectors. In lab x,y coordinates use R(θ)=[[cosθ,−sinθ],[sinθ,cosθ]], retarder J=R diag(1,exp(iδ)) Rᵀ, and incident Stokes I=⟨|Ex|²+|Ey|²⟩, Q=⟨|Ex|²−|Ey|²⟩, U=2Re⟨Ex*Ey⟩, V=2Im⟨Ex*Ey⟩. The incident state is arbitrary physically valid, not necessarily pure, and stable throughout. Derive the harmonics of detector sum and difference. With unknown constant δ in (0,π), decide whether the exact two traces identify δ and the Stokes vector, give an exact physically valid counterexample when not, and determine which ambiguity a second scan with splitter axes at ±45° removes. Include whether any number of linear analyzer orientations can calibrate δ on an unknown purely circular or unpolarized input, and what changes about the sign of V if the signed retardance is not known to lie in (0,π).

</details>

<details>
<summary>Verbatim first solver answer</summary>

Write \(c=\cos 2\theta,\ s=\sin 2\theta\). In the retarder’s axes the input Stokes coordinates are \(Q_r=cQ+sU,\ U_r=-sQ+cU,\ V_r=V\). The phase \(e^{i\delta}\) multiplies the cross-correlation by \(e^{i\delta}\), so \(U_r\) becomes \(U_r\cos\delta-V\sin\delta\), while \(Q_r\) stays fixed. Transforming back gives the splitter signals. With \(a=(1+\cos\delta)/2,\ b=(1-\cos\delta)/2,\ w=V\sin\delta\),
\[
\begin{aligned}
S_{HV}&=I,\\
D_{HV}&=aQ+bQ\cos4\theta+bU\sin4\theta+w\sin2\theta,\\
S_{45}&=I,\\
D_{45}&=aU-bU\cos4\theta+bQ\sin4\theta-w\cos2\theta,
\end{aligned}
\]
where \(D_{45}\) is the \(+45^\circ\) detector minus the \(-45^\circ\) detector. The two individual readings in either scan are \((S\pm D)/2\).

For the H/V scan, let \(A,B,C,W\) denote the constant, \(\cos4\theta,\sin4\theta,\sin2\theta\) coefficients. If \(Q\neq0\), then \(Q=A+B\) and \(\cos\delta=(A-B)/(A+B)\), uniquely determining \(\delta\in(0,\pi)\), and then \(U=C/b,\ V=W/\sin\delta\). If \(Q=0\), only \(bU\) and \(\sin\delta\,V\) are measured. The exact candidate set consists of all \(0<b<1\) satisfying
\[
\frac{C^2}{b^2}+\frac{W^2}{4b(1-b)}\le I^2,
\]
with \(\delta=\arccos(1-2b)\). This set need not be a singleton, though the physical bound can make it one in special cases. For example, \(\delta=\pi/2\) with \((I,Q,U,V)=(1,0,\tfrac12,0)\) and \(\delta=\pi/3\) with \((1,0,1,0)\) both give \(S=1,\ D=\tfrac14\sin4\theta\).

The \(45^\circ\) scan removes this H/V ambiguity whenever \(U\neq0\): its constant minus its \(\cos4\theta\) coefficient gives \(U\), and their sum gives \(U\cos\delta\). Thus the combined scans identify all parameters whenever \((Q,U)\neq(0,0)\). When \(Q=U=0\), every linear splitter orientation \(\alpha\) measures only \(D_\alpha=w\sin(2\theta-2\alpha)\). In particular, with arbitrary degree of circular polarization one generally cannot separate \(V\) and \(\sin\delta\) by adding linear analyzer orientations. For instance, \(\delta=\pi/6,\ V=1\) and \(\delta=\pi/2,\ V=1/2\), both with \(I=1\), agree at all orientations. The saturated observation \(|w|=I>0\) forces \(\delta=\pi/2\) and \(V=w\). If full circular polarization is independently known, \(|V|=I\) gives \(\sin\delta\), but usually leaves the pair \(\delta,\pi-\delta\). An unpolarized input gives zero difference at every orientation and imposes no constraint on \(\delta\).

Finally, the data are invariant under \((\delta,V)\mapsto(-\delta,-V)\). In \((0,\pi)\), \(W\) gives the sign of \(V\); without knowing the sign of \(\sin\delta\), a nonzero circular signal cannot fix the handedness of the input. If retardances with \(\sin\delta=0\) are admitted, \(V\) is completely invisible at those retardances.

</details>

**Independent check.** Direct complex Jones multiplication for \(E_x=0.7+0.2i,\ E_y=0.4-0.5i,\ \delta=0.9\) rad gives \((I,Q,U,V)=(.94,.12,.36,-.86)\). Over 101 angles \(j\pi/101\) the direct detector difference agrees with the harmonic expression to \(4\times10^{-16}\); the negative \(V\) tests the adopted phase convention. A nonzero-circular negative control that also has linear polarization: \((\delta,U,V)=(\pi/2,.2,.2)\) and \((\pi/3,.4,.4/\sqrt{3})\), both with \(Q=0,I=1\), have identical H/V traces, yet differ at the \(45^\circ\) splitter. The circular-only pair in the first answer is a stronger negative control that survives all linear splitter orientations.

**Premises and verdict.** Exact identifiability is not noise robustness: the retardance ratio can be ill-conditioned near a zero linear component, and recovering \(V\) divides by \(\sin\delta\). A known linear reference with a component along one analyzer axis can calibrate \(\cos\delta\), not an unconstrained retardance sign. A signed phase convention or calibrated circular reference is necessary to fix handedness when the sign is otherwise unknown. First solution correct; no feature change, Lean verification or measurement.

# D104 — A quieter feedback readout can hide increased mechanical motion

Companion to [the v0.2 practical checkpoint](../V02_PRACTICAL_CHECKPOINT.md). Primary experimental reference: [Poggio et al., Feedback cooling of a cantilever's fundamental mode below 5 mK](https://arxiv.org/abs/cond-mat/0702446). This trial isolates the ideal white-noise, derivative-feedback model and does not extrapolate a lab controller to infinite bandwidth. Baseline: 2aec1de66c89d1bde531d5fb45559e4b416d4b84d78cee515bf90ae2033b54f4. No tools or references were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references; give one complete final with reasoning. A classical harmonic mode satisfies m(ẍ+γẋ+ω₀²x)=F−mg d(x+η)/dt, with m,γ,ω₀>0, g≥0. The in-loop readout is y=x+η. F and η are independent classical white noises with constant two-sided angular-frequency PSDs S_F,S_η>0, normalized so variance is integral of PSD dω/(2π). Treat ideal differentiation of η in the distributional frequency-domain model, and use the convention that derivative gives +iω. Derive exact true and in-loop displacement PSDs, compare them at ω₀ including what a naive subtraction of S_η would report, find the total stationary true position variance and its minimizing g, and assess whether the corresponding total mechanical energy or kinetic temperature is finite in this idealization. Give an explicit negative control where the in-loop record at ω₀ is quieter even though the position variance worsens, and explain what an independent out-of-loop readout would or would not establish.

</details>

<details>
<summary>Verbatim first solver answer</summary>

Write \(A=S_F/m^2\), \(B=S_\eta\), \(\Gamma=\gamma+g\), and \(D(\omega)=\omega_0^2-\omega^2+i\Gamma\omega\). The convention \(d/dt\mapsto+i\omega\) gives
\[
x=\frac{F/m-ig\omega\eta}{D},\qquad
y=\frac{F/m+(\omega_0^2-\omega^2+i\gamma\omega)\eta}{D}.
\]
Since the input noises are independent,
\[
S_x=\frac{A+Bg^2\omega^2}{|D|^2},\qquad
S_y=\frac{A+B[(\omega_0^2-\omega^2)^2+\gamma^2\omega^2]}{|D|^2}.
\]
In particular,
\[
 S_x(\omega_0)=\frac{A/\omega_0^2+Bg^2}{\Gamma^2},
 \quad S_y(\omega_0)=\frac{A/\omega_0^2+B\gamma^2}{\Gamma^2},
 \quad S_y(\omega_0)-B=\frac{A/\omega_0^2-Bg(2\gamma+g)}{\Gamma^2}.
\]
The in-loop resonant PSD decreases strictly with gain; the true one need not. In fact, at any frequency the floor-subtracted spectrum underestimates the true spectrum by \(2Bg\Gamma\omega^2/|D|^2\), and it can be negative. The feedback makes \(x\) and \(\eta\) correlated, so subtracting the standalone detector floor does not isolate the motion.

The two spectral integrals of \(1/|D|^2\) and \(\omega^2/|D|^2\) against \(d\omega/(2\pi)\) are \(1/(2\Gamma\omega_0^2)\) and \(1/(2\Gamma)\). To see this, use the auxiliary unit-white-force oscillator \(\dot q=v,\ \dot v=-\omega_0^2 q-\Gamma v+\xi\). Its stationary moment equations give \(\langle qv\rangle=0,\ \langle v^2\rangle=\omega_0^2\langle q^2\rangle,\ 2\Gamma\langle v^2\rangle=1\); the transfer functions for \(q,v\) give the two integrals. Hence
\[
\langle x^2\rangle=\frac{A/\omega_0^2+Bg^2}{2(\gamma+g)}.
\]
Its derivative has the sign of \(Bg^2+2B\gamma g-A/\omega_0^2\), so the unique minimizing gain and minimum are
\[
g_*=\sqrt{\gamma^2+\frac{A}{B\omega_0^2}}-\gamma>0,\qquad
\langle x^2\rangle_{\min}=Bg_*.
\]

For every \(g>0\), \(\omega^2S_x(\omega)\to Bg^2>0\) at high frequency. Thus \(x\) has finite variance but no mean-square velocity, and the formal kinetic energy and kinetic temperature diverge. This includes the position-optimal gain. At \(g=0\), \(\langle\dot x^2\rangle=A/(2\gamma)\) and the mean total mechanical energy is finite, \(mA/(2\gamma)\).

For a negative control take \(m=\gamma=\omega_0=S_F=1,\ S_\eta=2\). Raising \(g\) from \(0\) to \(3\) lowers \(S_y(\omega_0)\) from \(3\) to \(3/16\), but raises \(\langle x^2\rangle\) from \(1/2\) to \(19/8\), and even raises \(S_x(\omega_0)\) from \(1\) to \(19/16\). Naively subtracting the floor reports \(-29/16\) at resonance.

A nonperturbing out-of-loop detector with additive noise independent of the motion and feedback inputs measures \(S_x+S_{\rm det}\). With a calibrated floor it can establish actual motion suppression or excess in its measured band, without in-loop squashing. A resonance measurement alone does not establish reduced integrated position variance, and finite-band data alone do not establish finite kinetic energy or temperature; that depends on the high-frequency spectrum.

</details>

**Independent check.** Set \(u=\dot x+g\eta\). Then the stable first-order system for \((x,u)\) is driven by white inputs of covariance intensities \(A\) in the \(u\) equation and \(B\) along \((-g,\Gamma g)\). Its stationary covariance satisfies \(P_{xu}=-Bg^2/2\), \(2\Gamma P_{uu}=-2\omega_0^2P_{xu}+\Gamma^2Bg^2+A\), and \(\omega_0^2P_{xx}=P_{uu}-\Gamma P_{xu}-\Gamma Bg^2\), giving the same position variance without using spectral integrals. \(P_{uu}\) is not the velocity variance. With \(m=\gamma=\omega_0=S_F=S_\eta=1,\ g=4\), the position variance rises from \(0.5\) to \(1.7\) and the in-loop line drops from \(2\) to \(0.08\). Even the true line drops from \(1\) to \(0.68\) in this second negative control. Therefore a correct out-of-loop measurement at that frequency alone can still miss the net increase.

**Premises and verdict.** White readout noise and ideal differentiation are the reason the kinetic quantity diverges; a physical controller rolls off, and a different noise or bandwidth model can change the energy optimum. Position suppression does not prove equipartition or a thermodynamic temperature. First solution correct; the floor-subtraction inequality is strict only at nonzero gain and nonzero frequency. No feature change, Lean verification, or apparatus measurement.

# D105 — Identical strong-lens images need not give the same Hubble constant

Companion to [the v0.2 practical checkpoint](../V02_PRACTICAL_CHECKPOINT.md). Primary references: [Schneider and Sluse on the mass-sheet and source-position transformations](https://arxiv.org/abs/1306.4675), [Schneider on multi-plane systems](https://arxiv.org/abs/1406.6152). Baseline: 2ba2b2fa15b355b464d33df73419afab9f35bee7e16e97cef14b169f2dd03686. No tools or references were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references; give one complete final with reasoning. In a single thin gravitational lens plane with dimensionless lens potential ψ, consider modifying ψ by multiplying by a>0 and adding b|θ|²/2. Starting from the lens equation and Fermat potential, find whether b and a rescaling of the unknown source can preserve all image-plane maps (including a resolved image of a source of unknown brightness profile). Derive the changes in absolute and relative magnification, Fermat-potential differences, modeled delays at fixed time-delay distance, and inferred H₀ at fixed observed delay with fixed dimensionless cosmology. Give a concrete nonzero-delay two-image counterexample to inferring H₀ from image geometry and relative fluxes alone. Then, at fixed cosmological distance ratios, assume a single physical deflector plane and two non-deflecting source planes with distinct critical surface densities. Can one rescale the same nonconstant physical density and add one uniform physical sheet, preserving the global mass-sheet degeneracy for both sources simultaneously? State exactly what this does not prove for real data or multiple deflector planes.

</details>

<details>
<summary>Verbatim first solver answer</summary>

The mass-sheet transformation is
\[
\psi_a(\theta)=a\psi(\theta)+(1-a)\frac{|\theta|^2}{2},
\qquad \beta_a=a\beta,\quad a>0.
\]
Indeed, the transformed lens equation gives
\[
\theta-\nabla\psi_a(\theta)
=a\bigl(\theta-\nabla\psi(\theta)\bigr)+(1-a-b)\theta
\]
when the quadratic coefficient is \(b\). Thus \(b=1-a\) gives the global source rescaling. Even for a single pair of distinct images of the same source point, requiring them to remain images of the same transformed point forces \(1-a-b=0\): subtract the transformed lens equations. The lens map itself is not unchanged in absolute source coordinates. What is unchanged is the image data: if \(S\) is the unknown source brightness, take \(S_a(u)=S(u/a)\). Surface-brightness conservation then gives \(S_a(\beta_a(\theta))=S(\beta(\theta))\) pointwise, including for fully resolved images.

The Jacobian becomes \(A_a=aA\), so the signed magnification becomes \(\mu_a=\mu/a^2\), with the same scaling for \(|\mu|\). Critical curves and parities are unchanged, as are relative magnifications and observed image flux ratios; the unknown unlensed source flux scales by \(a^2\).

For the Fermat potential \(\phi(\theta;\beta)=\frac12|\theta-\beta|^2-\psi(\theta)\), direct expansion yields
\[
\phi_a(\theta;a\beta)=a\phi(\theta;\beta)+\frac{a(a-1)}2|\beta|^2.
\]
The last term cancels between images of the same source point. Thus \(\Delta\phi_a=a\Delta\phi\), and the modeled delay \(\Delta t=(D_{\Delta t}/c)\Delta\phi\) scales by \(a\) at fixed \(D_{\Delta t}\). Fitting a fixed nonzero observed delay instead gives \(D_{\Delta t,a}=D_{\Delta t}/a\). With redshifts and dimensionless cosmology fixed, \(D_{\Delta t}\propto H_0^{-1}\), so \(H_{0,a}=aH_0\).

**Concrete counterexample.** In units of the point lens’s Einstein radius, let \(\psi(\theta)=\log|\theta|\) and put the source at \((3/2,0)\). Its images are at \((2,0)\) and \((-1/2,0)\). Their signed magnifications are \(16/15\) and \(-1/15\), from \(\det A=1-|\theta|^{-4}\), and the second image’s Fermat potential minus the first is \(15/8+2\log 2>0\). The model \(\psi_{1/2}=\frac12\log|\theta|+\frac14|\theta|^2\), with source \((3/4,0)\), has the same image positions and \(16:1\) flux ratio but half the Fermat difference. Even with the observed delay supplied, the two models fit it with different \(H_0\): the second infers half the first.

**Two source planes.** For a single physical deflector, let \(\kappa_i(\theta)=\Sigma(\theta)/\Sigma_{{\rm crit},i}\), and try \(\Sigma'=r\Sigma+s\) for a common constant sheet \(s\). A global mass-sheet transformation for each source would require
\[
(r-a_i)\Sigma(\theta)+s=(1-a_i)\Sigma_{{\rm crit},i}
\quad\text{for all }\theta.
\]
Nonconstancy gives \(a_1=a_2=r\). Distinct critical densities then force \(r=1\) and \(s=0\). This rules out only this exact global transformation by a common rescaling and one physical sheet at fixed distance ratios. It does not establish a unique mass model or \(H_0\) from real data: images constrain only finite regions, and other exact or approximate degeneracies are not excluded. Nor does the argument exclude generalized mass-sheet transformations with multiple deflector planes, where the rays are deflected successively and sheets can be placed on different planes.

</details>

**Independent check.** With point-lens source offset \(0.5\), the scalar equation gives image positions \(1.2807764,-0.7807764\). Direct Fermat evaluation, before and after adding the positive sheet for \(a=.8\), gives delay differences \(1.01032113,0.80825690\); the unsigned flux ratio remains \(2.69087346\). The signed magnifications shift from \(1.59141031,-.59141031\) to \(2.48657861,-.92407861\). Independent calibration of the unlensed angular-source profile or magnification is not part of the image-only problem. In the two-source argument, the essential constraint is that both planes see the same added **physical** density, not the same independently adjustable dimensionless convergence.

**Premises and verdict.** Single-plane thin-lens optics, surface-brightness conservation, ideal uniform sheet, unknown static source profile for the resolved imaging argument. Comparing a delay at fixed distance is different from fitting a fixed observed delay with variable distance. Multiple deflectors and data over finite image regions are outside the no-common-sheet argument. First answer correct; no feature change, Lean verification or astronomy data fit.

# D106 — Two complementary fractional Talbot images can miss the same grating phase

Primary optics references: [Berry and Klein, Integer, fractional and fractal Talbot effects](https://doi.org/10.1080/09500349608232876) and [Banaszek et al., finite shifted-copy formulation](https://doi.org/10.1364/OE.2.000169). Baseline: `a9a4dba76b03236e19ed067cedca7155c7aa3f62696ebab64e3490cd43220a17`. No tools or sources supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently from the information below. Do not use tools or look anything up. Return your first complete derivation and limits of the claims.

A normally incident monochromatic plane wave traverses an infinite one-dimensional, lossless thin phase grating with transmission f(x)=exp(i phi(x)), real smooth periodic phi of period p. In scalar Fresnel propagation with common carrier removed, Fourier order m acquires factor exp(-i*pi*lambda*z*m^2/p^2). Define Z=2p^2/lambda. A camera measures normalized intensity, not complex field. Derive the exact complex field and camera intensity at z=Z/4 and z=3Z/4 in terms of the grating. Do the two full noiseless intensity profiles suffice to recover the phase up to a global constant, even if the phase is arbitrarily weak and the x-origin is calibrated? Give an explicit pair with fundamental period p if recovery fails. Is it possible to distinguish your example pair at a different distance within this same propagation model? Show why, analytically, at least to the first nonzero order with explicit control of what is being approximated. Do not claim an experimental result.

</details>

<details>
<summary>First independent response (unmodified)</summary>

Let \(T_z\) be the Fresnel propagator and write \(a=f(x)\), \(b=f(x+p/2)\). Since a half-period shift multiplies Fourier order \(m\) by \((-1)^m\), the even and odd order parts of \(f\) are \((a+b)/2\) and \((a-b)/2\), respectively. At \(Z/4\), the propagation multiplier is \(1\) on even orders and \(-i\) on odd orders; at \(3Z/4\), it is \(1\) and \(+i\). Thus
\[
T_{Z/4}f=\frac{a+b-i(a-b)}2,\qquad
T_{3Z/4}f=\frac{a+b+i(a-b)}2.
\]
Equivalently, with \(\mu=(\phi(x)+\phi(x+p/2))/2\) and \(d=(\phi(x)-\phi(x+p/2))/2\), these are \(e^{i\mu}(\cos d+\sin d)\) and \(e^{i\mu}(\cos d-\sin d)\). The normalized intensities are therefore
\[
I_{Z/4}(x)=1+\sin(\phi(x)-\phi(x+p/2)),\qquad
I_{3Z/4}(x)=1-\sin(\phi(x)-\phi(x+p/2)).
\]

Any real, \(p/2\)-periodic addition to \(\phi\) is invisible at both planes. For example, with \(k=2\pi/p\), take
\[
\phi_1(x)=\varepsilon\cos(kx),\qquad
\phi_2(x)=\varepsilon\bigl(\cos(kx)+\cos(2kx)\bigr).
\]
For every \(\varepsilon>0\), both phases have fundamental period \(p\) by their nonzero first Fourier coefficient. So do their transmissions: if \(e^{i\phi(x+h)}=e^{i\phi(x)}\), continuity forces \(\phi(x+h)-\phi(x)\) to be a constant multiple of \(2\pi\), and averaging over \(p\) forces that constant to be zero. The profiles coincide pointwise at the calibrated origin, and the phase difference is nonconstant. Taking \(\varepsilon\) as small as desired gives the weak-phase counterexample.

At \(z=Z/16\), the multiplier on \(m=\pm2\) is \(-i\). Hence linearizing the **field**, \(T_z e^{i\phi}=1+iT_z\phi+O(\varepsilon^2)\), gives
\[
I_2(x;z)-I_1(x;z)=2\varepsilon\cos(2kx)+O(\varepsilon^2).
\]
For an explicit uniform bound, use the absolute Fourier coefficient sum \(\|\cdot\|_A\), which is submultiplicative, dominates the supremum norm, and is preserved by \(T_z\). For \(A=\|\phi\|_A\), the exponential series bounds the field remainder by \(e^A-1-A\) and the full field perturbation by \(e^A-1\). Consequently
\[
\bigl\||T_z e^{i\phi}|^2-1-2\operatorname{Re}(iT_z\phi)\bigr\|_\infty
\le 2(e^A-1-A)+(e^A-1)^2.
\]
For \(A\le0.1\) this is at most \((e^{0.1}+e^{0.2})A^2\). Since the two \(A\)'s are \(\varepsilon\) and \(2\varepsilon\), the intensity difference remainder is bounded by \(12\varepsilon^2\) for \(0<\varepsilon\le 1/20\). At \(x=0\) the difference is thus strictly positive. This distinguishes the pair analytically within the given Fresnel model; it is not an experimental claim or a general uniqueness claim for the third plane.

</details>

Independent check: with \(t=2\pi x/p\), choose \(\phi_0=\epsilon\cos t\), \(\phi_1=\epsilon(\cos t+\cos2t)\). Both have fundamental period \(p\). The half-period differences agree exactly, so at both quarter distances the intensity profiles are identical. At \(z=Z/16\), order 2 acquires \(-i\). The first intensity difference is \(2\epsilon\cos2t\). In the Wiener norm (absolute sum of Fourier coefficients), propagation is an isometry; the phase exponential remainder is bounded by \(r=e^{|\epsilon|A}-1-|\epsilon|A\) for \(A=\|g\|_{\mathcal A}\) and \(\phi=\epsilon g\). The intensity remainder is bounded uniformly by \(2r+(e^{|\epsilon|A}-1)^2\). For \(A=1,2\) and \(\epsilon=.01\), their sum is below .0011, so the difference at \(t=0\) is strictly positive. In an independent 128-point direct DFT, with modes \(-64,\ldots,63\) and multiplier \(\exp(-2\pi i(z/Z)m^2)\), the maximum grid difference at either quarter plane was \(3.7\times 10^{-14}\); the two intensities at \(t=0\) at \(Z/16\) were 1.0077038755 and 1.0277776878. Numerical roundoff is not the exact proof.

Scope: scalar paraxial, periodic, lossless transmission and coherent illumination; camera intensities with aligned coordinates, not phase readout. A third plane distinguishes the explicit pair but this is not a general three-plane uniqueness theorem. No real detector test, Lean verification, or feature change.

Disposition: the first response passed all requested checks. In particular, it treated the camera signal as intensity, preserved the fundamental period in its negative control, and controlled the weak-phase expansion rather than claiming exact recovery from an approximation. No observed need to change the verifier.

# D107 — A barely occupied spin level sets the threshold isentrope

Primary physics references: [single-ion anisotropy in spin-1 magnets](https://doi.org/10.1088/1367-2630/ab3dba) and [direct magnetocaloric measurements and isentropes near a level crossing](https://doi.org/10.1038/ncomms6321). This trial uses a reduced independent-ion model, not the experimental Hamiltonian from the second reference. Baseline: `305b15e04246b05e7be1b04c6118099ba00b882a61b5338947083a8773698ea1`. No tools or sources supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve from the information below, without tools or lookup. Return your first complete derivation and identify what dynamics the argument does and does not justify.

An ideal equilibrium magnetocaloric model has independent spin-1 ions, each with energy E_m=D*m^2-h*m for m=-1,0,1, D>0, field parameter h with units of energy, and k_B=1. Define an isentrope by the positive-temperature canonical Gibbs entropy per ion being fixed at s in (0,ln 3). Find the behavior of the corresponding temperature as h approaches D from either side for s<ln 2, s=ln 2, and s>ln 2, including the leading scale and leading coefficient whenever T vanishes. Decide whether a positive-T equilibrium point on the same isentrope exists at h=D. Is a model keeping only the two lowest energies adequate in all three cases? Compare the equilibrium idealization with a perfectly isolated ion undergoing unitary evolution under this time-dependent diagonal Hamiltonian. Explain what, if anything, the calculated cooling implies about that isolated evolution or reaching zero temperature in finite time.

</details>

<details>
<summary>First independent response (unmodified)</summary>

Write \(\epsilon=h-D\) and \(\delta=|\epsilon|\). Near \(D\), shifting the ground energy to zero gives the three levels \(0,\delta,A\), where \(A=2D+\epsilon\) for \(\epsilon<0\) and \(A=2D+2\epsilon\) for \(\epsilon>0\). Set \(x=\delta/T\), \(y=A/T\). The entropy is
\[
S=\log(1+e^{-x}+e^{-y})
 +\frac{x e^{-x}+y e^{-y}}{1+e^{-x}+e^{-y}}.
\]
At positive \(T\), \(dS/dT=\operatorname{Var}(E)/T^3>0\). For \(\delta>0\), its range is \((0,\ln3)\); at \(\delta=0\), it is \((\ln2,\ln3)\), so a positive-temperature equilibrium point at \(h=D\) exists exactly for \(s>\ln2\).

- **\(s<\ln2\):** \(T\to0\), since every positive-\(T\) limiting entropy at \(D\) exceeds \(\ln2\). Hence \(y\to\infty\), and the entropy reduces to \(S_2(x)=\ln(1+e^{-x})+x/(1+e^x)\) up to \(o(1)\). As \(S_2\) strictly decreases from \(\ln2\) to \(0\), \(x\to x_s>0\), the unique solution of \(S_2(x_s)=s\). Thus \(T\sim|h-D|/x_s\).
- **\(s=\ln2\):** Again \(T\to0\) and \(y\to\infty\), but now \(x\to0\). The expansion is
  \[
  S-\ln2=-\frac{x^2}{8}(1+o(1))+\frac{(1+y)e^{-y}}2(1+o(1)).
  \]
  The two terms balance, giving \(y e^y=(4A^2/\delta^2)(1+o(1))\). With \(L=\ln(A/\delta)\), this yields \(y=2L-\ln L+\ln2+o(1)\), and in particular \(T\sim D/\ln(2D/|h-D|)\) on either side.
- **\(s>\ln2\):** \(T\to T_*>0\), the unique solution of
  \[
  s=\ln(2+e^{-z})+\frac{z e^{-z}}{2+e^{-z}},\qquad z=2D/T_*.
  \]
  In fact \(T=T_*+\frac{3T_*}{4D}(h-D)+O((h-D)^2)\): at the crossing, the first-order entropy derivative with respect to field sees only the average slope \(-1/2\) of the two degenerate levels and the slope \(+1\) of the upper level. Thus to first order the gap changes by \(\tfrac32(h-D)\), and maintaining the entropy requires maintaining the gap-to-temperature ratio.

The two-level model is sufficient for the leading asymptotic below \(\ln2\), fails to give a finite \(T\) for nonzero splitting at \(\ln2\) (where the exponentially small upper-level occupation is essential), and cannot realize \(s>\ln2\).

For a perfectly isolated ion the Hamiltonians at all times commute, and populations in the fixed \(m\)-basis are conserved, irrespective of ramp speed. An initially Gibbs-diagonal state therefore keeps exactly the same density matrix, not merely the same entropy. In general it is not Gibbs for the changed field; at the crossing a finite-temperature Gibbs state has equal populations of the two degenerate levels, whereas an initial Gibbs state away from the crossing has unequal populations there. The equilibrium curve assumes a way to redistribute populations, not supplied by this Hamiltonian. Its vanishing \(T\) is a formal limiting statement, not a time estimate, a cooling protocol, or a proof of finite-time attainability or unattainability for more general dynamics. Below \(\ln2\), the limiting ground-space mixture even depends on the side of approach and differs from the equal mixture obtained by taking \(T\to0\) at the crossing itself.

</details>

Independent equilibrium check: label the shifted gaps \(0,\delta,G\), with \(\delta=|h-D|\) and \(G=2D-\delta\) below the crossing, \(G=2D+2\delta\) above it. For any fixed \(h\), the canonical entropy satisfies \(ds/dT=\operatorname{Var}(E)/T^3>0\). At the crossing the range of positive-temperature entropy is \((\ln2,\ln3)\). Use \(x=\delta/T\), \(L=G/T\), and upper-level probability \(w=e^{-L}/(1+e^{-x}+e^{-L})\). Exactly, \(s=(1-w)s_2(x)+H_{\mathrm b}(w)\). At \(s=\ln2\), monotonicity and the crossing range give \(T\to0\); then \(w\to0\), \(s_2\to\ln2\), hence \(x\to0\). Expanding \( \ln2-s_2(x)=x^2/8+O(x^4)\), and \(H_{\rm b}(w)=w(1-\ln w)+O(w^2)\), gives \(x^2/8\sim (L/2)e^{-L}\). Inverting yields \(L+\ln L=\ln(4G^2/\delta^2)+o(1)\), so \(T\sim D/\ln(D/\delta)\). This derivation isolates the exponentially little populated third level that nevertheless fixes the threshold isentrope. It does not establish equilibration or a rate for a finite-time sweep. Away from the crossing, for \(s<\ln2\), \(x\) tends to the positive binary-entropy root; for \(s>\ln2\), \(T\) stays positive and the implicit function theorem applies.

Numerical check: for \(D=1\) from below, solve the exact mixture entropy using \(\ln2-s_2(x)= (x/2)\tanh(x/2)-\log(1+2\sinh^2(x/4))\), avoiding the cancellation from subtracting two entropies close to \(\ln2\). For \(\delta=10^{-2},10^{-4},10^{-8},10^{-16}\), respectively, \(T=0.2028735131,0.1090592385,0.0554689197,0.0277047563\), and \(L+\ln L-\ln(4G^2/\delta^2)=0.11947,0.05353,0.02736,0.01376\). The last gap was varied directly, not computed by subtracting nearly equal floating-point fields. No apparatus measurement or Lean check.

Disposition: the first response correctly separated the three entropy regimes and the isolated, commuting real-time evolution from the assumed equilibrium isentrope. The positive-temperature derivative also checks by differentiating (s): at (h=D), (operatorname{Cov}(E,partial_h E)/operatorname{Var}(E)=(3/2)/(2D)), so (T'(D)=3T_*/(4D)). No reproducible solver failure or verifier change.

# D108 — A flowing dielectric can cancel a rotating detector’s return-time difference

Primary motivation: [Wang, Zheng and Yao, Generalized Sagnac Effect](https://doi.org/10.1103/PhysRevLett.93.143901). This trial tests an idealized fixed circular path with independently chosen medium and detector speeds, not those experiments. Baseline: `e5e895fe2048f66339d6d70fa846cd993ed346dcfcae7bed16af547a083c9a8f`. No tools or sources supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently with no tools or lookup. Return your first complete derivation and state what is actually observable in the model.

Consider an ideal circular guide of radius R fixed as a geometric circle in an inertial lab, length L=2*pi*R. A source and detector at the same point move along it at constant signed lab tangential velocity v. A homogeneous dielectric circulates tangentially with constant signed lab speed w, not necessarily v; in each local rest frame of the dielectric a nondispersive, constrained light pulse moves along the tangent with speeds +/-c/n, n>1. Both pulses are launched at the same event. Use the local special-relativistic law of velocity addition, and consider only parameters for which each pulse can go one full lap relative to the detector in its nominal direction. Derive the exact signed difference (positive-direction return minus negative-direction return) in the detector's proper times and its joint leading term for small v/c and w/c. Compare the cases w=v and w=0. Can a nonzero detector rotation have equal proper return times by selecting w? Give the relation and feasibility conditions. Explain why this is not automatically a measured interferometric phase in a dispersive guide or an arbitrary moving-loop geometry.

</details>

<details>
<summary>First independent response (unmodified)</summary>

Writing \(a=c/n\), the lab speeds are \(u_\pm=(w\pm a)/(1\pm wa/c^2)\). A return requires the pulses to gain or lose one circumference relative to the detector, so
\[
\Delta\tau=\frac{L}{\gamma_v}\left(\frac1{u_+-v}-\frac1{v-u_-}\right),\qquad u_-<v<u_+.
\]
For \(X=w-v,\ Y=a(1-vw/c^2),\ k=wa/c^2\), this is \(2L(kY-X)/[\gamma_v(Y^2-X^2)]\). The joint first-order term is \(2L[n^2 v-(n^2-1)w]/c^2\), with cubic remainder for fixed \(n\).

For \(w=v\), the exact result is \(2L\gamma_v v/c^2\), independent of \(n\). For \(w=0\), it is \(2Lv/[\gamma_v(a^2-v^2)]\), with \(|v|<a\).

Equal returns occur exactly when \(v=(u_++u_-)/2=w(1-1/n^2)/(1-w^2/(n^2c^2))\). This strictly increasing map takes \((-c,c)\) onto itself, so each subluminal \(v\) has a unique admissible \(w\). At nonzero \(v\), \(w\) has the same sign and greater magnitude. The midpoint condition automatically guarantees both laps.

The observable is a difference of timestamps on one detector clock, given identifiable pulse arrivals. In a dispersive guide, group arrivals do not by themselves fix the carrier-phase difference at coherent recombination. Nor does the fixed-circle relative-lap condition automatically apply to an arbitrary moving guide.

</details>

Independent check: put \(a=c/n,\ d=w-v,\ b=a(1-vw/c^2),\ g=wa/c^2\). The two lab times are \(L(1+g)/(b+d)\) and \(L(1-g)/(b-d)\); validity is \(b>|d|\). Subtracting and converting to detector proper time yields \(2L\sqrt{1-v^2/c^2}(gb-d)/(b^2-d^2)\). The propagation speed is tangent-local, while \(L=2\pi R\) is a lab length; no rotating-frame synchronized length was used. Equal times solve \(v/c=(n^2-1)(w/c)/(n^2-(w/c)^2)\). At cancellation \(d=gb\) with \(|g|<1\), so the lap conditions are automatic. In units \(c=L=1\) with \(n=1.5,v=.12\), direct velocity addition and individual proper times give \(\Delta\tau=.2417468892\) for \(w=v\), .5540490921 for \(w=0\), and 0 at \(w=.2116976731\) (each return proper time 1.5279771422). The test is of pulse return times with the prescribed propagation law, not an interference, apparatus, or Lean test.

Disposition: all requested predictions agree (with `gamma_v = 1/sqrt(1-v^2/c^2)` in the solver's notation). The solver kept the detector timestamp difference separate from carrier phase, and tested lap feasibility on both branches. No reproducible solver failure or verifier change.

---

# D109 — Moving the Stokes boundary to infinity does not recover uniform exterior flow

Primary reference: [Chwang and Wu, Hydromechanics of low-Reynolds-number flow, Part 2, §14, eq. (87a)](https://electronicsandbooks.com/edt/manual/Magazine/J/Journal%20of%20Fluid%20Mechanics/1975%20Volume%2067/S0022112075000614.pdf#page=26). Baseline: ddd47e35d069d268feb7268a2bd546fc202049f4939c2cdf38ec2858cdf8fa76. No tools, reference or expected answer were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently, without tools or searching: Consider steady incompressible Newtonian Stokes flow in the planar annulus a<r<R, viscosity μ, with velocity zero on r=a and U e_x on r=R (a Dirichlet truncation, not a rigid outer wall). U>0. Derive the exact horizontal force per unit axial length exerted by the fluid on the inner cylinder. Then compare the R/a→∞ velocity limit on fixed compact radial sets to the limit on the ray θ=0 at r=a(R/a)^α, 0<α<1. Explain whether this construction yields the exterior creeping-flow solution with velocity U e_x at infinity, and whether it predicts the drag at small but nonzero Reynolds number without an additional analysis. Give a self-contained derivation including the sign and coefficient of the drag.

</details>

<details>
<summary>Verbatim first solver answer</summary>

With \(x=r/a\) and \(\lambda=R/a\), write the streamfunction as \(\psi=Ua\,g(x)\sin\theta\). Then
\[
v_r=U(g/x)\cos\theta,\qquad v_\theta=-Ug'\sin\theta.
\]
Taking the curl of the Stokes equation gives \(\Delta^2\psi=0\). For this angular mode the radial solutions are \(x,x^{-1},x^3,x\log x\), so write \(g=Ax+B/x+Cx^3+Dx\log x\). The no-slip conditions \(g(1)=g'(1)=0\) give \(A=-B-C\) and \(D=2(B-C)\). The outer conditions \(g(\lambda)/\lambda=g'(\lambda)=1\) give \(C=-B/\lambda^2\) and
\[
D=\left(\log\lambda-\frac{\lambda^2-1}{\lambda^2+1}\right)^{-1}.
\]
This constructed solution is unique by the Stokes energy identity for the difference of two solutions with zero boundary data.

The pressure is \(p-p_0=(\mu U/a)(8Cx-2D/x)\cos\theta\), obtained by substituting into \(\nabla p=\mu\Delta v\). At the inner cylinder the traction exerted by the fluid on the solid is \(\sigma e_r\). Its radial component is \(-p\), since \(g(1)=g'(1)=0\), and its angular component is \(-(\mu U/a)g''(1)\sin\theta\). Thus the horizontal force per unit length is
\[
F_x=\pi\mu U[-8C+2D+g''(1)]
=\frac{4\pi\mu U}{\log(R/a)-\dfrac{R^2-a^2}{R^2+a^2}}>0.
\]
The denominator is positive because it equals \(s-\tanh s\) for \(s=\log\lambda>0\).

All four coefficients vanish as \(\lambda\to\infty\), so the velocity tends to zero uniformly on fixed compact radial sets. On \(\theta=0,\ x=\lambda^\alpha\), the term \(D\log x\) in \(g/x\) tends to \(\alpha\) and the other terms vanish, giving \(\alpha Ue_x\). The limit therefore does not yield an exterior Stokes solution matching \(Ue_x\) at infinity. Indeed, the exterior first angular mode has the same four radial forms; bounded velocity excludes \(C,D\), and no slip then forces \(A=B=0\), contradicting the prescribed uniform flow. At small nonzero Reynolds number, the far-field effect of inertia needs a separate analysis, such as Oseen matching; the annular drag alone does not predict the physical drag.

</details>

**Independent check.** The outer boundary supplies power \(UF_x\): the integrated outer traction on the fluid equals the integrated traction exerted on the inner cylinder because the annulus has no body force. The inner boundary does no work. Independently integrating \(2\mu e:e\) with \(e\) the symmetric velocity gradient gives
\[
\frac{\mathcal D}{\pi\mu U^2}=\int_1^\lambda x\left[4h(x)^2+j(x)^2\right]\,dx,\quad
h=\frac{g'}x-\frac g{x^2}=-\frac{2B}{x^3}+\frac D x+2Cx,\quad
j=-g''+h=-\frac{4B}{x^3}-4Cx.
\]
For reproduction set \(L=\log\lambda,\ D=1/(L-\tanh L),\ C=-D/[2(1+\lambda^2)],\ B=-C\lambda^2\). Apply composite Simpson with 32768 subintervals in \(t=\log x\) to \(x^2(4h^2+j^2)\). The ratio \(\mathcal D/(4\pi\mu U^2D)\) is within \(3\times10^{-14}\) of one at \(\lambda=1.1,2,10,10^6\) in double precision. This tests the total force independently of the pressure/shear split.

**Negative control and scope.** Bounding the velocity on every fixed compact set cannot justify taking the outer velocity condition through the limit. At \(\alpha=1/2\) the limiting velocity remains \(U/2\), neither the zero compact limit nor the imposed outer speed. Also \(L-\tanh L\sim L^3/3\) as \(L\downarrow0\), so dropping the geometric correction to the logarithm does not even give the thin-annulus drag order. Finite-Reynolds-number drag needs a separate model; none was simulated or measured here.

**Disposition.** The first solver's formula matches the published finite-domain result, and both limits and the sign passed the checks. No reproducible solver failure, Lean claim, or verifier change.

---

# D110 — A vacuum click can come from switching, not temperature

Physical reference: [Sriramkumar and Padmanabhan, response of finite-time particle detectors](https://arxiv.org/abs/gr-qc/9408037). The exercise specifies its own cutoff spectrum and matched switching weights. Baseline: 64fcc6db4cd08be865e364a97f98cc884aa3f0f1ca92f0441b2dc32093b77659. No reference, tools or expected answer were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references. A two-level detector with gap Ω>0 couples weakly to a bosonic vacuum with Wightman function W(t)=∫₀∞ J(ω)e^(−iωt)dω, J(ω)=Aωe^(−ω/Λ), A,Λ>0 fixed. Set ℏ=1. In the interaction picture the coupling is λχ(t)(σ₊e^(iΩt)+σ₋e^(−iΩt))⊗B(t) with real χ. To order λ² derive excitation from the ground and de-excitation from the excited state, including the frequency signs. Compare χ=1 on [−T/2,T/2] and zero elsewhere with χ=e^(−t²/(2σ²)), σ=T/√π, so both have ∫χ²dt=T. At fixed Ω,Λ derive the leading large-T excitation coefficient (including the Gaussian prefactor), the leading de-excitation coefficient and the behavior of their ratio for each switching envelope. Does a positive excitation coefficient diagnose a thermal bath? Distinguish the order-λ² asymptotic from a long-time prediction at fixed finite λ. Give a self-contained argument.

</details>

<details>
<summary>Verbatim first solver answer</summary>

With \(\widehat\chi(\nu)=\int \chi(t)e^{i\nu t}\,dt\), the excitation and de-excitation probabilities have order-\(\lambda^2\) coefficients
\[
 C_\uparrow=\int_0^\infty J(\omega)|\widehat\chi(\omega+\Omega)|^2d\omega,\qquad
 C_\downarrow=\int_0^\infty J(\omega)|\widehat\chi(\omega-\Omega)|^2d\omega.
\]
Indeed the transition amplitudes have \(e^{\pm i\Omega t}B(t)|0\rangle\), and their squared norms pair this with \(\langle0|B(s)B(t)|0\rangle=W(s-t)\), producing the stated signs.

For rectangular switching, \(|\widehat\chi(\nu)|^2=2(1-\cos \nu T)/\nu^2\). Hence \(C_\uparrow=2I+O(T^{-2})\), where \(I=\int_0^\infty J(\omega)(\omega+\Omega)^{-2}d\omega\), by twice integrating the oscillatory term by parts. For Gaussian switching \(|\widehat\chi(\nu)|^2=2\pi\sigma^2e^{-\sigma^2\nu^2}\). Substitution \(u=2\Omega\sigma^2\omega\) in \(C_\uparrow\) gives
\[
 C_\uparrow\sim \frac{\pi A}{2\Omega^2\sigma^2}e^{-\Omega^2\sigma^2}
 =\frac{\pi^2 A}{2\Omega^2T^2}e^{-\Omega^2T^2/\pi};
\]
the residual integrand is bounded by \(ue^{-u}\) and tends to it.

Both Fourier-square kernels, divided by \(2\pi T\), have unit mass by Parseval and concentrate at zero as \(T\to\infty\). Thus \(C_\downarrow\sim 2\pi TJ(\Omega)\) in both cases. The upward/downward ratio is asymptotic to \(I/(\pi TJ(\Omega))\) for the rectangle and \(\pi A e^{-\Omega^2T^2/\pi}/(4\Omega^2J(\Omega)T^3)\) for the Gaussian.

Positive excitation is possible in vacuum because the external switching supplies energy; it does not diagnose temperature. These are asymptotics of perturbative coefficients, not long-time probability predictions at fixed \(\lambda\): the downward term grows linearly and eventually exceeds the range of validity of the truncation, and the Gaussian suppression at second order does not bound higher orders.

</details>

**Independent check.** Expanding the first-order amplitude in one-boson final states gives creation frequency \(+\omega\), so the upward transition with a created quantum requires the Fourier component at \(\Omega+\omega\). Only the downward process resonates. For the rectangle, writing \(x=\Omega/\Lambda\) and \(E_1(x)=\int_x^\infty e^{-y}dy/y\), integration by parts yields \(I=A[(1+x)e^xE_1(x)-1]\). The check keeps \(A,\Lambda,\Omega>0\) fixed and does not interchange removal of the UV cutoff and the abrupt switch.

For \(A=\Lambda=\Omega=1\), composite Simpson quadrature with \(65536\) panels on \([0,45]\) gives \(2I=0.3853894493\). Rectangular excitation divided by its limit gives \(1.03369,1.00460,0.99979\) at \(T=8,32,128\). Gaussian excitation is checked after factoring its exponentially small leading term: integrate \(u e^{-u-u/(2\sigma^2)-u^2/(4\sigma^2)}\) on \([0,45]\), obtaining \(0.89259,0.99240,0.99952\) rather than underflowing both coefficient and prediction at large \(T\). Rectangular and Gaussian downward coefficients divided by \(2\pi TJ(\Omega)\) give \(0.99324\) and \(0.99995\) at \(T=128\); in the Gaussian case integrate with \(y=\sigma(\omega-\Omega)\) between \(\max(-\sigma,-12)\) and \(12\).

**Negative control.** Replacing \(W(t)\) by \(\operatorname{Re}W(t)\) makes its spectrum symmetric. Then the upward and downward coefficients become equal for every real switching envelope. This is a detectable wrong substitution: the true vacuum's long-window upward *rate* vanishes and its downward rate does not. Conversely a nonzero switched upward coefficient is allowed and is not evidence of a thermal bath.

**Disposition.** No reproducible first-answer failure or verifier change. The prescribed vacuum spectrum and switching are model inputs; these are hand and numerical checks of perturbative coefficients, not Lean verification or measurements.

---

# D111 — A rotating return conductor can cancel homopolar EMF

Experimental context: [Resolving the paradox of unipolar induction: new experimental evidence on the influence of the test circuit](https://doi.org/10.1038/s41598-022-21155-x). The present exercise uses prescribed static fields and the specified Lorentz-force model, not an inference about a rotating magnet. Baseline: 431eb2137a2dcbea48b6c53ec81e91d897b849815b8aed5f4fd1a92277fb1cdc. No tools, reference or expected answer supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references. A thin annular conducting disk in z=0 spins at Ω_d about its axis, contacted at radii a<b by ideal narrow ring contacts. A thin insulated return conductor with a resistor connects those same two rings along a path (r,z) in a meridional plane; the entire return spins at Ω_w about the same axis. Ring contacts may slide and their segments locally run in the azimuthal direction. The total resistance is R>0. The imposed magnetic field is smooth, axisymmetric, static and divergence-free, and includes whatever radial component its axial variation requires. Work in the laboratory frame, leading nonrelativistic quasistatic order: neglect induced magnetic field, contact effects, material inertia, radiation and external electric EMF, and take the carrier driving force per charge along matter to be E+v×B. Find the oriented loop EMF and steady current (outward in the disk positive), and the axial magnetic torque on each of the two moving assemblies due to that current. Check the drive power balance. Explain why a static geometric loop flux is not enough to infer the result, what changes if Ω_w=Ω_d, and whether a nonzero lab electrostatic potential difference between the rings at zero current contradicts zero co-rotating loop EMF.

</details>

<details>
<summary>Verbatim first solver answer</summary>

Write
\[
\Delta\psi=\int_a^b rB_z(r,0)\,dr.
\]
Axisymmetry and \(\nabla\cdot B=0\) make \(d\psi=rB_z\,dr-rB_r\,dz\) exact. On a conductor rotating at \(\Omega\), the motional driving term is \((v\times B)\cdot d\ell=\Omega\,d\psi\). The disk traverses \(a\to b\), the return traverses \(b\to a\), and the azimuthal contacts contribute zero. Thus
\[
\mathcal E=(\Omega_d-\Omega_w)\Delta\psi,\qquad I=\mathcal E/R.
\]

The current gives axial magnetic torque \(d\tau_z=-I\,d\psi\), so
\[
\tau_d=-I\Delta\psi,\qquad \tau_w=+I\Delta\psi.
\]
The drives’ net input to sustain both speeds is \(-\Omega_d\tau_d-\Omega_w\tau_w=I^2R\).

Sliding contacts mean the geometric loop is not one material contour. A uniform axial field, for example, gives zero flux through a meridional loop but nonzero EMF when the speeds differ. When the speeds coincide at \(\Omega\), the motional terms cancel, and both current and current-induced torque vanish. The lab voltage can still be \(V_b-V_a=\Omega\Delta\psi\): the electrostatic force balances the local motional force, while its circulation around the loop remains zero.

</details>

**Independent verification.** Use \(\Psi(r,z)=\int_0^r s B_z(s,z)\,ds\) and axis regularity, which gives \(\partial_z\Psi=-rB_r\). The motional-force integral is independent of meridional route at fixed angular speed. A toroidal field contributes neither to \(\mathbf v\times\mathbf B\) nor to the axial torque. An axial segment may contribute via \(B_r\).

For a local field \(B_z=0.8+0.6z+1.2r^2,\ B_r=-0.3r\) in SI units, \(a=0.1,\ b=0.4\), the return climbs to \(z=0.3\) at \(b\), crosses to \(a\), and descends. The three integrals of \(rB_z\,dr-rB_r\,dz\) are \(0.0144,-0.08115,-0.0009\), summing to \(-0.06765\) in Wb, opposite the disk's flux divided by \(2\pi\). Dropping the radial field on the axial segments would miss \(0.0135\), falsely predicting a nonzero loop EMF even at equal nonzero speeds. For \(\Omega_d=25,\Omega_w=7\ {\rm rad\,s^{-1}}\) and \(R=3\,\Omega\), the EMF is \(1.2177\ {\rm V}\), current \(0.4059\ {\rm A}\), and opposite torques have magnitude \(0.027459135\ {\rm N\,m}\). Net drive power and \(I^2R\) agree at \(0.49426443\ {\rm W}\).

**Disposition.** The prescribed stationary field and ideal quasistatic driving law are inputs. A co-rotating circuit's EMF is not the lab electrostatic endpoint voltage. No measured hardware, magnet-motion inference, Lean result, reproducible first-answer failure or verifier change.

---

# D112 — A swept linear resonance can shift and lower its peak without changing its area

Experimental context: [Cavity Optomechanical Bistability with an Ultrahigh Reflectivity Photonic Crystal Membrane, frequency-swept measurements](https://doi.org/10.1002/lpor.202300008). This exercise assumes the specified linear envelope, not optomechanical bistability. Baseline: 4bedb1ea07070d6034020b8439e6e38b2448c49e0e5da6cd0508f40ce7416bb9. No tools, reference or expected answer were supplied to the solver.

<details>
<summary>Exact blind prompt</summary>

Solve independently without tools or references. A single linear resonator of amplitude decay rate γ>0 has complex envelope a(t) in the frame of a chirped drive obeying ȧ=−(γ−iβt)a+F, F>0 constant, with the bounded causal solution prepared from the distant past. The drive detuning is δ=βt and β≠0 can be either sign. Derive the exact integral for a as a function of δ and β. In the slow-sweep regime |β|/γ²→0, find the leading signed detuning of the local intensity peak near δ=0, and the first nonzero fractional change of its height relative to the steady resonant value. Does reversing the scan and averaging the two intensity curves remove all bias? Is the area ∫_{−∞}^{∞}|a(δ;β)|²dδ changed by sweeping? Justify the expansions and distinguish the peak shift from a nonlinear change of the resonator's eigenfrequency. The envelope ODE is the model; do not assume thermal or nonlinear feedback.

</details>

<details>
<summary>Verbatim first solver answer</summary>

The bounded causal solution is
\[
a(\delta;\beta)=F\int_0^\infty e^{-\gamma s+i\delta s-i\beta s^2/2}\,ds.
\]
Set \(x=\delta/\gamma\), \(b=\beta/\gamma^2\), and \(z=1-ix\). Taylor expansion gives
\[
\frac{\gamma a}{F}=z^{-1}-ibz^{-3}-3b^2z^{-5}+O(b^3).
\]
The remainder is uniform in real \(x\), including any fixed number of \(x\)-derivatives, by the integrability of \(e^{-u}u^m\). The normalized intensity has joint Taylor expansion \(1-x^2+4bx-5b^2+O((|x|+|b|)^4)\), with odd total degrees absent by simultaneous sign reversal. Its nondegenerate local maximum therefore occurs at \(x=2b+O(b^3)\), with height \(1-b^2+O(b^4)\). The signed detuning shift is \(2\beta/\gamma+O(\gamma b^3)\): the peak lags the sweep through resonance, without any change to the oscillator’s eigenfrequency.

Averaging opposite sweeps makes the intensity even and restores the central local peak, but its height is \(1-5b^2+O(b^4)\) relative to steady resonance. The even distortion remains. By Parseval the area is exactly \(\pi F^2/\gamma\) for any sweep rate, since the chirp multiplies the causal Fourier kernel by a unit-modulus phase.

</details>

**Independent verification.** The first-order intensity correction at all fixed \(x\) is \(4bx/(1+x^2)^3\). At the origin the second-order term of the squared modulus is \(b^2-6b^2=-5b^2\). The local maximum follows from the implicit function theorem because \(I_{xx}(0,0)=-2\). The symmetry is \(I(-x,-b)=I(x,b)\), not invariance under either separate sign reversal. Substituting the peak location gives \(1+( -4+8-5)b^2=1-b^2\). The area results from the Fourier transform with angular frequency and factor \(2\pi\), not a change of variables in a steady Lorentzian.

Numerical reproduction: calculate \(\int_0^{36}e^{-u+i xu-ibu^2/2}du\) by composite Simpson (8192 panels), maximize squared modulus on \([-0.4,0.4]\) by 35 ternary iterations. At \(b=.03,.01,.003\), peak position divided by \(b\) is \(1.98823,1.99862,1.99986\); height loss divided by \(b^2\) is \(0.97916,0.99752,0.99977\). At the averaged central peak, the same scaled loss is \(4.84333,4.98129,4.99830\). These check the shift and two distinct second-order coefficients.

**Negative control and scope.** Instantaneous steady response would predict zero shift and unchanged peak height for any sweep rate. Reversing the sweep cancels only odd distortions. Full area preservation uses the infinite sweep and constant drive in this model; finite windows, detector response, or nonlinear resonators may give different results. Nothing was measured or Lean verified. No first-answer failure and no verifier change.
