# C2.3 — Classical equipartition and boundary terms

## Physics calculation

For one quadratic momentum degree of freedom at a fixed configuration,
take H(p)=p²/(2m)+V, m>0 and beta>0. Here V is independent of p.
Set w(p)=exp(-beta H(p)), Z=integral w, and I=integral (p²/(2m))*w.
The normalized momentum expectation is I/Z. We do not construct the
full joint configuration-momentum ensemble or exchange its integrations.

The textbook derivation integrates a total derivative:

    d/dp [p w(p)] = w(p) - 2 beta [p²/(2m)] w(p)
    B = integral d/dp [p w(p)] = Z - 2 beta I.

The first line follows from the product and chain rules. The second is
linear integration with explicit integrability hypotheses. No exchange
of derivative and integral is needed. For Z != 0, the corrected result is

    I/Z = (1 - B/Z)/(2 beta).

Only after adding the separately named hypothesis B=0 does this reduce to

    <p²/(2m)> = 1/(2 beta) = k_B T/2.

The boundary cancellation is a standard Gaussian decay argument on the
whole real line, but we deliberately leave that analytic argument as
a named premise. The actual functions, Lebesgue/Bochner integrals and
differentiation are Mathlib objects. The code checks the product and chain
rules and the linear integral algebra. The normalization and both
integrability requirements remain separate premises because Mathlib's
totalized integral can be zero outside its integrable domain.

## Negative example

Set beta=m=1 and V=0, but integrate over p in [0,1]. The fundamental
theorem of calculus gives the derivative integral as

    [p exp(-p²/2)]_0^1 = exp(-1/2) > 0.

The theorem finiteBoundary proves positivity using actual interval
integration and the proved derivative formula. There is no general
"integral of derivative = 0" simplification. The regression suite
also checks that a zero normalization cannot be canceled, the boundary
premise is required by the theorem interface, and the erroneous factor
1/beta is inconsistent with the correct balance.

The finite-interval example demonstrates why a boundary correction
cannot be ignored in general; the whole-line theorem is about the
specified canonical momentum weight, not all integration domains.

## Reproduce

    lake build
    lake env lean YuruPhys/Tests/Equipartition.lean
    lake env lean Audit.lean
    lake env lean Reports.lean | python3 scripts/physics_report.py --suite production

The ledger prints the exact six hypotheses of equipartition, including
positive mass/temperature parameter, integrability, nonzero normalization
and the boundary rule. Consistency is separately unassessed unless an
existing limited diagnostic detects a conflict. No new dependencies or
global physical axioms. New proof scripts await CI.
