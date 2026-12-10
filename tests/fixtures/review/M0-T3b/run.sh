#!/usr/bin/env bash
# Runs every M0-T3b review fixture against a checkout. Usage, from anywhere:
#   tests/fixtures/review/M0-T3b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; this script is the
# evidence runner until the gate picks these up (M0-T7 or later).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
fail=0
bash "$here/keywords.sh" "$root" || fail=1
( cd "$root/lean" && lake build AchatesExec >/dev/null 2>&1 ) || { echo "run: lake build AchatesExec failed in $root/lean" >&2; exit 1; }
for f in RootIsEmpty RootImportsAllModules; do
  ( cd "$root/lean" && lake env lean "$here/$f.lean" ) || fail=1
done
[ "$fail" = 0 ] && echo "M0-T3b review fixtures: all ok"
exit "$fail"
