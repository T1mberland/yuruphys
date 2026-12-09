# C2.1 — Small-angle pendulum

This first classical benchmark focuses on a ubiquitous physics shortcut:
dropping higher-order terms. It uses two distinct notions, never one
unqualified approximate equality.

## Textbook calculation

Let theta = epsilon*q, c = g/L, with epsilon independent of time.
For the pendulum theta'' + c*sin(theta) = 0, the usual derivation is

    sin(epsilon*q) = epsilon*q + O(epsilon^3)
    epsilon*q'' + c*epsilon*q = O(epsilon^3)
    q'' + c*q = O(epsilon^2)

The last line loses one order. The leading equation is the harmonic
oscillator q_0'' + c*q_0 = 0 with positive frequency sqrt(g/L).
It does not follow that the actual nonlinear period is exactly
2*pi*sqrt(L/g), or that an arbitrary solution is close to a specified
linear solution.

## Formal calculation: modulo the named parameter

In YuruPhys/Perturbation/EqMod.lean, use Mathlib polynomials R[X].
X represents one fixed expansion parameter. EqMod n p q means

    exists r : R[X], p = q + X^n*r

and is equivalent to equality of every coefficient of degree < n.
The precision n is explicit. This is finite formal algebra, not a
convergence claim. The coefficient ring can contain time-dependent
functions.

The checked library supports exact-equality lifting, transitivity,
addition and multiplication at common precision, weaker precision,
truncation (using Mathlib PowerSeries.trunc), multiplication by X,
and cancellation of a common X with one order lost. Substitutions must
preserve smallness: the substituted expression has an explicit X factor.
A coefficientwise operator preserves precision when its action on each
coefficient is specified; this is the formal time derivative rule, not
differentiation of an analytic big-O remainder.

The pendulum theorem formalLinearized uses three named premises:

    taylor       : EqMod 3 sinTheta (X*q)
    acceleration : thetaDD = X*qDD
    equation     : EqMod 3 (thetaDD + C c * sinTheta) 0

It derives EqMod 2 (qDD + C c*q) 0 by substitution, multiplication,
addition, factorization and the order-aware cancellation lemma.
formalLeading extracts the zeroth coefficient. The acceleration premise
is a statement about the chosen coefficientwise time derivative, not
differentiation with respect to X. The library supplies the scaling lemma.

## Analytic calculation: a real residual bound

Use the *actual proved* Mathlib theorem Real.abs_sub_sin_le:

    |x - sin(x)| <= |x|^3/6.

Let epsilon != 0, c >= 0, and |q| <= Q. Assume the exact scaled
equation epsilon*qDD + c*sin(epsilon*q) = 0. Algebra yields

    |epsilon| * |qDD + c*q|
        = c * |epsilon*q - sin(epsilon*q)|
       <= c * (Q^3/6) * |epsilon|^3,

and, since |epsilon|>0,

    |qDD + c*q| <= c * (Q^3/6) * |epsilon|^2.

The actual mathematical sine bound is proved/reused, not a new physics
assumption. residualOfBound also illustrates using a named local Taylor
bound if it is unavailable. scaledTimeDerivatives verifies constant
epsilon scaling from first/second derivative statements. residualBigO
uses Mathlib's filter-based IsBigO with a single fixed Q and eventual
nonzero-epsilon and exact-equation premises; take the punctured
neighborhood of zero for the usual asymptotic statement. Uniformity
over time needs a common bound Q and the equation at each time. No
stability estimate for solutions is established.

## Negative regression

The test source YuruPhys/Tests/Perturbation.lean proves that X^3 is zero
modulo X^3 but X^2 is not. Thus retaining precision 3 after dividing by X
is invalid. It also rejects substituting 1 for X in an arbitrary
equivalence modulo X, checks that the cancelX theorem cannot directly
prove an unchanged-order conclusion, and proves a counterexample to
sin(x)=x as an exact real equality. These are deliberately limited
tests, not a general automatic approximation checker.

## Reproduce

    lake build
    lake env lean YuruPhys/Tests/Perturbation.lean
    lake env lean Audit.lean
    lake env lean Reports.lean | python3 scripts/physics_report.py --suite production --json-out reports.json

The ledger lists actual outer proposition binders. Mathlib's proved
sine inequality is not an unresolved hypothesis in residualBounded.
Domain annotations are descriptive rather than an enforced type
system. Premise consistency remains unassessed unless a supported
conflict is detected. All results await the CI of the implementing PR.
