#!/bin/sh
# Export every part for every printer: stl/<printer>/<part>.stl
# Usage: ./export.sh [OpenSCAD binary]
set -e
cd "$(dirname "$0")"
O="${1:-/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD}"
for printer in fuse1 x2d; do
  mkdir -p "stl/$printer"
  for p in front back plunger sensor_plug; do
    "$O" --backend=manifold -q -o "stl/$printer/$p.stl" \
      -D "part=\"$p\"" -D "printer=\"$printer\"" badge_case.scad
    echo "stl/$printer/$p.stl"
  done
done
