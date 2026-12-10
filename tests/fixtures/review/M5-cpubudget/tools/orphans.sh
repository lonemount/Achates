#!/usr/bin/bash
# The program of the gate-side cause of M5-cpubudget's OVER CAP in M5-T10b's step-2 gate (docs/reviews/M5-T10b.md, "F5's repair, the
# reviewer's round", F6; not a fixture, and run.sh does not run it). It runs the branch's real supervisor (scripts/GateSupervisor.java,
# started as scripts/gate-supervise.sh starts it) on tools/orphans-tier.sh: gate.sh's prelude, then a step that leaves <n> short-lived
# orphans, then gate.sh's own timed stage on the named sets. The supervisor reaps an adopted process only in its cleanup walk at the
# tier's end, so the orphans stay in /proc as its zombies through the stage, and every ProcessHandle walk (the supervisor's own 5 Hz
# accounting; a set's supervisor copies) reads them all. Usage, from the repository root (about 3 minutes with M5-cpubudget):
#   bash tests/fixtures/review/M5-cpubudget/tools/orphans.sh <n> <set>...
#   bash tests/fixtures/review/M5-cpubudget/tools/orphans.sh <n> sleep:<seconds>   (M5-cpubudget-f3: a stand-in stage, one step that
#                                                                                   sleeps; run.sh --deep's check 15)
# Prints the table (the sets' rows, "the gate's own shell") and the census. What would hold: the census line `after` shows no zombie
# of the supervisor, and a set's row and the supervisor's CPU do not grow with <n>.
set -u
[ $# -ge 2 ] || { echo "usage: orphans.sh <n> <set>..." >&2; exit 2; }
n="$1"; shift
export M5CB_ROOT="$PWD" M5CB_SETS="$*" M5CB_ORPHANS="$n"
M5CB_CACHE="$(mktemp -d)"; M5CB_OUT="$(mktemp)"; export M5CB_CACHE M5CB_OUT
trap 'rm -rf "$M5CB_CACHE" "$M5CB_OUT"' EXIT
control=$(/usr/bin/env -i /usr/bin/mktemp -d /tmp/achates-tier.XXXXXXXX)
export -p > "$control/environment"
export -pf >> "$control/environment"
/usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED \
  -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC --source 21 scripts/GateSupervisor.java "$control" \
  "$PWD/tests/fixtures/review/M5-cpubudget/tools/orphans-tier.sh" gate > "$M5CB_OUT.table" 2>&1; rc=$?
grep -E '^(review fixtures|stand-in stage|the gate|total|OVER CAP)' "$M5CB_OUT.table"
echo "census (orphans: $n):"; cat "$M5CB_OUT"; rm -f "$M5CB_OUT.table"
exit "$rc"
