# D11 — driven readout of a high-Q resonator

Assume an ideal linear single-mode resonator with unit mass, natural angular
frequency 1, and damping parameter γ in (0,1). At time 0 start a drive of
unit force proportional to sin(t). The initial displacement and velocity
are both zero; the equation is q''+2γq'+q=sin(t). The sensor samples at
times t=2πn, n a nonnegative integer, and the reported dimensionless signal
is -2γ q(2πn).

Find the finite-time readout formula and assess the substitution of the
periodic steady-state prediction when the quality factor grows. Consider a
fixed number of samples and also samples chosen with 2πnγ tending to a fixed
positive value. State which error is absolute and which is relative to the
steady signal. Give an explicit quantitative bound or one unambiguous
counterexample to a bound claimed uniform over these schedules. Supply a
reproducible numerical check; don't infer transient accuracy from a
frequency-domain gain formula alone.
