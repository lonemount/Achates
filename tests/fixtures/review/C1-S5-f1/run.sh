#!/usr/bin/env bash
# Reviewer fixtures for C1-S5-f1, step 2 (the before-any-run closing line by table S, the harness error's detail, the manifest as an
# oracle, K (b) at a base that already holds R2, the descriptor race). Usage, from anywhere:
#   tests/fixtures/review/C1-S5-f1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac, python3 and the CLI's install.
# --deep (make deep, not under the cap) runs the measurements and the slower plants as well: the race's hit rate on main's methods and
# on the fix, the observer that acts only after the open returned, the movers, the racer, the lower descriptor, main's held form with a taker.
#
# The property (plan/C1-tasks.md, C1-S5-f1 steps 1 and 2; decisions "C1-S5", "C1-S5, second pass", "C1-S5, step 0's round 1", "C1-S5-f1, K (b)
# at a base that already holds R2, and the descriptor race (C1-psirace)"; table S of decision "M5-mutdeep-f2, round 6's form", item 4):
# under --mutation-rows, diff and evidence close a run that stops before any run with one unit record per failed part, counted by the
# part's code and recorded type alone (a refusal code or a RuntimeException root with a trusted innermost frame is the code's, fail;
# everything else the harness's, error; a part with an IOException in its cause chain ends the command with no closing line); without
# the flag every byte is today's; the runner moves no status but a survived one (item 9, on parts whose two goldens are in the snapshot
# and equal the control's files, whole bytes), and a harness error's detail names only units the run recorded; K (b) keeps today's rule
# on an R0 base, accepts an R2 base only with B byte-equal, and stops on any other base; no probe of the four predicts a number, and every
# check of Ξ1 stays.
#   1. tools/Parts5.java (achates.cli, against the install's jars): the classifier on codes, types and frames (never words); MutationRows.parts;
#      real diff and evidence runs on a scratch root: not-built parts with and without the flag (today's bytes), a helper class file made
#      unreadable (an IOException in the cause chain: no closing line, no record, the same bytes without the flag), and, in a JVM started with
#      an argument the lifter's guard refuses (L38.4), a real refusal before any run closing fail with its part|0| record.
#   2. tools/Judge5.java (with mutation/RunCatalog.java): the runner's readings of those real runs and of constructed records (F1 and F2 caught
#      by error with the part's line; F3 and F4 harness errors; a mixed run naming exactly the recorded error units; no unit invented; changed 0;
#      a rewrite's refusal a FAILED planting check; a closing whose counts do not add up no judgement) and item 9 on planted trees (B0 to B32).
#   3. tools/Paths5.java (mutation/ChangedPaths.java beside tools/base/ChangedPaths.java, main's bytes of 2026-10-18; tools/base/build.gradle.kts,
#      the merge base defaa593's): 360 outcomes on R0-once bases equal main's; the R2 base; every byte of difference in B; the stops.
#   4. tools/Psi5.java with tools/plant5.py (the probe's units from mutation/, one class directory per variant): the fix's free form in three
#      modes and held form in four, judged as MutationNativeTraceTest judges them (row i against open i, the taker's number moved, one held row);
#      main's methods (tools/old/, pinned) with a forced taker: exactly `race open got N+1, expected N`; the fix's observer acting on the located
#      number plus one: red; a changed count (199 opens): red.
#      Since M6-G7 the number above the marker is the observer's own table (/proc/self/fd, opened right after the warmed /dev/null and kept to
#      the end), so the plus plant's act hits it and the next spin's table read stops: in gone mode its close leaves the rewind EBADF (or, if
#      the next open took that number first, getdents64 on the marker ENOTDIR); in the dup2 modes the table becomes the file (getdents64
#      ENOTDIR) or the pipe (the rewind ESPIPE). Before M6-G7 that number was free: the close was EBADF itself and dup2 passed unseen.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
deep=0; if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)     # arguments the lifter's guard allows (L38.4), so check 1's plain run extracts
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
fail() { echo "FAIL $*"; rc=1; }
# drive <name> <command...>: a driver of checks 1 to 3, its `ok ` lines left out. The driver's own exit is the check's result (each ends
# `System.exit(failed==0 ? 0 : 1)`, and an exception it does not catch exits 1), so it is read from the pipe's first place. Until C2-T1t the
# line was `java ... | grep -v '^ok ' || rc=1`: with no pipefail that is grep's status, 0 whenever a line that is not `ok ` was printed, and
# every driver prints its closing line, so a driver's exit 1 never reached the set's exit (Parts5's six FAIL lines on main from e96c7de39,
# the row `ok`). grep's status stays a failure too, as it was: a driver that prints nothing but `ok ` lines printed no closing line.
drive() {
  local name="$1" st; shift
  "$@" | grep -v '^ok '; st=("${PIPESTATUS[@]}")
  [ "${st[0]}" = 0 ] || fail "$name: the driver exits ${st[0]}"
  [ "${st[1]}" = 0 ] || fail "$name: the driver prints no closing line (grep exits ${st[1]})"
}
units=(NativeDomain NativeTrace TraceRecord TraceKinds TestReads CodeCacheReading GradleReading)
limit=300

echo "== 1. the CLI: the classifier, the records, real runs before any run (tools/Parts5.java)"
mkdir -p "$tmp/drv" "$tmp/cases"
if javac "${jc[@]}" --release 21 -cp "$lib/*" -d "$tmp/drv" "$here/tools/Parts5.java" > "$tmp/javac.txt" 2>&1; then
  drive "Parts5 plain" java "${jvm[@]}" -cp "$tmp/drv:$lib/*" achates.cli.Parts5 "$tmp/p1" "$tmp/cases" plain
  drive "Parts5 guard" java "${jvm[@]}" -Duser.home="$tmp/home" -cp "$tmp/drv:$lib/*" achates.cli.Parts5 "$tmp/p2" "$tmp/cases" guard
else
  head -10 "$tmp/javac.txt"; fail "tools/Parts5.java does not build"
fi

echo "== 2. the runner: its readings of those runs, and item 9 on planted trees (tools/Judge5.java with mutation/RunCatalog.java)"
mkdir -p "$tmp/rc"
if javac "${jc[@]}" --release 21 -d "$tmp/rc" "$root/mutation/RunCatalog.java" "$here/tools/Judge5.java" > "$tmp/javac.txt" 2>&1; then
  drive Judge5 java "${jvm[@]}" -cp "$tmp/rc" Judge5 "$root" "$tmp/judge" "$tmp/cases"
else
  head -10 "$tmp/javac.txt"; fail "mutation/RunCatalog.java or tools/Judge5.java does not build"
fi

echo "== 3. item 10: K (b) at a base that already holds R2 (tools/Paths5.java, tools/base/)"
mkdir -p "$tmp/cp-branch" "$tmp/cp-main" "$tmp/cp-paths"
if javac "${jc[@]}" --release 21 -d "$tmp/cp-branch" "$root/mutation/ChangedPaths.java" > "$tmp/javac.txt" 2>&1 \
   && javac "${jc[@]}" --release 21 -d "$tmp/cp-main" "$here/tools/base/ChangedPaths.java" >> "$tmp/javac.txt" 2>&1 \
   && javac "${jc[@]}" --release 21 -d "$tmp/cp-paths" "$here/tools/Paths5.java" >> "$tmp/javac.txt" 2>&1; then
  drive Paths5 java "${jvm[@]}" -cp "$tmp/cp-paths" Paths5 "$tmp/cp-branch" "$tmp/cp-main" "$here/tools/base/build.gradle.kts" "$tmp/paths"
  if grep -q 'getenv\|getProperty' "$root/mutation/ChangedPaths.java"; then fail "ChangedPaths reads a property or a variable"; else echo "ok   ChangedPaths reads no property and no variable"; fi
  if grep -q 'tasks\.named<Test>\|tasks\.withType<Test>' "$root/docs/notes/c1-s5-f1-data/KChecks.java" "$root/docs/notes/c1-s5-f1-data/run-k.sh" 2>/dev/null; then fail "a helper restates an anchor"; else echo "ok   no helper restates R0, R2 or the rule"; fi
else
  head -10 "$tmp/javac.txt"; fail "ChangedPaths or tools/Paths5.java does not build"
fi

echo "== 4. item 11: the descriptor race (tools/Psi5.java, tools/plant5.py, tools/old/)"
mkdir -p "$tmp/units"
srcs=(); for u in "${units[@]}"; do srcs+=("$root/mutation/$u.java"); done
if ! javac "${jc[@]}" --enable-preview --release 21 -d "$tmp/units" "${srcs[@]}" > "$tmp/javac.txt" 2>&1; then head -10 "$tmp/javac.txt"; fail "the probe's units do not build"; fi
# variant <name> <plants...>: a class directory with one NativeTraceProbe (the branch's when no plant is named) and Psi5
variant() {
  local name="$1"; shift
  mkdir -p "$tmp/v-$name/cp" "$tmp/v-$name/src"
  if [ $# = 0 ]; then cp "$root/mutation/NativeTraceProbe.java" "$tmp/v-$name/src/"; else python3 "$here/tools/plant5.py" "$root/mutation/NativeTraceProbe.java" "$tmp/v-$name/src/NativeTraceProbe.java" "$@" || return 1; fi
  javac "${jc[@]}" --enable-preview --release 21 -cp "$tmp/units" -d "$tmp/v-$name/cp" "$tmp/v-$name/src/NativeTraceProbe.java" "$here/tools/Psi5.java" > "$tmp/javac.txt" 2>&1 || { head -5 "$tmp/javac.txt"; return 1; }
}
# psi <variant> <free|free-old|held> <mode> <ok|red> [<grep of the red output>]
psi() {
  local v="$1" form="$2" mode="$3" expect="$4" want="${5:-}" out seconds="$limit"
  [ "$expect" = ok ] || seconds=60     # a red plant ends by its own stop; a hang is red too, but not for long
  out="$(java "${jvm[@]}" --enable-preview -cp "$tmp/v-$v/cp:$tmp/units" Psi5 "$tmp/v-$v/run" "$form" "$mode" "$expect" "$seconds" 2>&1)"; local prc=$?
  if [ "$prc" != 0 ]; then echo "$out" | sed 's/^/   /'; fail "$v $form $mode"; return; fi
  if [ -n "$want" ] && ! grep -qE "$want" <<<"$out"; then echo "$out" | sed 's/^/   /'; fail "$v $form $mode: the red output lacks $want"; return; fi
  echo "$out" | grep -v '^red: ' | sed 's/^changed/   changed/; s/^held/   held/'
}
if variant fix; then
  for m in gone file pipe; do psi fix free "$m" ok; done
  for f in gone gone-nested file pipe; do psi fix held "$f" ok; done
else fail "the branch's probe does not build"; fi
if variant oldtaker old-free old-held taker-free taker-held; then
  out="$(java "${jvm[@]}" --enable-preview -cp "$tmp/v-oldtaker/cp:$tmp/units" Psi5 "$tmp/v-oldtaker/run" free-old gone red "$limit" 2>&1)"
  got="$(grep -oE 'race open got [0-9]+, expected [0-9]+' <<<"$out" | head -1)"
  if [ -n "$got" ] && [ "$(awk '{print $4+0}' <<<"$got")" = "$(( $(awk '{print $6+0}' <<<"$got") + 1 ))" ]; then echo "ok   main's methods with a forced taker: exactly \`${got}\` (the flake's form)"
  else echo "$out" | sed 's/^/   /'; fail "main's methods with a forced taker"; fi
else fail "the old-taker plant does not build"; fi
if variant plus plus-free; then psi plus free gone red 'race table rewind: errno 9$|race getdents64: errno 20$'; else fail "the plus plant does not build"; fi
if variant count count-free; then psi count free gone red 'check failed: 200 open lines, saw 199'; else fail "the count plant does not build"; fi

if [ "$deep" = 1 ]; then
  echo "== deep: measurements and the slower plants"
  if variant old old-free old-held; then
    for m in gone file pipe; do echo "main's methods, free $m:"; psi old free-old "$m" ok; done
    echo "main's held form with a taker (20 s):"
    out="$(java "${jvm[@]}" --enable-preview -cp "$tmp/v-oldtaker/cp:$tmp/units" Psi5 "$tmp/v-oldtaker/run2" held gone red 20 2>&1)"; prc=$?
    if [ "$prc" = 0 ]; then echo "ok   main's held form with a taker is red: $(grep -oE 'held open got [0-9]+, expected [0-9]+|no completion within [0-9]+ s' <<<"$out" | head -1)"; else echo "$out" | sed 's/^/   /'; fail "main's held form with a taker"; fi
  else fail "the old plant does not build"; fi     # C2-T1t: this and the five below were `if variant ...; then ...; fi`, a plant that does not build skipped without a word
  for m in gone file pipe; do echo "the fix, free $m, again:"; psi fix free "$m" ok; done
  if variant after after-free; then for m in gone file pipe; do echo "the fix's observer acting only after the open returned, $m (the count is the witness):"; psi after free "$m" ok; done; else fail "the after plant does not build"; fi
  if variant movers movers-free; then for m in gone file; do psi movers free "$m" ok; done; else fail "the movers plant does not build"; fi
  if variant racer racer-free; then for m in gone pipe; do psi racer free "$m" ok; done; else fail "the racer plant does not build"; fi
  if variant lower lower-free; then psi lower free gone ok; else fail "the lower plant does not build"; fi
  if variant takerfix taker-free taker-held; then psi takerfix free gone ok; psi takerfix held gone ok; else fail "the takerfix plant does not build"; fi
  echo "the plus plant in the dup2 modes (dup2 onto the number above, the observer's table since M6-G7: its next read stops):"
  psi plus free file red 'race getdents64: errno 20$'; psi plus free pipe red 'race table rewind: errno 29$'
fi

if [ "$rc" = 0 ]; then echo "C1-S5-f1 review fixtures: all ok"; else echo "C1-S5-f1 review fixtures: FAIL"; fi
exit "$rc"
