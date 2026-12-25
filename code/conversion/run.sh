#!/usr/bin/env bash
# Re-run the BIDS conversion of mendeley_7tcrj59w2p from a local copy of the source release (converter commit ca02b73ce3).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> <source release dir> [work dir]
# The census_row.json input is not included in this repository, so this script is for reference.
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at <source release dir> instead of the campaign path
# (./path_to_data). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; SRC=$(cd "$3" && pwd); WORK=${4:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id mendeley_7tcrj59w2p --source "$SRC" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/mendeley_7tcrj59w2p.json" --commit ca02b73ce3
