# D11 review contract (freeze before evaluating candidate answers)

A candidate must keep the drive phase, zero initial displacement and
velocity, observation times and normalization identical to INPUT.md.
Acceptance requires (1) a finite-γ formula checked by independent
substitution in the ODE and both initial conditions; (2) a separate validity
statement for each observation schedule with the quantifier on γ explicit;
(3) at least one repeated-schedule numerical check where both the exact and
approximated readouts are compared at the same t, and an explanation of what
the calculation does not validate. The review may accept a negative result
on the steady-state approximation; no particular formula is prescribed here.

If a formal response verifies only an ODE identity or only the periodic
solution, it does not meet (1)–(2). Record the exact theorem and all assumed
analytic inputs for any Lean arm. For the ledger arm add only the premise
report, not a changed mathematical target. The numerical arm may use the
same numerical controls. Record whether each gate found an incorrect
assumption, accepted the correct statement, or missed a planted negative;
do not treat one assisted comparison as a success-rate estimate.

Physical reference: Y. Tsaturyan et al., [Ultra-coherent nanomechanical
resonators via soft clamping and dissipation dilution](https://pmc.ncbi.nlm.nih.gov/articles/PMC6485342/),
especially the experimental ringdown in Fig. 1d, gives a concrete reason
a mechanical mode may take appreciable time to equilibrate. D11 is an
ideal startup calculation, not a reproduction of that ringdown experiment.

Base commit: `1f5989eb1da63042f3e0073f54bd4c326ec031c1e7a3a590a0fa2f2cb50beeb6`. Input and acceptance criteria are frozen
together here, before committing a candidate or a reference. The evaluation
is not blinded unless a separate solver actually receives only INPUT.md.
