"""Check Lean axiom reports for designated public theorems."""
import re
import sys

EXPECTED = {
    "YuruPhys.Checked.pure", "YuruPhys.Checked.assume",
    "YuruPhys.Checked.map", "YuruPhys.Checked.combine",
    "YuruPhys.Checked.dischargeHead", "YuruPhys.Checked.close",
    "YuruPhys.Phi4.twoPoint", "YuruPhys.Phi4.twoPointOfIdentities",
    "YuruPhys.Phi4.Formal.coeff_normalized",
    "YuruPhys.Phi4.Formal.coeff_sd_zero",
    "YuruPhys.Phi4.Formal.coeff_sd_succ",
    "YuruPhys.Phi4.Formal.coeff_sd",
    "YuruPhys.Phi4.Formal.formalHolds",
    "YuruPhys.Phi4.Formal.even_unique",
    "YuruPhys.Phi4.Formal.checked_even_unique",
    "YuruPhys.Phi4.Formal.firstJet_holds",
    "YuruPhys.Phi4.Formal.firstJet_witness",
    "YuruPhys.Phi4.Formal.twoPoint_coefficients",
    "YuruPhys.Phi4.Formal.checked_twoPoint_coefficients",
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
