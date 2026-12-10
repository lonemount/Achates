#!/usr/bin/env bash
# Reviewer fixtures for M6-G7, round 1 (the free observer's one getdents64 read of /proc/self/fd per spin). Usage, from anywhere:
#   tests/fixtures/review/M6-G7/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac and python3; not the CLI's install.
# --deep (make deep, not under the cap) adds the module test's launch for the branch and two plants, prints the counts again, and prints the cost
# of one observer spin against one predicted readlinkat (tools/Spin7.java; a measurement, never a condition: records/power.txt).
#
# The property (plan/M6-tasks.md, the M6-G7 row; plan/C1-tasks.md, C1-S5-f1, item 11; plan/M5-tasks.md, the eighteenth note, Ξ1): the free
# observer finds the marker's descriptor by one getdents64 read per spin of the /proc/self/fd it opened before the window, and by the
# link of an entry that read returned; neither the table nor the opener's returned number names its target. Between its arming and its act
# it opens no descriptor and makes no call the tracer traces. Every check of Ξ1 and of the 200 rows stays; no check needs the race.
#   1. tools/Dents7.java (the probe's units, the branch's NativeTraceProbe): the i386 read against x86-64's getdents64 (the same entries;
#      /proc/self/fd byte for byte), the two low mappings (r-xp, rw-p, below 2 GiB), the stops by the probe's messages, one read only
#      (a table that needs a second read stops), the record decoder on constructed records. Plants: getdents-141, thunk-rwx, one-read: red.
#   2. tools/Observer7.java: the free form in three modes under the tracer (review/C1-S5-f1's launch), judged by MutationNativeTraceTest's
#      checks and by item 11: the observer thread (the one that loads NativeTraceProbe$RaceGetdents) has no row but that load. Plants
#      (tools/plant7.py): x86-all (F1's form) and x86-window red at the observer's getdents64 rows; open-window red at its /dev/null opens
#      (the module test passes it); table-first red at the iteration-100 taker (`race open got N, observer acted on M`).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
deep=0; if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none)
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
fail() { echo "FAIL $*"; rc=1; }
units=(NativeDomain NativeTrace TraceRecord TraceKinds TestReads CodeCacheReading GradleReading)

mkdir -p "$tmp/units"
srcs=(); for u in "${units[@]}"; do srcs+=("$root/mutation/$u.java"); done
if ! javac "${jc[@]}" --enable-preview --release 21 -d "$tmp/units" "${srcs[@]}" > "$tmp/javac.txt" 2>&1; then head -10 "$tmp/javac.txt"; fail "the probe's units do not build"; fi
# variant <name> [<plant>]: a class directory with one NativeTraceProbe (the branch's when no plant is named), Dents7 and Observer7
variant() {
  local name="$1"; shift
  mkdir -p "$tmp/v-$name/cp" "$tmp/v-$name/src"
  if [ $# = 0 ]; then cp "$root/mutation/NativeTraceProbe.java" "$tmp/v-$name/src/"; else python3 "$here/tools/plant7.py" "$root/mutation/NativeTraceProbe.java" "$tmp/v-$name/src/NativeTraceProbe.java" "$1" || return 1; fi
  javac "${jc[@]}" --enable-preview --release 21 -cp "$tmp/units" -d "$tmp/v-$name/cp" "$tmp/v-$name/src/NativeTraceProbe.java" "$here/tools/Dents7.java" "$here/tools/Observer7.java" "$here/tools/Spin7.java" > "$tmp/javac.txt" 2>&1 || { head -5 "$tmp/javac.txt"; return 1; }
}
run() { java "${jvm[@]}" --enable-preview --enable-native-access=ALL-UNNAMED -cp "$tmp/v-$1/cp:$tmp/units" "${@:2}"; }
# dents <variant> ok | dents <variant> red <grep of a FAIL line>
dents() {
  local v="$1" expect="$2" want="${3:-}" out; out="$(run "$v" Dents7 "$tmp/v-$v/d" 2>&1)"; local prc=$?
  if [ "$expect" = ok ]; then
    if [ "$prc" = 0 ]; then grep -c '^ok ' <<<"$out" | sed 's/^/ok   Dents7: /; s/$/ checks/'; else grep -v '^ok ' <<<"$out" | sed 's/^/   /'; fail "Dents7 on $v"; fi
  elif [ "$prc" != 0 ] && grep -qE "^FAIL $want" <<<"$out"; then echo "ok   $v is red at Dents7: $(grep -E "^FAIL $want" <<<"$out" | head -1 | cut -c1-140)"
  else grep -v '^ok ' <<<"$out" | sed 's/^/   /'; fail "$v: Dents7 lacks FAIL $want"; fi
}
# observe <variant> <mode> <ok|red> <set|module> [<grep of the red output>]
observe() {
  local v="$1" mode="$2" expect="$3" launch="$4" want="${5:-}" out
  out="$(run "$v" Observer7 "$tmp/v-$v/run" "$mode" "$expect" "$launch" 300 2>&1)"; local prc=$?
  if [ "$prc" != 0 ]; then echo "$out" | sed 's/^/   /'; fail "$v free $mode ($launch)"; return; fi
  if [ -n "$want" ] && ! grep -qE "$want" <<<"$out"; then echo "$out" | sed 's/^/   /'; fail "$v free $mode: the red output lacks $want"; return; fi
  if [ -n "$want" ]; then echo "$out" | grep -E "$want" | head -1 | cut -c1-200 | sed 's/^/   /'; fi
  echo "$out" | grep -v '^red: ' | sed 's/^changed/   changed/'
}

echo "== 1. the table read (tools/Dents7.java)"
if variant fix; then dents fix ok; else fail "the branch's probe does not build"; fi
for p in "getdents-141:D2 /proc/self/fd: the i386 read gives" "thunk-rwx:D1 the thunk's page is r-xp" "one-read:D4 3000 names"; do
  if variant "${p%%:*}" "${p%%:*}"; then dents "${p%%:*}" red "${p#*:}"; else fail "plant ${p%%:*} does not build"; fi
done

echo "== 2. the observer in the record (tools/Observer7.java, tools/plant7.py)"
for m in gone file pipe; do observe fix "$m" ok set; done
if variant x86-all x86-all; then observe x86-all gone red set 'the observer \(thread [0-9]+\) made [0-9]+ traced call\(s\) after its warm-up: \{getdents64 '; else fail "plant x86-all does not build"; fi
if variant x86-window x86-window; then observe x86-window file red set 'the observer \(thread [0-9]+\) made [0-9]+ traced call\(s\) after its warm-up: \{getdents64 '; else fail "plant x86-window does not build"; fi
if variant open-window open-window; then observe open-window gone red set 'the observer \(thread [0-9]+\) made 200 traced call\(s\) after its warm-up: \{open /dev/null=200\}'; else fail "plant open-window does not build"; fi
if variant table-first table-first; then
  observe table-first gone red set 'race open got [0-9]+, observer acted on [0-9]+$'
  observe table-first pipe red set 'race open got [0-9]+, observer acted on [0-9]+$'
else fail "plant table-first does not build"; fi

if [ "$deep" = 1 ]; then
  echo "== deep: the module test's launch"
  for m in gone file pipe; do observe fix "$m" ok module; done
  observe x86-window gone red module 'the observer \(thread [0-9]+\) made [0-9]+ traced call\(s\) after its warm-up: \{getdents64 '
  observe open-window file red module 'the observer \(thread [0-9]+\) made 200 traced call\(s\) after its warm-up: \{open /dev/null=200\}'
  for m in gone file pipe; do echo "the branch, set launch, $m, again:"; observe fix "$m" ok set; done
  echo "one spin of the branch's observer against one predicted readlinkat, the target's -Xint (tools/Spin7.java; printed, never judged):"
  java -Xint -XX:-UsePerfData --enable-preview --enable-native-access=ALL-UNNAMED -cp "$tmp/v-fix/cp:$tmp/units" Spin7 2000 | sed 's/^/   /'
fi

if [ "$rc" = 0 ]; then echo "M6-G7 review fixtures: all ok"; else echo "M6-G7 review fixtures: FAIL"; fi
exit "$rc"
