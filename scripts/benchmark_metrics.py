#!/usr/bin/env python3
"""Count matched proof bodies and compare their actual Lean theorem reports.

No timing or independent-agent success rate is inferred. Count nonempty,
non-comment physical source lines between BEGIN/END markers, including
continuation lines. The shared theorem headers/imports and library
implementation are deliberately excluded on both sides.
"""
import argparse
import json
from pathlib import Path
import re

CASES = {
    "pendulum": "Pendulum",
    "impulse": "Impulse",
    "equipartition": "Equipartition",
    "continuum": "Continuum",
    "divergent": "Divergent",
}

def count_bodies(source):
    blocks = {}
    current = None
    for raw in source.splitlines():
        line = raw.strip()
        start = re.fullmatch(r"-- BEGIN (direct|api):([a-z]+)", line)
        if start:
            key = start.groups()
            if current is not None or key in blocks:
                raise ValueError("Nested or duplicate benchmark marker")
            current = key
            blocks[key] = 0
        elif line == "-- END":
            if current is None:
                raise ValueError("Unmatched END")
            current = None
        elif current and line and not line.startswith("--"):
            blocks[current] += 1
    expected = {(mode, case) for case in CASES for mode in ("direct", "api")}
    if current is not None or set(blocks) != expected or not all(blocks.values()):
        raise ValueError("Incomplete benchmark blocks")
    return blocks

def compare_reports(records):
    names = {r["theorem"]: r for r in records}
    if len(names) != len(records) or len(names) != 2 * len(CASES):
        raise ValueError("Missing or duplicate paired reports")
    for case, suffix in CASES.items():
        direct, api = (names["YuruPhys.Benchmark." + mode + suffix]
                       for mode in ("direct", "api"))
        for r in (direct, api):
            if not r["axiom_policy_passed"] or r["consistency_status"] != "not_assessed":
                raise ValueError(f"{case}: unexpected verification state")
        for key in ("theorem_type", "declared_premises", "conclusion"):
            if direct[key] != api[key]:
                raise ValueError(f"{case}: mismatched {key}")
    return names

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=Path("Benchmark.lean"))
    parser.add_argument("--reports", type=Path, required=True)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    blocks = count_bodies(args.source.read_text(encoding="utf-8"))
    names = compare_reports(json.loads(args.reports.read_text(encoding="utf-8")))
    rows = []
    print("Case | direct proof lines | API proof lines | declared proposition binders")
    for case, suffix in CASES.items():
        n = len(names["YuruPhys.Benchmark.api" + suffix]["declared_premises"])
        row = {"case": case, "direct_lines": blocks["direct", case],
               "api_lines": blocks["api", case], "premises": n}
        rows.append(row)
        print(f"{case} | {row['direct_lines']} | {row['api_lines']} | {n}")
    totals = {k: sum(row[k] for row in rows) for k in ("direct_lines", "api_lines")}
    print("Total:", totals)
    print("Five matched statements; neither side discharges extra physical premises.")
    if args.json_out:
        args.json_out.write_text(json.dumps({"cases": rows, "totals": totals}, indent=2) + "\n")

if __name__ == "__main__":
    main()
