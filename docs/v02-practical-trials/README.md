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
