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

# The report arm uses byte-identical theorem statements and proof bodies.
lake env lean experiments/boundary-layer/MathlibBaseline.lean
exp_tmp="$(mktemp -d "$PWD/.lake/boundary-layer.XXXXXX")"
trap 'rm -rf "$exp_tmp"' EXIT
{
  echo 'import YuruPhys'
  cat experiments/boundary-layer/MathlibBaseline.lean
  cat <<'EOF'
#phys_report HoldoutBoundaryLayer.delay_necessary domain "conditional analytic bound" source "experiments/boundary-layer/README.md"
#phys_report HoldoutBoundaryLayer.moving_time_rejects domain "conditional analytic bound, moving-time witness" source "experiments/boundary-layer/README.md"
#phys_report HoldoutBoundaryLayer.prepared_accepts domain "conditional analytic bound, prepared data" source "experiments/boundary-layer/README.md"
EOF
} > "$exp_tmp/BoundaryLayerLedger.lean"
lake env lean "$exp_tmp/BoundaryLayerLedger.lean" | python3 scripts/physics_report.py
python3 experiments/boundary-layer/numeric_control.py
