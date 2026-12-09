"""Check Lean axiom reports for designated public theorems."""
import re
import sys

EXPECTED = {
    "YuruPhys.Checked.pure", "YuruPhys.Checked.assume",
    "YuruPhys.Checked.map", "YuruPhys.Checked.combine",
    "YuruPhys.Checked.dischargeHead", "YuruPhys.Checked.close",
    "YuruPhys.Phi4.twoPoint", "YuruPhys.Phi4.twoPointOfIdentities",
    "YuruPhys.QED.incoming_s",
    "YuruPhys.QED.incoming_u",
    "YuruPhys.QED.outgoing_s",
    "YuruPhys.QED.outgoing_u",
    "YuruPhys.QED.wardIncoming",
    "YuruPhys.QED.wardOutgoing",
    "YuruPhys.QED.wrongSign_counterexample",
    "YuruPhys.QED.wardIncomingSteps",
    "YuruPhys.QED.wardOutgoingSteps",
    "YuruPhys.Formal.formalIBPStep",
    "YuruPhys.Perturbation.EqMod.refl",
    "YuruPhys.Perturbation.EqMod.ofEq",
    "YuruPhys.Perturbation.EqMod.symm",
    "YuruPhys.Perturbation.EqMod.trans",
    "YuruPhys.Perturbation.EqMod.add",
    "YuruPhys.Perturbation.EqMod.mul",
    "YuruPhys.Perturbation.EqMod.coeff_eq",
    "YuruPhys.Perturbation.EqMod.iff_coeff",
    "YuruPhys.Perturbation.EqMod.weaken",
    "YuruPhys.Perturbation.EqMod.mulX",
    "YuruPhys.Perturbation.EqMod.cancelX",
    "YuruPhys.Perturbation.EqMod.comp",
    "YuruPhys.Perturbation.EqMod.coefficientwise",
    "YuruPhys.Perturbation.EqMod.coefficientwise_mulX",
    "YuruPhys.Perturbation.EqMod.truncate_eqMod",
    "YuruPhys.Classical.Pendulum.formalLinearized",
    "YuruPhys.Classical.Pendulum.formalLeading",
    "YuruPhys.Classical.Pendulum.scaledTimeDerivatives",
    "YuruPhys.Classical.Pendulum.residualOfBound",
    "YuruPhys.Classical.Pendulum.sinTaylorBound",
    "YuruPhys.Classical.Pendulum.residualBounded",
    "YuruPhys.Classical.Pendulum.residualBigO",
    "YuruPhys.Classical.Pendulum.linearFrequency",
    "YuruPhys.Classical.Pendulum.sine_not_identity",
    "YuruPhys.Classical.Impulse.delta_pair",
    "YuruPhys.Classical.Impulse.derivative_pair",
    "YuruPhys.Classical.Impulse.normalizedProbe",
    "YuruPhys.Classical.Impulse.deltaCoefficient",
    "YuruPhys.Classical.Impulse.delta_not_zero",
    "YuruPhys.Classical.Impulse.jumpDerivative",
    "YuruPhys.Classical.Impulse.momentumJump",
    "YuruPhys.Classical.Impulse.velocityAfterOfJump",
    "YuruPhys.Classical.Impulse.energyChangeOfJump",
    "YuruPhys.Classical.Impulse.kineticEnergyChange",
    "YuruPhys.Classical.Equipartition.flux_hasDerivAt",
    "YuruPhys.Classical.Equipartition.boundaryBalance",
    "YuruPhys.Classical.Equipartition.equipartitionWithBoundary",
    "YuruPhys.Classical.Equipartition.equipartition",
    "YuruPhys.Classical.Equipartition.finiteBoundary",
    "YuruPhys.Classical.Equipartition.zeroNormalizationNotEnough",
    "YuruPhys.Classical.Continuum.taylorCancellation",
    "YuruPhys.Classical.Continuum.centeredFormal",
    "YuruPhys.Classical.Continuum.formalWave",
    "YuruPhys.Classical.Continuum.formalLeading",
    "YuruPhys.Classical.Continuum.latticeScaling",
    "YuruPhys.Classical.Continuum.centeredError",
    "YuruPhys.Classical.Continuum.waveResidual",
    "YuruPhys.Classical.Continuum.sampledWaveResidual",
    "YuruPhys.Classical.Continuum.waveSpeed",
    "YuruPhys.Classical.Continuum.oscillatoryBound",
    "YuruPhys.Classical.Continuum.oscillatoryUniform",
    "YuruPhys.Classical.Continuum.oscillatoryDerivative",
    "YuruPhys.Classical.Continuum.derivativeLimitCounterexample",
    "YuruPhys.Classical.DivergentPartition.ratio_pos",
    "YuruPhys.Classical.DivergentPartition.ratio_ge",
    "YuruPhys.Classical.DivergentPartition.coefficient_ne_zero",
    "YuruPhys.Classical.DivergentPartition.coefficientFromMoments",
    "YuruPhys.Classical.DivergentPartition.firstCoefficients",
    "YuruPhys.Classical.DivergentPartition.truncation_coeff",
    "YuruPhys.Classical.DivergentPartition.term_norm_succ",
    "YuruPhys.Classical.DivergentPartition.divergent",
    "YuruPhys.Classical.DivergentPartition.normalizedTermIntegral",
    "YuruPhys.Classical.DivergentPartition.finiteIntegral",
    "YuruPhys.Classical.DivergentPartition.finiteApproximation",
    "YuruPhys.Classical.DivergentPartition.finiteBigO",
    "YuruPhys.Classical.DivergentPartition.Remainder.taylor_bound",
    "YuruPhys.Classical.DivergentPartition.Remainder.quartic_pointwise",
    "YuruPhys.Classical.DivergentPartition.Remainder.quartic_integrated_remainder",
    "YuruPhys.Classical.DivergentPartition.Remainder.gaussianNormalization_pos",
    "YuruPhys.Classical.DivergentPartition.Remainder.actualMoment_zero",
    "YuruPhys.Classical.DivergentPartition.Remainder.actualMoment_succ",
    "YuruPhys.Classical.DivergentPartition.Remainder.observed_partition_bound",
}
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def audit(text):
    seen = set()
    errors = []
    pattern = r"'([^']+)' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)"
    for match in re.finditer(pattern, text):
        name, dependencies = match.groups()
        if name in seen:
            errors.append(f"duplicate axiom report: {name}")
        seen.add(name)
        actual = {s.strip() for s in (dependencies or "").split(",") if s.strip()}
        if actual - ALLOWED:
            errors.append(f"{name}: unexpected axioms {actual - ALLOWED}")
    if EXPECTED - seen:
        errors.append(f"missing axiom reports: {EXPECTED - seen}")
    if re.search(r"\b(?:sorryAx|sorry)\b", text):
        errors.append("sorry detected in audit output")
    return errors


if __name__ == "__main__":
    failures = audit(sys.stdin.read())
    if failures:
        sys.exit("\n".join(failures))
    print(f"Axiom reports checked for {len(EXPECTED)} designated theorems.")
