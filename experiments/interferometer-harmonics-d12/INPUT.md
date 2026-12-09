# D12 — phase readout with finite modulation depth

An ideal balanced interferometer reports a normalized signal
I(t) = cos(φ + a cos(t)) over a full modulation period 0 <= t <= 2π.
Assume the modulation amplitude a > 0 and the drive phase are known,
and that noiseless signed cosine Fourier coefficients are available.
The static phase φ is unknown and may lie anywhere modulo 2π.

Calibrate the first harmonic: determine its exact dependence on a and φ,
derive the small-a approximation with its domain of accuracy, and test whether
the first harmonic can be used to distinguish opposite static phases across a
non-infinitesimal range of a. Then ask whether adding the second harmonic
always restores phase identifiability. Provide one strategy that still works
near any failure you exhibit, and distinguish mathematical identifiability
from numerical conditioning. Use a numerical check if the failure depends
on a non-elementary constant.
