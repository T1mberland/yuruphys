import json
import unittest
from scripts.physics_report import parse, validate


def fixture():
    return {
        "schema_version": 1,
        "theorem": "Example",
        "theorem_type": "True",
        "domain": "test",
        "source": "",
        "binders": [],
        "declared_premises": [],
        "conclusion": "True",
        "dependency_policy": "conservative_all_outer_proposition_binders",
        "axioms": [],
        "axiom_policy_passed": True,
        "inference_status": "kernel_checked",
        "result_status": "no_proposition_premises",
        "premise_status": "none_declared",
        "consistency_status": "not_assessed",
        "conflicts": [],
    }


class LedgerTest(unittest.TestCase):
    def test_parse_and_validate(self):
        r = fixture()
        self.assertEqual(parse("info: YURUPHYS_REPORT " + json.dumps(r)), [r])
        self.assertFalse(validate([r]))

    def test_missing(self):
        with self.assertRaises(ValueError):
            parse("no report")

    def test_duplicate(self):
        self.assertTrue(validate([fixture(), fixture()]))

    def test_unapproved_axiom(self):
        r = fixture()
        r["axioms"] = ["sorryAx"]
        self.assertTrue(validate([r]))

    def test_no_claim_of_general_consistency(self):
        r = fixture()
        r["consistency_status"] = "consistent"
        self.assertTrue(validate([r]))

    def test_hidden_premise(self):
        r = fixture()
        r["binders"] = [{"role": "premise", "name": "h", "type": "False"}]
        self.assertTrue(validate([r]))

    def test_production_rejects_known_conflict(self):
        r = fixture()
        b = {"role": "premise", "name": "h", "type": "False"}
        r.update(binders=[b], declared_premises=[b],
                 result_status="conditional_conflict_detected",
                 premise_status="not_independently_verified",
                 consistency_status="known_conflict",
                 conflicts=["h: explicit False premise"])
        self.assertTrue(validate([r]))

    def test_suite_requires_all_records(self):
        self.assertTrue(validate([fixture()], "production"))
