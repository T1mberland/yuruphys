# C2.2 — Classical impulse and distributional jumps

## Physics calculation

An ideal force F(t)=J delta(t-t0) acts on a particle of constant mass m.
The velocity has a step at t0, with values vMinus and vPlus on the two
sides; no other force or impulses are included in this benchmark.
The common informal integration of Newton's equation gives

    m (vPlus - vMinus) = J
    vPlus = vMinus + J/m       (m > 0).

Instead of treating delta as an ordinary function, the Lean example uses
Mathlib's genuine distributions on the real line, paired with smooth
compactly supported test functions. The distribution derivative acts by

    <D T, phi> = - <T, phi'>.

For the step function v(t), the local boundary rule is

    integral phi'(t) v(t) dt = (vMinus - vPlus) phi(t0).

This is the boundary calculation obtained by integrating phi' on the
two half-lines and using compact support. It is an explicit hypothesis
in this version, not a proved integration theorem. Local integrability
of the step is a separate hypothesis, used to justify the function-to-
distribution embedding. The exact form of Newton's equation is also
a premise, namely m • D(v) = J • delta(t0).

The checked derivation is

    <D(v), phi> = - integral phi'(t) v(t) dt
                = (vPlus - vMinus) phi(t0)
                = <(vPlus - vMinus) delta(t0), phi>.

Substitute into Newton's equation, combine scalar multiples and evaluate
against a smooth probe with phi(t0)=1. Mathlib's smooth bump function
constructs this probe; its existence is not assumed. Consequently the
delta coefficient is unique, giving the momentum jump. Dividing by mass
requires the explicitly stated positivity premise in velocityAfterOfJump.

## Kinetic energy without undefined products

The usual work-energy manipulation may encounter v(t)*delta(t-t0),
which is not canonically defined for discontinuous v. Do not choose a
point value of v at the impulse or silently multiply distributions.
Instead use endpoint algebra:

    Delta K = m(vPlus^2-vMinus^2)/2
            = [m(vPlus-vMinus)](vPlus+vMinus)/2
            = J(vPlus+vMinus)/2.

This is a conditional consequence of the jump law, not a general work
integral for a singular force. A separate regularization prescription
would be required for a product with a discontinuous factor.

## Type and rule restrictions

TimeTest is Mathlib's smooth compactly supported test-function type;
TimeDistribution is the continuous dual. delta takes a time and returns
a distribution, not a real number. Ordinary pointwise multiplication,
powers, and division by a time function are not available on this type.
This is a minimal typed interface, not a new distribution algebra or a
general checker of singular products. Smooth multipliers can be developed
separately when needed.

CI checks that ill-typed delta evaluation, squaring, multiplication and
division are rejected, and checks zero-mass and sign counterexamples.
The premise ledger reports the actual boundary, regularity and physical
equation hypotheses, not an unconditional analytic jump theorem.

## Reproduce

    lake build
    lake env lean YuruPhys/Tests/Impulse.lean
    lake env lean Audit.lean
    lake env lean Reports.lean | python3 scripts/physics_report.py --suite production

No new package dependencies. The first draft awaits CI verification.
