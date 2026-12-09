# D05 — A spatial residual is not trajectory stability

The [original lattice example](https://github.com/T1mberland/yuruphys/blob/1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6/docs/CONTINUUM.md) explicitly proves only
a residual bound and already makes this distinction. This new comparison
is a reviewer check, not an independently observed AI failure, and it does
not alter the original theorem. See the classical [Lax–Richtmyer paper](https://math.berkeley.edu/~wilken/228B.S07/LaxRichtmyer.pdf).

## Matched claim, different time integrators

For a periodic chain with norm \(\|z\|_h^2=h\sum_j|z_j|^2\), let \(D_h\)
be the forward difference. The continuous-time grid error with exactly
matched position and velocity satisfies \(e''=-c^2D_h^*D_he+R\).
Summation by parts bounds \(\|e(t)\|_h\) by
\(\int_0^t(t-s)\|R(s)\|_hds\). One may differentiate
\(\sqrt{\|e'\|_h^2+c^2\|D_he\|_h^2+\eta^2}\) first, then let \(\eta\downarrow0\)
to avoid division by zero. The norm controls trajectories at fixed time
horizon, not peak positions or an arbitrary time-discrete method.

Explicit forward Euler on the same even grid, at \(\Delta t=\nu h/c\),
amplifies the checkerboard mode by \(\sqrt{1+4\nu^2}\) each step
in the coordinates \((\omega_h z,v)\), \(\omega_h=2c/h\).
For general vanishing time steps, uniform boundedness of the
forward-Euler evolution in these mode coordinates over fixed horizons
requires and follows from \(\Delta t=O(h^2)\). This follows from
\(\log(1+4c^2\Delta t^2/h^2)/\Delta t\): when \(\Delta t\le h\)
it is comparable to \(\Delta t/h^2\); when \(\Delta t>h\) it is at
least a positive constant times \(1/\Delta t\). The claim is
bounded stability, not a sharp full-discretization error theorem.

At \(\nu=1/2\) the leapfrog checkerboard recurrence instead preserves
the positive form \(x^2+y^2-xy\). The numerical control compares both
recurrences at exactly that Courant number and independently checks the
low spatial mode of the continuous-time grid. No claim is made about
the critical leapfrog endpoint or arbitrary discretizations.

## Verification boundary

The Lean file isolates the two elementary energy identities and the
coercivity of the leapfrog form at the tested parameter. It does not
prove the ODE energy estimate or connect these scalar identities to
all modes of a lattice. Those scope and stability obligations cannot
be inferred from the original residual theorem. Run the figures with
`node experiments/lattice-stability/numeric.mjs`. No
library feature or new dependency is included.

## Verified outcome

[CI passed](https://github.com/T1mberland/yuruphys/actions/runs/48320559423/job/148361605143)
for the three scalar identities and all four numerical cases. At 64
sites the forward Euler high-mode energy-coordinate norm is multiplied
by (2^{48}); the leapfrog position stays at or below its initial
amplitude in the tested example. The low-mode sampled semidiscrete
error divided by (h^2) is approximately 7.75 over the tested grids.
Do not infer control of the whole lattice from the verified algebra or
this finite sample. Plain Lean suffices for the identities.
