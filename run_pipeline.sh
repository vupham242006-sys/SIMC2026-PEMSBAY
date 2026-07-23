#!/usr/bin/env bash
# Standalone PEMS-BAY pipeline. Paths are relative to this script's own
# folder (data/, artifacts/, figs/) -- works on Linux/Mac. For native
# Windows (no bash), use run_pipeline.bat instead.
set -e

cd "$(dirname "$0")/src"
python3 prep_metr.py
for h in 3 6 12; do
  python3 forecast_metr.py "$h"
done
python3 baselines_metr.py
python3 model_compare.py
python3 compare_conformal.py
python3 reliability.py
python3 extras_casestudy.py
python3 predict_incident.py
python3 plots_metr.py
python3 plots_maps.py
python3 plots_workflow.py
python3 plots_arch.py
python3 plots_casestudy.py
python3 plots_compare.py
python3 plots_extra.py
python3 plots_incident_pr.py

echo ">>> DONE. Artifacts: ../artifacts  Figures: ../figs"
