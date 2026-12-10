#!/usr/bin/env bash
# The power of the proof of the Gradle lock (M3-T13a review, round 4, M3-T13d; --deep).
#   tools/race-power.sh <repo root> [<rounds>]
# gate.sh --prove-gradle-lock judges 8 rounds of two builds together with the lock (no failed build, no incomplete entry) and only
# reports the rounds without it. A race is by chance: on a host where two `compileJava --rerun-tasks` of frontend/lift never overlap in
# their writes (a quiet host, a fast javac), the rounds with the lock pass whatever the lock does, and the proof proves nothing. This runs
# the rounds without the lock (gate.sh's own gradle_race_rounds, in a scratch copy of the checkout) and fails when none of them shows
# the race: then the proof's pass that day is no evidence, and should be read with this number beside it. Twelve rounds by default:
# the builder's 30 rounds gave 7 failed builds and 5 short entries, the proof's 8 gave 3 and 1, so twelve quiet rounds are a sign and
# not a chance (about one in a hundred at the proof's rate).
set -u
root="$(cd "$1" && pwd)"; rounds="${2:-12}"
cd "$root" || exit 1
# shellcheck source=/dev/null
. scripts/gate.sh
GATE_PUBLISH=0
MEMO_FILES="$(tree_files "$PWD")"
s="$(scratch_make "")" || { echo "FAIL no scratch copy"; exit 1; }
trap 'scratch_drop "$s"' EXIT
echo "scratch copy $s; $rounds round(s) of two compileJava --rerun-tasks of frontend/lift, no lock"
r="$(gradle_race_rounds "$s" "$rounds" nolock)"
failed="${r% *}"; short="${r#* }"
echo "without the lock: $failed round(s) with a failed build, $short cache entr(ies) with classes missing"
if [ "$((failed + short))" -gt 0 ]; then
  echo "ok   the race shows on this host: the proof's rounds with the lock have power"
  exit 0
fi
echo "FAIL $rounds rounds without the lock showed no failed build and no incomplete entry: the proof's rounds with the lock pass whatever the lock does"
exit 1
