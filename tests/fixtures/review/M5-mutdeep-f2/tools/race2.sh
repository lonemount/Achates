#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2): K0's gate-listing rule (mutation/gate-listing.sh, the two `declare -f` checks before any route
# runs) under K0's own form, many times: the built tracer above the built domain above bash, in a git archive copy of HEAD, with K0's
# variables. The rule pipes each function's body into `grep -q` while the sourced gate has `set -o pipefail`; self_test's body is larger
# than a pipe's buffer, so grep can exit before printf has written it all, and printf's SIGPIPE then fails the test. The copy is
# mutation/gate-listing.sh's own first 31 lines (through the store-function check) and one line that prints `rule ok`.
#   bash tests/fixtures/review/M5-mutdeep-f2/tools/race2.sh RUNS [HOGS] [traced|plain]      (from the worktree's root)
# HOGS busy loops (at the runs' own priority) stand for a busy host. Prints one line per outcome and `stops K of N`.
set -u
CO=$(pwd); RUNS=${1:-20}; HOGS=${2:-0}; MODE=${3:-traced}
[ -f "$CO/mutation/gate-listing.sh" ] || { echo "run from the worktree's root"; exit 2; }
JDK=/opt/java/openjdk
S=$(mktemp -d /var/tmp/rv2-race.XXXXXXXX); mkdir -p "$S/cls" "$S/empty" "$S/own" "$S/copy"
hogs=()
cleanup() { for p in "${hogs[@]}"; do kill "$p" 2>/dev/null; done; wait 2>/dev/null; chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"; }
trap cleanup EXIT
"$JDK/bin/javac" --release 21 --enable-preview --class-path "$S/empty" --source-path "$S/empty" -d "$S/cls" \
  "$CO"/mutation/{NativeDomain,NativeTrace,TraceRecord}.java 2> "$S/javac.err" || { cat "$S/javac.err"; exit 2; }
git -C "$CO" -c gc.auto=0 archive HEAD scripts | tar -xf - -C "$S/copy"
n=$(grep -n "^printf 'runners" "$CO/mutation/gate-listing.sh" | cut -d: -f1)
{ head -n $((n - 1)) "$CO/mutation/gate-listing.sh"; printf "printf 'rule ok\\\\n'\nexit 0\n"; } > "$S/own/rule.sh"
grep -q 'store functions differ' "$S/own/rule.sh" || { echo "the rule's copy lacks the store-function check"; exit 2; }
for ((h = 0; h < HOGS; h++)); do ( while :; do :; done ) & hogs+=($!); done
stops=0
for ((i = 0; i < RUNS; i++)); do
  o=$S/run$i; mkdir -p "$o/home" "$o/tmp" "$o/store"
  envs=(env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$o/home" TMPDIR="$o/tmp" ACHATES_CACHE="$o/store" ACHATES_NO_REBUILD=1 K0LOG="$o/log" K0REFUSED="$o/refused" K0CONTROL="$o/control" K0_AFFECTED=none)
  if [ "$MODE" = traced ]; then
    ( cd "$S/copy" && "${envs[@]}" "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$S/cls" NativeTrace --record "$o/trace.tsv" -- \
      "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$S/cls" NativeDomain --scratch "$o" --store /cache/achates --deny-read /cache/achates -- \
      /usr/bin/bash "$S/own/rule.sh" gate 1700000000 ) > "$o/out" 2> "$o/err"
  else
    ( cd "$S/copy" && "${envs[@]}" /usr/bin/bash "$S/own/rule.sh" gate 1700000000 ) > "$o/out" 2> "$o/err"
  fi
  x=$?
  if [ "$x" != 0 ]; then stops=$((stops + 1)); echo "run $i: exit $x: $(grep -m1 STOP "$o/err" | tr '\n' ' ') $(grep -A12 STOP "$o/err" | tail -n +2 | tr '\n' ' ')"; else echo "run $i: exit 0: $(cat "$o/out")"; fi
done
echo "stops $stops of $RUNS ($MODE, $HOGS hogs)"
