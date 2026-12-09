import unittest
from functools import lru_cache
from scripts.phi4_reference import moment
from scripts.check_axioms import audit, EXPECTED

    
@lru_cache(maxsize=None)
def recurrence(k, n):
    """Independent implementation of the Lean coefficient recursion."""
    if n == 0:
        return int(k == 0)
    if n == 1:
        return 0
    return (n-1)*recurrence(k, n-2) - (recurrence(k-1, n+2) if k else 0)


class Phi4Test(unittest.TestCase):
    def test_two_point(self):
        self.assertEqual(moment(2, 3), [1, -3, 24, -297])

    def test_all_orders_recurrence_against_gaussian_oracle(self):
        for n in range(15):
            self.assertEqual([recurrence(k, n) for k in range(9)], moment(n, 8))

    def test_normalization(self):
        self.assertEqual(moment(0, 8), [1] + [0]*8)

    def test_schwinger_dyson(self):
        order = 8
        for n in range(13):
            a, b, c = (moment(k, order) for k in (n+2, n+4, n))
            for k in range(order + 1):
                self.assertEqual(a[k] + (b[k-1] if k else 0), (n+1)*c[k])


class AuditTest(unittest.TestCase):
    def setUp(self):
        self.clean = "\n".join(f"'{name}' depends on axioms: [propext, Classical.choice]" for name in sorted(EXPECTED))

    def test_clean(self):
        self.assertFalse(audit(self.clean))

    def test_missing(self):
        self.assertTrue(audit("\n".join(self.clean.splitlines()[1:])))

    def test_sorry(self):
        self.assertTrue(audit(self.clean.replace("propext", "sorryAx", 1)))

    def test_unapproved_axiom(self):
        self.assertTrue(audit(self.clean.replace("propext", "physicalMiracle", 1)))

    def test_no_axioms(self):
        self.assertFalse(audit(self.clean.replace("depends on axioms: [propext, Classical.choice]", "does not depend on any axioms")))


if __name__ == '__main__':
    unittest.main()
