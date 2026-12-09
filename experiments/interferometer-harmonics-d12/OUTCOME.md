# D12 outcome: signed harmonics and phase blind spots

Root candidate checked by exact algebra, an exact rational sign bracket,
and an independent numerical representation (direct quadrature). Not a blind
solver study, a Lean proof, or an experimental instrument claim.

Use \(c_n=\pi^{-1}\int_0^{2\pi}I(t)\cos(nt)\,dt\) for \(n\ge1\).
The [Jacobi–Anger expansions](https://dlmf.nist.gov/10.12) give
\[
c_n=2J_n(a)\cos(\phi+n\pi/2),\quad
c_1=-2J_1(a)\sin\phi,\quad c_2=-2J_2(a)\cos\phi,\quad
c_3=2J_3(a)\sin\phi.
\]
One signed harmonic with nonzero gain distinguishes \(\phi\) from \(-\phi\)
unless \(\sin\phi=0\) (then they are the same phase modulo \(2\pi\)), but does
not handle the unrelated ambiguity between \(\phi\) and \(\pi-\phi\).
Its small-depth calibration is \(-a\sin\phi\), with
\(\lvert c_1+a\sin\phi\rvert\le|\sin\phi|a^3/8\).
To derive the bound, take the odd part in \(a\cos t\), use
\(|\sin u-u|\le |u|^3/6\), and integrate \(\cos^4 t\).
Thus the gain after division by \(a\) has error at most \(a^2/8\);
this does not approximate an unrestricted phase by its angle.

## Counterexample and recovery

There is an exact zero \(a_*\) of \(J_1\) in \((3.8,3.9)\). The script
proves opposite signs at the rational endpoints by alternating series:
divide \(J_1(a)\) by \(a/2>0\), use odd/even truncated bounds at
3.8 and 3.9 respectively, and compute the signs exactly as integers.
The terms decrease from index one on for \(a<4\), so the truncation
bounds are valid. The decimal root from binary64 is only a check,
not the proof of its existence. At \(a_*\), both \(\phi\) and \(-\phi\)
give the same first **and second** coefficients because the first is
zero and the second sees only \(\cos\phi\).

The [Bessel recurrence and derivative](https://dlmf.nist.gov/10.6)
give \(J'_1(a_*)=-J_2(a_*)\), and \(J'_1(a_*)\ne0\) by simplicity of
positive Bessel zeros (or uniqueness for the Bessel ODE away from zero);
hence \(J_2(a_*)\ne0,\ J_3(a_*)=4J_2(a_*)/a_*\ne0\). Continuity makes
second-plus-third usable in a neighborhood of this blind spot, with
the same modulation and recorded signal. This requires retaining the
third signed coefficient rather than only the first two.

More generally the first four harmonics suffice in the exact known-depth
model for every \(a>0\): neither pair \(J_1,J_3\) nor \(J_2,J_4\) can vanish
together, by the recurrence and the fact that adjacent Bessel functions
of these orders have no common positive zero. The odd pair provides
\(\sin\phi\), the even pair \(\cos\phi\). Conditioning at a fixed \(a\)
is controlled by the smaller of the two gain norms
\(2\sqrt{J_1^2+J_3^2}\) and \(2\sqrt{J_2^2+J_4^2}\).
Both positive does not mean both well separated from zero uniformly in
modulation depth. These are noiseless identifiability statements, not an
accuracy guarantee for an uncalibrated or noisy photodetector.

Run the script with Node. At the approximate root 3.8317059702 and
phases \(\pm0.73\), the second coefficient is about −0.600252 in both
cases, while the third changes sign (about ±0.560770). The first
coefficient is at the rounding floor. Direct periodic quadrature
agrees with the Bessel series on the test cases.
