#!/usr/bin/env bash
# Reviewer fixtures for M6-flake5, round 1 (every structural check JVM of the mutation self-test starts with -XX:-UsePerfData). Usage:
#   tests/fixtures/review/M6-flake5/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac and python3; not the CLI's install.
#
# The property (plan/M5-tasks.md C8, and the eighteenth note's Ξ1; docs/decisions.md S5; docs/reviews/M6-flake5.md): RunCatalog's one
# starter launches each check JVM as a row of table C with -XX:-UsePerfData, so a traced check JVM opens no file of
# /tmp/hsperfdata_<user> (not its own, not another JVM's: the startup cleanup whose open can meet a file that loses its name before the
# tracer's naming read). The ordinary row's match requires the flag; the native rows keep their words. No rule of the tracer or judge moves.
#   tools/Perf5.java, compiled with the thirteen units the self-test compiles (RunCatalog the branch's or a plant):
#     W1-W3: each check's exact words, its row of table C (both References modes), and no check row for the form without the flag or with
#            the flag after the class;
#     T1-T3: each of the eleven checks run by RunCatalog.structuralCommand with E1's missing input (the real tracer and judge): its own
#            STOP, no record row under /tmp/hsperfdata_, the JVM's rows present. T2 holds at every order (Ξ1): with the flag the JVM
#            makes no perf file and runs no cleanup; without it, it always makes and opens its own.
#   Plants (tools/plant5.py): no-flag red at T2 (perf rows); main-matcher red at W2 and W3; optional-flag red at W3 alone.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -XDsuppressNotes)
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
fail() { echo "FAIL $*"; rc=1; }
units=(RunCatalog ClassFiles References ControlCheck KeyCode ChangedPaths ShapeCode KeepCode StoreWalk NativeDomain NativeTrace TraceRecord TraceKinds)

mkdir -p "$tmp/units" "$tmp/empty"
srcs=(); for u in "${units[@]}"; do srcs+=("$root/mutation/$u.java"); done
if ! javac "${jc[@]}" --enable-preview --release 21 --class-path "$tmp/empty" --source-path "$tmp/empty" -d "$tmp/units" "${srcs[@]}" > "$tmp/javac.txt" 2>&1; then
  head -10 "$tmp/javac.txt"; fail "the check units do not build"
fi
# variant <name> [<plant>]: a copy of the units' classes with RunCatalog compiled again (the branch's when no plant is named; ControlCheck
# calls it, so the units build with the branch's) and Perf5
variant() {
  local name="$1"; shift
  mkdir -p "$tmp/v-$name/cp" "$tmp/v-$name/src"
  cp -r "$tmp/units/." "$tmp/v-$name/cp/"
  if [ $# = 0 ]; then cp "$root/mutation/RunCatalog.java" "$tmp/v-$name/src/"
  else python3 "$here/tools/plant5.py" "$root/mutation/RunCatalog.java" "$tmp/v-$name/src/RunCatalog.java" "$1" || return 1; fi
  javac "${jc[@]}" --enable-preview --release 21 --class-path "$tmp/v-$name/cp" --source-path "$tmp/empty" -d "$tmp/v-$name/cp" \
    "$tmp/v-$name/src/RunCatalog.java" "$here/tools/Perf5.java" > "$tmp/javac.txt" 2>&1 || { head -5 "$tmp/javac.txt"; return 1; }
}
# perf <variant> <mode> [<main>...]: Perf5's lines on stdout, its exit in $prc; the starter's own lines (stderr) in $tmp/v-<variant>/err.txt
perf() {
  local v="$1"; shift
  out="$(java "${jvm[@]}" --enable-preview --enable-native-access=ALL-UNNAMED -cp "$tmp/v-$v/cp" Perf5 "$tmp/v-$v/run" "$@" 2> "$tmp/v-$v/err.txt")"; prc=$?
}
# red <variant> <ERE that some FAIL line must match>...: the plant fails Perf5, at each named line
red() {
  local v="$1"; shift
  if [ "$prc" = 0 ]; then echo "$out" | grep -v '^ok ' | sed 's/^/   /'; fail "plant $v passes every check"; return; fi
  local want; for want in "$@"; do
    if grep -qE "^FAIL $want" <<<"$out"; then echo "ok   $v is red: $(grep -E "^FAIL $want" <<<"$out" | head -1 | cut -c1-170)"
    else echo "$out" | grep '^FAIL' | head -5 | sed 's/^/   /'; fail "$v lacks FAIL $want"; fi
  done
}

echo "== the branch (W1-W3, T1-T3 over the eleven checks)"
if variant fix; then
  perf fix all
  if [ "$prc" = 0 ]; then
    for k in W1 W2 W3 T1 T2 T3; do echo "ok   $k: $(grep -c "^ok   $k " <<<"$out") check(s)"; done
    grep -E '^ok   T2 ' <<<"$out" | sed -E 's/^ok   T2 ([A-Za-z]+) opened no perf file: (.*)$/   \1: \2/' | paste -sd' ' | cut -c1-400
  else
    echo "$out" | grep -v '^ok ' | sed 's/^/   /'; tail -20 "$tmp/v-fix/err.txt" | sed 's/^/   /'; fail "Perf5 on the branch"
  fi
else fail "the branch's RunCatalog and Perf5 do not build"; fi

echo "== plants (tools/plant5.py)"
if variant no-flag no-flag; then
  perf no-flag all ClassFiles StoreWalk
  red no-flag 'T2 ClassFiles opened no perf file: [1-9][0-9]* row' 'T2 StoreWalk opened no perf file: [1-9][0-9]* row' 'W1 ClassFiles words'
else fail "plant no-flag does not build"; fi
if variant main-matcher main-matcher; then
  perf main-matcher words
  red main-matcher 'W2 ClassFiles row SELF_TEST$' 'W2 References reflective row SELF_TEST$' 'W3 StoreWalk without the flag is no check row: CHECK_STORE_WALK$'
else fail "plant main-matcher does not build"; fi
if variant optional-flag optional-flag; then
  perf optional-flag words
  red optional-flag 'W3 ClassFiles without the flag is no check row: CHECK_READER$' 'W3 References reflective without the flag is no check row: CHECK_REFLECTIVE$'
  if grep -qE '^FAIL W[12] ' <<<"$out"; then grep -E '^FAIL W[12] ' <<<"$out" | head -3 | sed 's/^/   /'; fail "optional-flag is red outside W3"; fi
else fail "plant optional-flag does not build"; fi

if [ "$rc" = 0 ]; then echo "M6-flake5 review fixtures: all ok"; else echo "M6-flake5 review fixtures: FAIL"; fi
exit "$rc"
