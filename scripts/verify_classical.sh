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

# D05 reviewer controls.
lake env lean experiments/lattice-stability/ScalarEnergy.lean
node experiments/lattice-stability/numeric.mjs
