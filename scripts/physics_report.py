"""Validate and render the JSON ledger records emitted by Lean.

Production reports fail closed on a detected conflict or unapproved axiom.
Regression fixtures may contain explicitly expected conflicts; this is not
an override for production proofs. A clean report never certifies consistency.
"""
import argparse
import json
from pathlib import Path
import sys

MARKER = "YURUPHYS_REPORT "
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
LITERAL_POLICY = "conservative_all_outer_proposition_binders"
UNFOLDED_POLICY = "conservative_one_named_outer_definition"
UNFOLDED_FIXTURES = {
    "YuruPhys.LedgerTests.unfoldedLiteral",
    "YuruPhys.LedgerTests.unfoldedFalse",
    "YuruPhys.LedgerTests.unfoldedNegation",
}
PRODUCTION = {
    "YuruPhys.QED.wardIncomingSteps": (6, "not_assessed"),
    "YuruPhys.QED.wardOutgoingSteps": (6, "not_assessed"),
    "YuruPhys.QED.wrongSign_counterexample": (0, "not_assessed"),
    "YuruPhys.Formal.formalIBPStep": (1, "not_assessed"),
    "YuruPhys.Classical.Pendulum.formalLinearized": (3, "not_assessed"),
    "YuruPhys.Classical.Pendulum.formalLeading": (3, "not_assessed"),
    "YuruPhys.Classical.Pendulum.scaledTimeDerivatives": (2, "not_assessed"),
    "YuruPhys.Classical.Pendulum.residualOfBound": (4, "not_assessed"),
    "YuruPhys.Classical.Pendulum.sinTaylorBound": (0, "not_assessed"),
    "YuruPhys.Classical.Pendulum.residualBounded": (4, "not_assessed"),
    "YuruPhys.Classical.Pendulum.residualBigO": (2, "not_assessed"),
    "YuruPhys.Classical.Pendulum.linearFrequency": (2, "not_assessed"),
    "YuruPhys.Classical.Pendulum.sine_not_identity": (0, "not_assessed"),
    "YuruPhys.Classical.Impulse.delta_pair": (0, "not_assessed"),
    "YuruPhys.Classical.Impulse.derivative_pair": (0, "not_assessed"),
    "YuruPhys.Classical.Impulse.normalizedProbe": (0, "not_assessed"),
    "YuruPhys.Classical.Impulse.deltaCoefficient": (1, "not_assessed"),
    "YuruPhys.Classical.Impulse.delta_not_zero": (0, "not_assessed"),
    "YuruPhys.Classical.Impulse.jumpDerivative": (2, "not_assessed"),
    "YuruPhys.Classical.Impulse.momentumJump": (3, "not_assessed"),
    "YuruPhys.Classical.Impulse.velocityAfterOfJump": (2, "not_assessed"),
    "YuruPhys.Classical.Impulse.energyChangeOfJump": (1, "not_assessed"),
    "YuruPhys.Classical.Impulse.kineticEnergyChange": (3, "not_assessed"),
    "YuruPhys.Classical.Equipartition.flux_hasDerivAt": (1, "not_assessed"),
    "YuruPhys.Classical.Equipartition.boundaryBalance": (3, "not_assessed"),
    "YuruPhys.Classical.Equipartition.equipartitionWithBoundary": (5, "not_assessed"),
    "YuruPhys.Classical.Equipartition.equipartition": (6, "not_assessed"),
    "YuruPhys.Classical.Equipartition.finiteBoundary": (0, "not_assessed"),
    "YuruPhys.Classical.Equipartition.zeroNormalizationNotEnough": (0, "not_assessed"),
    "YuruPhys.Classical.Continuum.taylorCancellation": (0, "not_assessed"),
    "YuruPhys.Classical.Continuum.centeredFormal": (2, "not_assessed"),
    "YuruPhys.Classical.Continuum.formalWave": (3, "not_assessed"),
    "YuruPhys.Classical.Continuum.formalLeading": (3, "not_assessed"),
    "YuruPhys.Classical.Continuum.latticeScaling": (2, "not_assessed"),
    "YuruPhys.Classical.Continuum.centeredError": (3, "not_assessed"),
    "YuruPhys.Classical.Continuum.waveResidual": (5, "not_assessed"),
    "YuruPhys.Classical.Continuum.sampledWaveResidual": (7, "not_assessed"),
    "YuruPhys.Classical.Continuum.waveSpeed": (2, "not_assessed"),
    "YuruPhys.Classical.Continuum.oscillatoryBound": (0, "not_assessed"),
    "YuruPhys.Classical.Continuum.oscillatoryUniform": (1, "not_assessed"),
    "YuruPhys.Classical.Continuum.oscillatoryDerivative": (1, "not_assessed"),
    "YuruPhys.Classical.Continuum.derivativeLimitCounterexample": (0, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.ratio_pos": (0, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.ratio_ge": (0, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.coefficient_ne_zero": (0, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.coefficientFromMoments": (2, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.firstCoefficients": (0, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.truncation_coeff": (1, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.term_norm_succ": (0, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.divergent": (1, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.normalizedTermIntegral": (2, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.finiteIntegral": (3, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.finiteApproximation": (6, "not_assessed"),
    "YuruPhys.Classical.DivergentPartition.finiteBigO": (3, "not_assessed"),
}
REGRESSION = {
    "YuruPhys.LedgerTests." + name: (count, status)
    for name, count, status in [
        ("exactAlgebra", 0, "not_assessed"),
        ("unusedRule", 1, "not_assessed"),
        ("directConflict", 2, "known_conflict"),
        ("reversedConflict", 2, "known_conflict"),
        ("closedConflict", 1, "known_conflict"),
        ("falsePremise", 1, "known_conflict"),
        ("indirectConflict", 3, "not_assessed"),
        ("duplicateValue", 2, "not_assessed"),
        ("wrappedLiteral", 0, "not_assessed"),
        ("unfoldedLiteral", 1, "not_assessed"),
        ("unfoldedFalse", 1, "known_conflict"),
        ("unfoldedNegation", 0, "not_assessed"),
    ]
}


def parse(text):
    reports = []
    for line in text.splitlines():
        if MARKER in line:
            reports.append(json.loads(line.split(MARKER, 1)[1]))
    if not reports:
        raise ValueError("No Lean physics report records found")
    return reports


def validate(reports, suite=None):
    expected = {"production": PRODUCTION, "regression": REGRESSION}.get(suite)
    seen = set()
    errors = []
    for r in reports:
        name = r["theorem"]
        if name in seen:
            errors.append(f"{name}: duplicate record")
        seen.add(name)
        premises = r["declared_premises"]
        consistency = r["consistency_status"]
        policy = r["dependency_policy"]
        if r["schema_version"] != 1 or policy not in {LITERAL_POLICY, UNFOLDED_POLICY}:
            errors.append(f"{name}: unsupported schema or dependency policy")
        expected_policy = UNFOLDED_POLICY if suite == "regression" and name in UNFOLDED_FIXTURES else LITERAL_POLICY
        if expected is not None and policy != expected_policy:
            errors.append(f"{name}: wrong dependency policy for selected suite")
        if premises != [b for b in r["binders"] if b["role"] == "premise"]:
            errors.append(f"{name}: premise ledger disagrees with binder roles")
        if set(r["axioms"]) - ALLOWED or not r["axiom_policy_passed"]:
            errors.append(f"{name}: unapproved global axioms")
        if consistency not in {"not_assessed", "known_conflict"}:
            errors.append(f"{name}: unsupported consistency claim")
        if bool(r["conflicts"]) != (consistency == "known_conflict"):
            errors.append(f"{name}: inconsistent conflict status")
        want = ("conditional_conflict_detected" if consistency == "known_conflict"
                else "conditional" if premises else "no_proposition_premises")
        if r["result_status"] != want or r["inference_status"] != "kernel_checked":
            errors.append(f"{name}: wrong verification status")
        if r["premise_status"] != ("not_independently_verified" if premises else "none_declared"):
            errors.append(f"{name}: wrong premise status")
        if consistency == "known_conflict" and not (
            suite == "regression" and REGRESSION.get(name, (0, ""))[1] == "known_conflict"
        ):
            errors.append(f"{name}: contradictory premises detected")
        if suite == "regression" and name.endswith(".unfoldedNegation") and not r["conclusion"].startswith("¬"):
            errors.append(f"{name}: negated conclusion was not preserved")
        if expected is not None and expected.get(name) != (len(premises), consistency):
            errors.append(f"{name}: unexpected premise count or consistency status")
    if expected is not None and seen != set(expected):
        errors.append(f"Missing/unexpected records: {set(expected) ^ seen}")
    return errors


def render(reports):
    for r in reports:
        print(f"\n{r['theorem']} [{r['result_status']}]")
        print(f"  Inference: {r['inference_status']}; premises: {r['premise_status']}")
        print(f"  Domain: {r['domain']}; source: {r['source'] or '(not supplied)'}")
        print(f"  Consistency: {r['consistency_status']} (limited diagnostics)")
        if r["dependency_policy"] == UNFOLDED_POLICY:
            print("  Premise view: outer binders after one named definition was unfolded")
        for b in r["declared_premises"]:
            print(f"  premise {b['name']}: {b['type']}")
        for c in r["conflicts"]:
            print(f"  CONFLICT: {c}")
        print(f"  Conclusion: {r['conclusion']}")
        print("  Global axioms:", ", ".join(r["axioms"]) or "none")
        print("  Full theorem type:", r["theorem_type"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--suite", choices=["production", "regression"])
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    try:
        reports = parse(sys.stdin.read())
        errors = validate(reports, args.suite)
    except (ValueError, KeyError, TypeError) as exc:
        sys.exit(f"Invalid ledger: {exc}")
    render(reports)
    if args.json_out:
        args.json_out.write_text(json.dumps(reports, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    if errors:
        sys.exit("\n".join(errors))


if __name__ == "__main__":
    main()
