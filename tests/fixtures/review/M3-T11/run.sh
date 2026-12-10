#!/usr/bin/env bash
# Reviewer fixtures for M3-T11 (the emitter's random tests in D2's form: frontend/emit/src/test/java/achates/emit/RandomFlowRunTest.java
# and ScaleFlowTest.java; decision "D2 sealed", plan/M3-tasks.md M3-T11). Usage, from anywhere:
#   tests/fixtures/review/M3-T11/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet (M3-T6); the gate runs this script (scripts/gate.sh, review_fixtures;
# it runs in the checkout: its Lean builds need lean/'s Lake outputs, M5-T10b R8). Needs javac, java, python3, lake, the CLI's install
# (its emit, ir, value and own jars) and junit's jars in a Gradle cache. Since M5-T10b the test classes are compiled here from
# frontend/emit's test sources against the install's jars (the same sources Gradle compiles; no Gradle output of a module is read).
#
# The property (plan/M3-tasks.md, M3-T11: "no assertion became weaker"): the gate's test of RandomFlowRunTest runs the same document
# (seed 0xF10, six documents of nine methods merged by id: 52 methods) and the same rows (Samples.rows at cap 150, seed ^ id.hashCode())
# as before, compared line by line with the interpreter, and only the form changed to partial_fixpoint; and every one of the 72 rows of
# ScaleFlowTest (36 documents, both forms) must build: no row is exempt, and a row that does not build fails the test and keeps its package.
#
# The driver, tools/Review.java, is compiled into the test package of frontend/emit against the compiled test classes, so it runs the
# real generator, sampler and test methods (never a copy of them):
#   1. The assertion skeleton of the two tests (tools/skeleton.py: the test declarations, every `run(...)` call, every assertion, every
#      mention of a recursion form, the sampler and the comparison, the builds, the generator calls, every if/for/continue/return/throw)
#      is the reviewed text, expected/skeleton.txt. A guard put back around `assertTrue(r.built())`, a seed, a count, a cap or a form
#      changed, a row dropped, a comparison removed: each changes the skeleton. Between main and this branch the skeleton differs only
#      in the form of the gate's test, the new deep fuel test, the measuring code, the kept package and the removed guard.
#   2. The documents and the rows, by content (Review pins; expected/documents.tsv): for the gate's test and the deep test the merged
#      document's method count and IR hash, the total of rows the test compares and their hash; for each of the 36 ScaleFlowTest documents
#      its method count and IR hash; for each, the `partial_fixpoint` count of the default form's Funs (with no fuel token) and that the
#      fuel form holds the fuel constant. A drift of RandomFlow, Samples or the merge changes a hash; the gate row must say 52 methods
#      and more than 200 rows (3500).
#   3. The failure path of ScaleFlowTest, which M3-T11 has not seen fail: the real test method in this process against a runtime
#      directory that builds nothing (lean-toolchain alone). It must fail with the row's assertion (not an error), name decision
#      "D2 sealed" item 5 and the package's path, write 72 rows all `built=false` to build/reports/scale-flow.tsv, and keep all 72 packages
#      (Funs.lean in each) under build/reports/scale-flow-failed/. About 7 s.
# With --deep (`make deep`, not under the gate's cap of 60 CPU s; about 9 minutes):
#   4. The gate's test method against lean/ in this process: it passes and reports `0xF10  FIXPOINT  52` to build/reports/random-flow-run.tsv.
#   5. The power of the gate's test: against a copy of lean/ with `sealed def` read as `def` (the runtime before M3-D2spike, derived
#      from the tree) the same test must fail in LeanScratch.build, with Lean's kernel message or Lean killed at the container's memory
#      limit (exit 137; LeanScratch.attempt reads both as the kernel's; the tests put no -M on lake, so the limit is the host's).
#   6. The power of the removed exemption: ScaleFlowTest's test method against the plain copy must fail on a `wide-<d>-fixpoint` row, the
#      rows M2 exempted; every small-constant row and every fuel row must build there, and the kept packages must be exactly the rows
#      not built (5 of 12 at the review: wide 1, 3, 6, 8, 9, the spike's five).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac python3 lake; do command -v "$t" > /dev/null || { echo "M3-T11 review: FAIL $t is not on PATH" >&2; exit 1; }; done
tests="$root/frontend/emit/src/test/java/achates/emit"
for f in RandomFlowRunTest.java ScaleFlowTest.java LeanScratch.java RandomFlow.java Samples.java Harness.java; do
  [ -f "$tests/$f" ] || { echo "M3-T11 review: FAIL no $tests/$f" >&2; exit 1; }
done
jvm=()
if [ "$deep" = 0 ]; then jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData); fi
jc=(); for o in "${jvm[@]}"; do jc+=("-J$o"); done

lib="$root/frontend/cli/build/install/achates/lib"
mods=""
for m in emit ir value own; do
  j="$(ls "$lib"/$m-*.jar 2> /dev/null | head -1)"; [ -n "$j" ] || { echo "M3-T11 review: FAIL no $m jar in the CLI's install ($lib)" >&2; exit 1; }
  mods="$mods:$j"
done
# The jars the tests need at run time, from a Gradle dependency cache (modules-2/files-2.1; the gate's private home reads GRADLE_RO_DEP_CACHE).
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
junit="$(version junit)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {   # jar <group> <artifact> <version or any>: the newest matching jar in the caches
  local c f v="$3"
  [ "$v" = any ] && v='*'
  for c in $caches; do
    f="$(find "$c/$1/$2" -name "$2-$v.jar" 2>/dev/null | sort -V | tail -1)"; [ -n "$f" ] && { echo "$f"; return; }
  done
}
# since M3-T4b the emitter runs the checker: frontend/own is on its class path (docs/naming.md, "Arrays, narrow types and the checker (M3)")
classes="$tmp/emit-test"
cp="$classes$mods"
for spec in "org.junit.jupiter junit-jupiter-api $junit" "org.junit.platform junit-platform-commons any" "org.opentest4j opentest4j any" \
            "org.apiguardian apiguardian-api any" "com.fasterxml.jackson.core jackson-core $jackson"; do
  # shellcheck disable=SC2086
  j="$(jar $spec)"; [ -n "$j" ] || { echo "M3-T11 review: FAIL no jar for $spec in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
echo "== compiling the test classes of frontend/emit (its test sources) against the install's jars"
javac "${jc[@]}" -nowarn -proc:none -implicit:class -sourcepath "$root/frontend/emit/src/test/java" -cp "$cp" -d "$classes" \
  "$tests"/{RandomFlowRunTest,ScaleFlowTest,LeanScratch,RandomFlow,Samples,Harness}.java > "$tmp/javac0.txt" 2>&1 \
  || { cat "$tmp/javac0.txt" >&2; echo "M3-T11 review: FAIL the test classes do not compile against the install" >&2; exit 1; }
javac "${jc[@]}" -cp "$cp" -d "$tmp/tools" "$here/tools/Review.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt" >&2; echo "M3-T11 review: FAIL tools/Review.java does not compile" >&2; exit 1; }
review() {   # review <work dir> <lean dir> <mode> [jvm flags]: the driver in <work dir>, where the tests write build/reports; prints its exit code
  local work="$1" lean="$2" mode="$3"; shift 3
  mkdir -p "$work"
  ( cd "$work" && java "$@" "-Dachates.lean.dir=$lean" -cp "$cp:$tmp/tools" achates.emit.Review "$mode" ) > "$work/out.txt" 2>&1
  echo $?
}

echo "== 1. the assertion skeleton of RandomFlowRunTest and ScaleFlowTest"
python3 "$here/tools/skeleton.py" "$tests/RandomFlowRunTest.java" "$tests/ScaleFlowTest.java" > "$tmp/skeleton.txt"
if diff "$here/expected/skeleton.txt" "$tmp/skeleton.txt" > "$tmp/skeleton.diff"; then
  ok "the skeleton is the reviewed text ($(wc -l < "$tmp/skeleton.txt") lines)"
else head -20 "$tmp/skeleton.diff"; fail "the assertion skeleton changed (a review of the change is due): $(grep -c '^[<>]' "$tmp/skeleton.diff") lines"; fi
grep -qF 'RandomFlowRunTest.java: run(0xF10, 6, 9, 150, LeanEmitter.Recursion.FIXPOINT);' "$tmp/skeleton.txt" \
  && ok "the gate's test calls run(0xF10, 6, 9, 150, FIXPOINT)" || fail "the gate's test does not call run(0xF10, 6, 9, 150, FIXPOINT)"
# the last loop over the rows is followed at once by the assertion on built: no guard between them
after="$(awk '/^ScaleFlowTest.java: for \(Row r : rows\) \{$/ { getline; last = $0 } END { print last }' "$tmp/skeleton.txt")"
case "$after" in 'ScaleFlowTest.java: assertTrue(r.built(),'*) ok "every ScaleFlowTest row is asserted built, with no guard" ;;
  *) fail "the line after the rows loop is not the assertion on built: [$after]" ;; esac
grep -qF 'ScaleFlowTest.java: assertEquals(24 * 2 + 12 * 2, rows.size());' "$tmp/skeleton.txt" && ok "the count of rows (72) is asserted" || fail "the count assertion is gone"

echo "== 2. the documents and the rows the tests run, by content"
rc="$(review "$tmp/pins" "$root/lean" pins "${jvm[@]}")"
if [ "$rc" = 0 ] && diff "$here/expected/documents.tsv" "$tmp/pins/out.txt" > "$tmp/documents.diff"; then
  ok "the documents and rows are the reviewed ones ($(($(wc -l < "$tmp/pins/out.txt") - 1)) rows of pins)"
else head -10 "$tmp/documents.diff" "$tmp/pins/out.txt" 2>/dev/null | head -20; fail "the documents or rows changed (exit $rc)"; fi
gate="$(awk -F'\t' '$1 == "RandomFlowRunTest" && $2 == "gate 0xF10"' "$tmp/pins/out.txt")"
methods="$(printf '%s' "$gate" | cut -f4)"; rows="$(printf '%s' "$gate" | cut -f6)"; fx="$(printf '%s' "$gate" | cut -f8)"; fuel="$(printf '%s' "$gate" | cut -f9)"
if [ "$methods" = 52 ] && [ "${rows:-0}" -gt 200 ]; then ok "the gate's document has 52 methods and the test compares $rows rows (more than 200)"
else fail "the gate's document: $methods methods, $rows rows (52 and more than 200 at the review)"; fi
case "$fx" in *fuel*) fail "the default form's Funs of the gate's document holds a fuel token ($fx)" ;; *) ok "the default form writes $fx partial_fixpoint functions for it and no fuel" ;; esac
[ "$fuel" = fuel ] && ok "the fuel form writes the fuel constant and no partial_fixpoint" || fail "the fuel form's Funs: $fuel"

echo "== 3. the failure path of ScaleFlowTest: the real test method against a runtime that builds nothing"
mkdir -p "$tmp/nolean" && cp "$root/lean/lean-toolchain" "$tmp/nolean/"
rc="$(review "$tmp/plant" "$tmp/nolean" scale-test "${jvm[@]}")"
msg="$(grep '^M3-T11 Review: ' "$tmp/plant/out.txt" | head -1)"
if [ "$rc" = 3 ] && [[ "$msg" == *"Lean did not build it"* ]] && [[ "$msg" == *'decision "D2 sealed", item 5'* ]]; then
  ok "the test fails with the row's assertion and names the decision: ${msg:0:120}..."
else echo "$msg" | cut -c1-400; fail "the test did not fail with the row's assertion (exit $rc)"; fi
tsv="$tmp/plant/build/reports/scale-flow.tsv"
if [ -f "$tsv" ] && [ "$(awk -F'\t' 'NR > 1' "$tsv" | wc -l)" = 72 ] && [ "$(awk -F'\t' 'NR > 1 && $5 == "false"' "$tsv" | wc -l)" = 72 ]; then
  ok "scale-flow.tsv has 72 rows, none built"
else fail "scale-flow.tsv: $(awk -F'\t' 'NR > 1' "$tsv" 2>/dev/null | wc -l) rows, $(awk -F'\t' 'NR > 1 && $5 == "false"' "$tsv" 2>/dev/null | wc -l) not built"; fi
kept="$(find "$tmp/plant/build/reports/scale-flow-failed" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)"
funs="$(find "$tmp/plant/build/reports/scale-flow-failed" -mindepth 2 -maxdepth 2 -name Funs.lean 2>/dev/null | wc -l)"
[ "$kept" = 72 ] && [ "$funs" = 72 ] && ok "all 72 packages are kept, each with its Funs.lean" || fail "kept packages: $kept directories, $funs Funs.lean (72 and 72)"
named="$(printf '%s' "$msg" | grep -oE 'build/reports/scale-flow-failed/[a-z]+-[0-9]+-[a-z]+' | head -1)"
[ -n "$named" ] && [ -f "$tmp/plant/$named/Funs.lean" ] && ok "the package the message names exists ($named)" || fail "the message names no kept package ([$named])"

if [ "$deep" = 1 ]; then
  echo "== deep 4. the gate's test method against lean/"
  rc="$(review "$tmp/gate" "$root/lean" gate-test)"
  line="$(grep -E '^0xF10'$'\t' "$tmp/gate/build/reports/random-flow-run.tsv" 2>/dev/null | head -1 | cut -f1-3 | tr '\t' ' ')"
  if [ "$rc" = 0 ] && [ "$line" = "0xF10 FIXPOINT 52" ]; then ok "deep: the gate's test passes and reports [$line]: $(grep '^random-flow-run:' "$tmp/gate/out.txt" | sed 's/.*: lake build //')"
  else grep '^M3-T11 Review' "$tmp/gate/out.txt" | cut -c1-300; fail "deep: the gate's test against lean/ (exit $rc, report [$line])"; fi

  echo "== deep 5. the plain runtime (sealed def read as def): the gate's test must fail to build"
  plain="$tmp/plain/lean"; mkdir -p "$plain"
  ( cd "$root/lean" && tar --exclude=.lake -cf - . ) | ( cd "$plain" && tar -xf - )
  # M12-S3a: LeanScratch.lake starts Lake through <the lean directory's parent>/scripts/lake.sh (M8-T5w) and refuses a root without it,
  # so the plain root gets the checkout's script beside its lean/ (the script checks that root's own three configuration files).
  mkdir -p "$tmp/plain/scripts" && cp "$root/scripts/lake.sh" "$tmp/plain/scripts/lake.sh"
  sed -i 's/^sealed def /def /' "$plain"/AchatesExec/Java/*.lean
  [ "$(grep -l '^sealed def ' "$plain"/AchatesExec/Java/*.lean 2>/dev/null | wc -l)" = 0 ] || fail "deep: a sealed def is left in the plain copy"
  if ( cd "$plain" && lake build AchatesExec ) > "$tmp/plain-build.txt" 2>&1; then
    rc="$(review "$tmp/plain-gate" "$plain" gate-test)"
    msg="$(grep '^M3-T11 Review: ' "$tmp/plain-gate/out.txt" | head -1)"
    how="$(grep -oE '\(kernel\) [a-z ]+|Lean exited with code 137' "$tmp/plain-gate/out.txt" | sort -u | tr '\n' ';')"
    if [ "$rc" = 3 ] && [[ "$msg" == *"lake build of the generated package"* ]] && [ -n "$how" ]; then
      ok "deep: the gate's test fails against the plain runtime in LeanScratch.build [$how]"
    else echo "$msg" | cut -c1-300; fail "deep: the gate's test against the plain runtime: exit $rc, [$how] (3 and a kernel failure wanted)"; fi

    echo "== deep 6. the plain runtime: ScaleFlowTest must fail on a full-range partial_fixpoint row, and every other row must build"
    kills0="$(sed -n 's/^oom_kill //p' /sys/fs/cgroup/memory.events 2> /dev/null)"
    rc="$(review "$tmp/plain-scale" "$plain" scale-test)"
    msg="$(grep '^M3-T11 Review: ' "$tmp/plain-scale/out.txt" | head -1)"
    # M12-S4 round 1: the memory limit of a runaway build is the driver's (tools/Review.java: a descendant over 6 GiB is ended with
    # the kernel's own signal), so no kill is the host's to choose; the driver's line says how many it ended and the largest it left
    limit="$(grep '^M3-T11 Review: memory limit ' "$tmp/plain-scale/out.txt" | head -1)"
    ended="$(echo "$limit" | sed -n 's/.*: ended \([0-9]*\) process(es) over it.*/\1/p')"
    if [ "$rc" = 3 ] && [[ "$msg" =~ Row\[group=wide,\ doc=[0-9]+,\ mode=FIXPOINT ]]; then ok "deep: the test fails on ${BASH_REMATCH[0]}"
    else echo "$msg" | cut -c1-300; fail "deep: ScaleFlowTest against the plain runtime: exit $rc, not a wide FIXPOINT row$([ "$rc" = 137 ] && echo ' (the driver itself was killed)')"; fi
    kills1="$(sed -n 's/^oom_kill //p' /sys/fs/cgroup/memory.events 2> /dev/null)"
    if [ -n "$limit" ] && [ "${ended:-0}" -ge 1 ]; then ok "deep: ${limit#M3-T11 Review: } (the container's oom_kill count ${kills0:-unread} before, ${kills1:-unread} after: printed, the rows below judge)"
    else fail "deep: no runaway build was ended by the driver's limit: [${limit:-no line}] (the container's oom_kill count ${kills0:-unread} before, ${kills1:-unread} after)"; fi
    tsv="$tmp/plain-scale/build/reports/scale-flow.tsv"
    if [ -f "$tsv" ]; then
      n="$(awk -F'\t' 'NR > 1' "$tsv" | wc -l)"
      smallbad="$(awk -F'\t' 'NR > 1 && $1 == "small" && $5 != "true"' "$tsv" | wc -l)"
      fuelbad="$(awk -F'\t' 'NR > 1 && $3 == "FUEL" && $5 != "true"' "$tsv" | wc -l)"
      widebad="$(awk -F'\t' 'NR > 1 && $1 == "wide" && $3 == "FIXPOINT" && $5 != "true"' "$tsv" | wc -l)"
      which="$(awk -F'\t' 'NR > 1 && $5 != "true" { printf "%s-%s-%s ", $1, $2, tolower($3) }' "$tsv")"
      if [ "$n" = 72 ] && [ "$smallbad" = 0 ] && [ "$fuelbad" = 0 ] && [ "$widebad" -ge 1 ]; then
        ok "deep: 72 rows; every small row and every fuel row builds with the plain runtime; $widebad of 12 full-range partial_fixpoint rows do not: [$which] (5 at the review)"
      else fail "deep: rows $n, small not built $smallbad, fuel not built $fuelbad, wide partial_fixpoint not built $widebad: [$which]"; fi
      keptset="$(find "$tmp/plain-scale/build/reports/scale-flow-failed" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null | sort | tr '\n' ' ')"
      wantset="$(printf '%s\n' $which | sort | tr '\n' ' ')"
      [ "$keptset" = "$wantset" ] && ok "deep: the kept packages are exactly the rows not built" || fail "deep: kept [$keptset], not built [$wantset]"
    else fail "deep: ScaleFlowTest wrote no scale-flow.tsv"; fi
  else tail -5 "$tmp/plain-build.txt"; fail "deep: the plain copy does not build AchatesExec"; fi
fi

echo "M3-T11 review: $fails failed$([ "$deep" = 1 ] && echo ' (--deep: the power checks ran)')"
[ "$fails" = 0 ]
