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
