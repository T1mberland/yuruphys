# C2.5 — Divergent classical perturbation theory

## Physical problem

For g>=0, consider the normalized classical partition integral

    Z(g)/Z(0) = [integral exp(-x²/2-g*x⁴/4) dx] / Z(0).

A formal exponential expansion suggests coefficients

    a_n = (-1)^n M_(2n)/(4^n n!),

where M_j is the Gaussian normalized moment of x^(2j).
The generic interface takes M_0=1 and M_(j+1)=(2j+1) M_j as
premises. For this particular integral they are established directly
from the Gaussian normalization and the Gamma recurrence.

## Formal calculation

The checked coefficient recurrence is

    a_0 = 1
    a_(n+1) = -[(4n+1)(4n+3)/(4(n+1))] a_n.

The first five coefficients are 1, -3/4, 105/32, -3465/128,
675675/2048. The formal power series uses Mathlib PowerSeries.mk;
PowerSeries.trunc N retains precisely the coefficients below N.
Neither definition asserts convergence or evaluates an analytic sum.

The ratio is positive and at least 4n. For every real g != 0,
the norm of a_(n+1) g^(n+1) is eventually at least twice the norm
of a_n g^n. All terms are nonzero. The Mathlib ratio test proves
that the ordinary series is not summable at any nonzero real g.
An ordinary HasSum claim is therefore false.

## Actual finite integral and asymptotic statement

The formal coefficients alone do not prove that the integral has
this asymptotic expansion. The separate real-integral interface
uses finite sums of the weighted Taylor terms. Given integrability
of each term, finiteIntegral proves that the normalized integral
of their sum is the finite polynomial sum P_N(g).

If Z(0)>0 and the actual weight is integrable, and the integrated
absolute remainder satisfies

    integral |w_g(x) - finiteWeight_N(g,x)| dx <= Z(0) B |g|^N,

then finiteApproximation proves

    |Z(g)/Z(0) - P_N(g)| <= B |g|^N.

With one B and the assumptions eventually valid along the chosen
filter, finiteBigO gives an actual Mathlib IsBigO statement.
Use the right-sided neighborhood of zero for the physical expansion.
The generic interface still takes the integrated remainder as a named
hypothesis. For the actual quartic weight with nonnegative coupling,
`Remainder.quartic_integrated_remainder` supplies the upper bound and
proves integrability of the difference, using Mathlib's Lagrange remainder
and Gaussian integrability. At cutoff N ≥ 1 the upper bound is
`g^N / (4^N * N!)` times the unnormalized Gaussian moment of `x^(4*N)`.
`Remainder.observed_partition_bound` combines this estimate with the
actual Gaussian recurrence, positive normalization, and integrability.
It proves the finite error bound for every cutoff N ≥ 1 and every
nonnegative coupling without assumed analytic witnesses. This does not
prove an optimal cutoff, an exponentially small remainder estimate, or
resummation.

No infinite sum/integral exchange is performed. No Borel or other
resummation is defined; any future such claim must carry a separate
prescription and analytic justification. Mathlib's totalized tsum
is not evidence of convergence, and is not used as a physical sum.

## Regression

The test source checks correct and wrong coefficients, a finite
truncation, nonsummability even at g=0.01, impossibility of an ordinary
HasSum claim at g!=0, and the need for an explicit integrated remainder
premise when claiming the actual analytic approximation.

The existing ledger reports the named assumptions and their types.
The formal divergence proof does not depend on the Gaussian moment
premises; those enter only when identifying the physical coefficients.
No new package dependencies.

    lake build
    lake env lean YuruPhys/Tests/DivergentPartition.lean
    lake env lean Audit.lean
    lake env lean Reports.lean | python3 scripts/physics_report.py --suite production
