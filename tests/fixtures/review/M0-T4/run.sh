#!/usr/bin/env bash
# Runs every M0-T4 review fixture against a checkout. Usage, from anywhere:
#   tests/fixtures/review/M0-T4/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script
# instead (scripts/gate.sh, `review fixtures: M0-T4`). The work is in check.sh, which locates
# the checkout from its own path, so this runs the copy of check.sh under <repo root>.
set -u
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
check="$root/tests/fixtures/review/M0-T4/check.sh"
[ -f "$check" ] || { echo "run: $check not found" >&2; exit 1; }
if bash "$check"; then
  echo "M0-T4 review fixtures: all ok"
else
  echo "M0-T4 review fixtures: FAILED" >&2
  exit 1
fi
