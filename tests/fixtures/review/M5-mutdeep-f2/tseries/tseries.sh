#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2): T as a series of the reviewer's own (I4, J2, the ninth note's Z1 to Z4), on the branch's bytes.
# Base T, then each named plant, each a run of mutation/test-reads.sh from one commit, the series' one store new and empty before each
# run (the old one renamed aside), its start and end listings recorded, each plant restored with `git status --short` empty after it;
# each plant compared with base T by the built comparison (CompareTestReads) against the rows its own printout names (Z3).
#   bash tests/fixtures/review/M5-mutdeep-f2/tseries/tseries.sh <new empty series directory beneath /var/tmp> [plant ...]
# Plants (tseries/plants/PlantRv2<name>Test.java): T1 T2 T3 T4 T5 T6 T7 T8 W1 P1, and any other file there by its name.
# Expected T exits: 1 for T1 T2 T3 T7 T8 P1 and any plant listed in RED_PLANTS; 2 for one in STOP_PLANTS; 0 otherwise. Prints one line per run; exit 1 on any miss.
set -uo pipefail
CO=$(pwd -P); here=$(cd "$(dirname "$0")" && pwd -P)
[ -x "$CO/mutation/test-reads.sh" ] || { echo "run from the worktree's root"; exit 2; }
APPEND=0; if [ "${1:-}" = --append ]; then APPEND=1; shift; fi   # --append: more plants in an existing series, its base T and store path kept (Z1)
SER=$(realpath -e "${1:?series directory}"); shift
case "$SER" in /var/tmp/*) ;; *) echo "the series directory must lie beneath /var/tmp"; exit 2 ;; esac
if [ "$APPEND" = 1 ]; then
  [ -f "$SER/base/comparison.result.tsv" ] && [ "$(cat "$SER/head")" = "$(git rev-parse HEAD)" ] || { echo "no base T of this commit in $SER"; exit 2; }
else
  [ -z "$(find "$SER" -mindepth 1 -maxdepth 1 -print -quit)" ] || { echo "the series directory is not empty"; exit 2; }
fi
status() { git status --short -- . ':!tests/fixtures/review/M5-mutdeep-f2'; }   # the reviewer's own set may be uncommitted; nothing else
[ -z "$(status)" ] || { echo "the worktree is not clean"; status; exit 2; }
JDK=${JAVA_HOME:-/opt/java/openjdk}
if [ "$APPEND" = 0 ]; then
mkdir "$SER/classes" "$SER/empty"
"$JDK/bin/javac" --release 21 --enable-preview --class-path "$SER/empty" --source-path "$SER/empty" -d "$SER/classes" \
  "$CO/mutation/CompareTestReads.java" "$CO/mutation/CodeCacheReading.java" 2> "$SER/javac.err" || { cat "$SER/javac.err"; exit 2; }
git rev-parse HEAD > "$SER/head"
fi
RED=" T1 T2 T3 T7 T8 P1 ${RED_PLANTS:-} "
TESTS=$CO/frontend/cli/src/test/java/achates/cli
plant=
restore() {
  [ -z "$plant" ] || rm -f "$TESTS/PlantRv2${plant}Test.java"
  rm -f "$CO/mutation/plant-rv2-T4.txt"
}
trap restore EXIT
bad=0
one() {   # one <name> <wanted T exit>
  local name=$1 want=$2 run=$SER/$1
  mkdir "$run"; git rev-parse HEAD > "$run/head"
  if [ -e "$SER/store" ]; then mv "$SER/store" "$SER/store.before-$name"; fi
  mkdir "$SER/store"
  "$JDK/bin/java" --class-path "$SER/classes" CompareTestReads --list "$SER/store" "$run/store.start.tsv"
  cat /sys/fs/cgroup/cpu.stat > "$run/cpu-start"; date +%s.%N > "$run/wall-start"; cut -d' ' -f1-3 /proc/loadavg > "$run/load-start"
  ( export ACHATES_CACHE=$SER/store; unset ACHATES_CACHE_BELOW; "$CO/mutation/test-reads.sh" "$run" ) > "$run/T.log" 2>&1
  local x=$?
  "$JDK/bin/java" --class-path "$SER/classes" CompareTestReads --list "$SER/store" "$run/store.end.tsv"
  date +%s.%N > "$run/wall-end"; cat /sys/fs/cgroup/cpu.stat > "$run/cpu-end"; cut -d' ' -f1-3 /proc/loadavg > "$run/load-end"
  echo "$x" > "$run/exit"
  local raw; raw=$(sed -n 's/^T scratch: //p' "$run/T.log")
  [ -n "$raw" ] && cp "$raw/result.tsv" "$run/result.tsv"
  mkdir "$run/xml-test" "$run/xml-gateTest"
  cp "$CO"/frontend/cli/build/test-results/test/TEST-*.xml "$run/xml-test/" 2>/dev/null
  cp "$CO"/frontend/cli/build/test-results/gateTest/TEST-*.xml "$run/xml-gateTest/" 2>/dev/null
  awk '!/^T-unknown [0-9]+$/' "$run/result.tsv" > "$run/comparison.result.tsv" 2>/dev/null
  local cmd; cmd=$(sed -n 's/^T command exit: \([0-9]*\); T exit: .*/\1/p' "$run/T.log")
  local wall; wall=$(awk '{ printf "%.1f", $1 - s } BEGIN { getline s < "'"$run/wall-start"'" }' "$run/wall-end")
  printf '%s: Gradle exit %s, T exit %s (wanted %s), wall %s s, load %s, %s\n' "$name" "$cmd" "$x" "$want" "$wall" "$(cat "$run/load-start")" "$(grep '^T: ' "$run/T.log" | tail -n 1)"
  [ "$x" = "$want" ] && [ "$cmd" = 0 ] || { echo "   BAD  $name: T or Gradle exit"; bad=$((bad + 1)); }
}
[ "$APPEND" = 1 ] || one base 0
for plant in "$@"; do
  src=$here/plants/PlantRv2${plant}Test.java
  [ -f "$src" ] || { echo "no plant $plant"; bad=$((bad + 1)); plant=; continue; }
  sed "s#@STORE@#$SER/store#g" "$src" > "$TESTS/PlantRv2${plant}Test.java"
  [ "$plant" != T4 ] || printf 'rv2 T4 declared bytes\n' > "$CO/mutation/plant-rv2-T4.txt"
  if [ "$plant" = W1 ]; then
    work=$CO/frontend/cli/build/tmp/test/achates/work
    [ -d "$work" ] || { echo "W1: the tests' working directory is not there: $work"; bad=$((bad + 1)); }
    printf 'rv2 W1 earlier work bytes\n' > "$work/plant-rv2-W1"; sha256sum "$work/plant-rv2-W1" > "$SER/W1-before.sha256"
  fi
  want=0; case "$RED" in *" $plant "*) want=1 ;; esac; case " ${STOP_PLANTS:-} " in *" $plant "*) want=2 ;; esac
  one "$plant" "$want"
  run=$SER/$plant
  xml=$run/xml-test/TEST-achates.cli.PlantRv2${plant}Test.xml
  [ -f "$xml" ] || xml=$run/xml-gateTest/TEST-achates.cli.PlantRv2${plant}Test.xml
  if [ -f "$xml" ]; then sed -n 's/.*EXPECTED	//p' "$xml" | sed 's/]]>.*//' > "$run/expected.tsv"; else : > "$run/expected.tsv"; echo "   BAD  $plant: no test report"; bad=$((bad + 1)); fi
  "$JDK/bin/java" --class-path "$SER/classes" CompareTestReads \
    "$SER/base/comparison.result.tsv" "$SER/base/store.start.tsv" "$SER/base/store.end.tsv" \
    "$run/comparison.result.tsv" "$run/store.start.tsv" "$run/store.end.tsv" "$run/expected.tsv" > "$run/Z4.log" 2>&1; z=$?
  printf '   %s Z4 (exit %s): %s\n' "$plant" "$z" "$(tr '\n' ' ' < "$run/Z4.log" | cut -c1-600)"
  [ "$z" = 0 ] || bad=$((bad + 1))
  for k in N2-handle N2-unlisted-directory; do
    b=$(awk -F'\t' -v k="$k" '$1 == "T-count" && $2 == k { print $3 }' "$SER/base/result.tsv"); p=$(awk -F'\t' -v k="$k" '$1 == "T-count" && $2 == k { print $3 }' "$run/result.tsv")
    printf '   %s %s: base %s plant %s\n' "$plant" "$k" "${b:-0}" "${p:-0}"
  done
  restore; plant=
  status > "$run/status.restored"
  [ ! -s "$run/status.restored" ] || { echo "   BAD  $plant: not restored"; cat "$run/status.restored"; bad=$((bad + 1)); }
done
printf 'T series of the reviewer on %s: %s BAD\n' "$(cat "$SER/head")" "$bad"
exit $((bad > 0))
