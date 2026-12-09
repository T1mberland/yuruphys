import json
import sys
from pathlib import Path

tag = "YURUPHYS_REPORT "
records = [json.loads(line.partition(tag)[2])
           for line in Path(sys.argv[1]).read_text().splitlines()
           if tag in line]
assert len(records) == 4, [r["domain"] for r in records]
alias, explicit, expanded, negative = records
assert alias["theorem"] == expanded["theorem"]
assert alias["theorem_type"] == expanded["theorem_type"]
assert alias["dependency_policy"] == explicit["dependency_policy"]
assert expanded["dependency_policy"] == "conservative_one_named_outer_definition"
assert len(alias["declared_premises"]) == 0
assert len(explicit["declared_premises"]) == len(expanded["declared_premises"]) == 5
assert [p["type"] for p in explicit["declared_premises"]] == [
    p["type"] for p in expanded["declared_premises"]
]
assert expanded["axiom_policy_passed"] and expanded["consistency_status"] == "not_assessed"
print("Ledger scope: legacy alias 0; explicit 5; opt-in unfolding 5")
assert negative["theorem"].endswith(".wrapped_negative")
assert not negative["declared_premises"]
assert negative["conclusion"].startswith("¬"), negative["conclusion"]
print("Negation report:", negative["result_status"], repr(negative["conclusion"]),
      [r["type"] for r in negative["declared_premises"]])
