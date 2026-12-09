#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
lake build
lake env lean Audit.lean | tee audit.log
python3 scripts/check_axioms.py < audit.log
for test in PhysStep Perturbation Impulse Equipartition Continuum DivergentPartition; do
  lake env lean "YuruPhys/Tests/${test}.lean"
done
lake env lean Reports.lean | python3 scripts/physics_report.py --suite production --json-out reports.json
lake env lean YuruPhys/Tests/Ledger.lean | python3 scripts/physics_report.py --suite regression
lake env lean Benchmark.lean | python3 scripts/physics_report.py --json-out benchmark-reports.json
python3 scripts/benchmark_metrics.py --reports benchmark-reports.json --json-out benchmark-metrics.json
python3 -m unittest discover -s tests -v

# D02 scope pilot: keep the requested type outside the solver's theorem.
scope_src=experiments/expected-scope/Checked.lean
scope_dir="$(mktemp -d "$PWD/.lake/scope.XXXXXX")"
trap 'rm -rf "$scope_dir"' EXIT
lake env lean "$scope_src" | tee "$scope_dir/checked.log"
python3 scripts/physics_report.py < "$scope_dir/checked.log"
{
  cat "$scope_src"
  echo 'example : ExpectedScope.Uniform ExpectedScope.bad := ExpectedScope.pointwise_bad'
} > "$scope_dir/Reject.lean"
if lake env lean "$scope_dir/Reject.lean" > "$scope_dir/reject.log" 2>&1; then
  echo 'Scope error was accepted' >&2
  exit 1
fi
cat "$scope_dir/reject.log"
grep -qi 'type mismatch' "$scope_dir/reject.log"
grep -q 'ExpectedScope.Uniform ExpectedScope.bad' "$scope_dir/reject.log"
