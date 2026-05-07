#!/usr/bin/env bash
# ============================================================
#  Export STEP (and STL) from the CadQuery source.
#  Requires: Python 3.9+ and the `cadquery` package.
#
#  One-time install:
#      pip install cadquery
#
#  Usage:
#      chmod +x export_step.sh
#      ./export_step.sh
#
#  Output (same directory):
#      mothers_day_pot.step   -- universal CAD format
#      mothers_day_pot.stl    -- mesh for slicers
# ============================================================

set -euo pipefail

cd "$(dirname "$0")"

if ! python3 -c "import cadquery" &>/dev/null; then
    echo "ERROR: cadquery is not installed for python3."
    echo "Install with:  pip install cadquery"
    exit 1
fi

python3 mothers_day_pot.py
