# C2.4 — Mass-spring chain and the continuum limit

## Discrete model

Let a>0 be the spacing of a one-dimensional chain, rho the mass per unit
length, and T the tension parameter. The mass at a site is rho*a and
the spring constant is T/a. With a smooth interpolant U(t,x), take
u=U(t,x), up=U(t,x+a), um=U(t,x-a), and utt the time acceleration.
The assumed Newton equation is

    (rho*a) utt = (T/a) (up - 2u + um).

The exact scaling theorem gives

    rho utt = T (up - 2u + um)/a².

No limit has yet been taken. Other forces, boundaries, or scaling regimes
are not covered.

## Formal Taylor calculation

Use the previously implemented EqMod n p q for equality of formal
coefficients below order n. X denotes a. The two named Taylor premises
are up and um equal modulo X^4 to the respective third-order Taylor
polynomials:

    P± = u ± X ux + X² uxx/2 ± X³ uxxx/6.

Checked cancellation gives P+ - 2u + P- = X² uxx. With the
denominator-cleared lattice equation at precision 4, use cancelX twice:

    rho utt = T uxx  (mod X²).

The zeroth coefficient satisfies the leading wave equation. This is
a formal result; it is not an exact identity for actual nonzero spacing.

## Real residual estimate

The independent analytic check assumes both signed Taylor remainders
have absolute value at most B*a^4, with a>0. These are named quantitative
premises, not inferred from the mere existence of a few derivatives.
The theorem centeredError proves

    |(up - 2u + um)/a² - uxx| <= 2 B a².

Combining with exact lattice scaling, for T>=0,

    |rho utt - T uxx| <= 2 T B a².

The sampledWaveResidual theorem makes the identification of samples and
derivatives of U(t,x) explicit and records C³ spatial and C² temporal
regularity separately from the two Taylor bounds. Regularity is a
conservative declared premise for the derivative interpretation; the
algebraic estimate itself uses the quantitative bounds and lattice
equation. It does not establish a fourth-order Taylor bound from C³.
For fixed rho,T and a common B, the residual tends to zero at a fixed
sample (uniformly only with a common bound over the domain). This
does not establish stability or convergence of discrete trajectories.
For positive rho,T, the speed parameter c=sqrt(T/rho) satisfies c²=T/rho.

## Why limits cannot freely commute with derivatives

Set f_a(x)=a sin(x/a), for a nonzero real a. Mathlib verifies

    |f_a(x)| <= |a|    for every x
    f_a'(0) = 1.

The epsilon-delta uniform convergence statement and derivative identity
are checked separately, while the derivative of the zero limit is zero.
Uniform convergence of functions alone is insufficient to exchange
differentiation and the limit. Extra derivative control is necessary.

## Regression and trust boundary

CI checks that cancellation of X² cannot preserve fourth-order precision,
the wrong lattice scaling fails numerically, both Taylor obligations
are needed, and a quartic profile can have a nonzero centered-difference
error despite a valid remainder bound. The limit counterexample uses
actual derivatives and trigonometric functions.

The ledger reports explicit Taylor, interpolation/regularity and lattice
premises. Consistency is not certified by a successful implication. No
actual lattice-solution convergence or general thermodynamic limit theorem
is claimed. The initial implementation awaits CI.

    lake build
    lake env lean YuruPhys/Tests/Continuum.lean
    lake env lean Audit.lean
    lake env lean Reports.lean | python3 scripts/physics_report.py --suite production
