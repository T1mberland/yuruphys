# D06 — An impulse is short relative to what?

The [fixed-mass impulse example](https://github.com/T1mberland/yuruphys/blob/1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6/docs/IMPULSE.md)
correctly assumes no drag during the force impulse. This separate check
adds linear drag and asks which strength and timescale limits preserve
the usual formula. The [first pass](FIRST-PASS.md) preceded external
lookup and numerical checks. For the underlying first-order time
constant, see [MIT modeling notes](https://ocw.mit.edu/courses/2-003-modeling-dynamics-and-control-i-spring-2005/c2a4a0e8708c2c0d57d1d0c79d97f7aa_NotesInstallment1.pdf).

The dimensionless parameter is \(a=\gamma\epsilon/m_\epsilon\), the
ratio of pulse duration to the momentum relaxation time. An impulse
of net size \(J\) need not leave momentum \(J\): the exact release ratio
is \(\int_0^1 e^{-a(1-s)}\phi(s)\,ds\), for a nonnegative unit pulse
profile \(\phi\). The error from using 1 in its place is at most \(a\),
uniformly over this class. At fixed \(a>0\), the limit retains pulse
shape; for instance at \(a=1\) early, rectangular and late pulses
leave respectively 0.5285, 0.6321 and 0.7358 of their input momentum.
Here mass is fixed along each individual trajectory, not necessarily
across the family.

Run `node experiments/drag-impulse/run.mjs` to reproduce
18 Runge–Kutta controls. They compare the exact release formulas with
numerical integration and separately check input work minus drag heat
against the released kinetic energy. Same net force impulse is not the
same as same input work. This is an algebra and numerical benchmark,
not a physical experiment or Lean theorem; no actual independent solver
failure or new library requirement is claimed. The reviewer's important
scope question is whether \(\gamma\epsilon/m_\epsilon\to0\), rather
than merely \(\epsilon\to0\).
