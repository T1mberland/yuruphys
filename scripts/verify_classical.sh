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

# Experimental holdout: preserve the first attempt's diagnostic without
# making its outcome the pass condition. The corrected baseline must pass.
if lake env lean experiments/duffing/FirstAttempt.lean; then
  echo "Duffing trial: unchanged first attempt passed"
else
  echo "Duffing trial: unchanged first attempt did not pass"
fi
lake env lean experiments/duffing/MathlibBaseline.lean
