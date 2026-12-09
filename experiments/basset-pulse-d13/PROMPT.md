# D13 solver prompt: pulse response of an unsteady Stokes sphere

Consider a sphere initially at rest in an infinite, still Newtonian fluid in the unsteady Stokes approximation. Use the dimensionless linear Basset model (effective inertia includes added mass)
\[
  v'(t)+v(t)+\frac{b}{\sqrt{\pi}}\int_0^t\frac{v'(\tau)}{\sqrt{t-\tau}}\,d\tau=f(t),
  \qquad v(0)=0,\quad b>0 .
\]
Compare two applied forces: (I) \(f(t)=1\) for \(0<t<1\), zero otherwise; (II) \(f(t)=1\) for \(0<t<1\), \(-1\) for \(1<t<2\), zero otherwise. Values at switching instants do not matter. The forcing is off when the late-time velocity is measured.

Derive the first nonzero asymptotic term of \(v(t)\) for each force as \(t\to\infty\), including sign, coefficient and a justified bound of smaller order for the residual. Compare with the prediction obtained by setting \(b=0\). Propose a stable numerical check for fixed \(b>0\), and state any assumptions used in going from transform-domain manipulations to time-domain conclusions. If you attempt a Lean verification, separate what is proved from what is merely assumed. Do not substitute the steady gravitational-settling problem for the pulse problem.
