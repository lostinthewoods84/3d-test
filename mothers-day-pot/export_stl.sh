#!/usr/bin/env bash
# ============================================================
#  Export STL from OpenSCAD source
#  Requires: openscad (CLI)  https://openscad.org/downloads.html
#
#  Usage:
#    chmod +x export_stl.sh
#    ./export_stl.sh
#
#  Output: mothers_day_pot.stl  (same directory)
# ============================================================

set -euo pipefail

SCAD="mothers_day_pot.scad"
STL="mothers_day_pot.stl"

if ! command -v openscad &>/dev/null; then
    echo "ERROR: openscad not found."
    echo "Install from https://openscad.org/downloads.html"
    echo "Or on Ubuntu/Debian: sudo apt install openscad"
    exit 1
fi

echo "Rendering ${SCAD} → ${STL} ..."
openscad -o "${STL}" "${SCAD}"
echo "Done: ${STL}"

# Optional mesh validation (requires OpenSCAD 2023+ or admesh)
if command -v admesh &>/dev/null; then
    echo ""
    echo "Running mesh validation with admesh..."
    admesh "${STL}"
fi
