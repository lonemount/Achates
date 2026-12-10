#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 11 (decision "M5-mutdeep-f2, round 11's form"). Not a fixture and not a gate check.
#   p27       the architect's P27 again (p27.sh), against docs/notes/m5-mutdeep-f2-r11/p27.out, TMPDIR in the scratch
#   p28       the architect's P28 again (Kinds11.java compiled against this branch's RunCatalog.java), against p28.out
#   p29       the architect's P29 again (the listing into a private store; select11.py, --self-test, --check of round 10's F), against
#             p29.out (the record leaves out the 47 per-kind lines that --check prints before its count line; they are counted here)
#   p30       the architect's P30 again (p30.sh), against p30.out
#   hidden    F22: lines that the tier runs and that keep results, which P27's rule replaces by constants. (a) p27.sh's stand-ins for
#             review_begin, review_end, review_deep, review_runs and deep_generated_affected return constants; the real functions (gate.sh,
#             sourced as P27 sources it) queue or run the review sets' run.sh and call `bin/achates affected ... --list units`. (b) the review
#             sets whose run.sh runs a command that keeps results (fixtures build|golden|dump, evidence, diff, conformance, near-miss) with no
#             --cache or --no-cache and no ACHATES_CACHE of its own, and the options of those lines that no line of the listings has; the
#             gate's review runner and the loaded-world runner set no ACHATES_CACHE (the gate's, S2, is inherited). (c) `affected --since main
#             --list units` keeps extraction entries (a private store, one fixture, no generated programs: about 1 s)
#   evidence  F23: the acceptance's "every evidence witness read, none computed" has no reading. A REJECT-only fixture with witnesses
#             (ownership/OwnMoveTwice.java, no Lean): `evidence --verbose --mutation-rows` twice on one new private store; the first computes
#             and keeps 6 witness runs, the second reads them, and stdout and stderr are byte for byte the same. An ACCEPT fixture
#             (spec/Arith.java, one Lean package): evidence twice; its line "8 differential result(s) read" is the same when the 8 were
#             computed. RunCatalog's control text for evidence ("pass, " and the last line)
#   k5        N53: K5's P3 (a fixture with a witness whose driver throws and one whose driver sleeps past 20 s) against the tier's own
#             `fixtures build`, which runs every witness (FixtureBuild.runWitnesses, WitnessRunner: "threw ...", "did not finish in 20 s") and
#             refuses the fixture. A scratch root (the checkout's entries linked, tests/ its own) with a javac-only copy of
#             ownership/OwnMoveTwice.java whose driver always throws: the tier's `fixtures build` (exit 1, witness-run), then the tier's
#             `evidence` on what it left (no Lean: REJECT only)
#   keepcode  N51: KeepCode11's closure follows calls (MethodInsnNode) within one class, not invokedynamic: EvidenceJudge's lambda$run$N (the
#             key's targets field) is not in M; P30's M lists run, read, write only
#   notes     N52: main's EvidenceCommand has no --mutation-rows and no command of main has --cache-below (git show of the merge base)
#   bash tests/fixtures/review/M5-mutdeep-f2/probes11r.sh <scratch: absent or empty> [p27 p28 p29 p30 hidden evidence k5 keepcode notes]
# Every JVM runs in the foreground, one at a time. No Gradle; one Lean package build (evidence, Arith: about 10 s). Every store is a new
# private directory under the scratch; nothing is written to ACHATES_CACHE or the checkout.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S/tmp" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(p27 p28 p29 p30 hidden evidence k5 keepcode notes)
INST=$CO/frontend/cli/build/install/achates; L=$INST/lib
N=$CO/docs/notes/m5-mutdeep-f2-r11
CLEAN=(env -u ACHATES_CACHE_BELOW -u JAVA_OPTS -u ACHATES_OPTS -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS ACHATES_NO_REBUILD=1 JAVA_OPTS=-XX:ActiveProcessorCount=1)
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
count() { find "$1" -type f 2>/dev/null | wc -l | tr -d ' '; }
# root <dir> [skip...]: a scratch root, every top-level entry of the checkout linked but build, .git, the stores and the skipped ones (probes10r.sh's)
root() {
  local r=$1; shift; mkdir -p "$r/build"
  for p in "$CO"/* "$CO"/.[!.]*; do
    local n; n=$(basename "$p")
    case " build .git .achates-cache .gradle .gradle-user $* " in *" $n "*) continue ;; esac
    ln -s "$p" "$r/$n"
  done
}
cd "$CO" || exit 2

for sec in "${secs[@]}"; do case $sec in
p27)
  echo "== p27: the gate's own lines, by P27's rule"
  TMPDIR=$S/tmp bash "$N/p27.sh" . > "$S/p27.out" 2>&1; x=$?
  expect "p27.sh exit" 0 "$x"
  cmp -s "$N/p27.out" "$S/p27.out"; expect "p27.out line for line" same "$([ $? = 0 ] && echo same || echo differs)" ;;
p28)
  echo "== p28: Kinds11 against this branch's RunCatalog.java"
  mkdir -p "$S/p28"; javac -nowarn -d "$S/p28" mutation/RunCatalog.java 2>&1 | grep -v '^Note:'
  javac -cp "$S/p28" -d "$S/p28" "$N/Kinds11.java" && java -XX:ActiveProcessorCount=1 -cp "$S/p28" Kinds11 . > "$S/p28.out" 2>&1; x=$?
  expect "Kinds11 exit" 0 "$x"
  cmp -s "$N/p28.out" "$S/p28.out"; expect "p28.out line for line" same "$([ $? = 0 ] && echo same || echo differs)" ;;
p29)
  echo "== p29: select11.py over the listing (into a private store)"
  mkdir -p "$S/p29store"
  "${CLEAN[@]}" ACHATES_CACHE="$S/p29store" bin/achates fixtures list --json > "$S/listing.json"; expect "fixtures list exit" 0 "$?"
  { python3 "$N/select11.py" "$S/listing.json"; echo "exit $?"; python3 "$N/select11.py" "$S/listing.json" --self-test; echo "self-test exit $?"
    python3 "$N/select11.py" "$S/listing.json" --check docs/notes/m5-mutdeep-f2-r10/selection.txt; } > "$S/p29.out" 2>&1
  cmp -s "$N/p29.out" <(grep -v '^BAD  a kind of the listings that F lacks' "$S/p29.out")
  expect "p29.out line for line, the per-kind lines of --check set aside" same "$([ $? = 0 ] && echo same || echo differs)"
  expect "the per-kind lines of --check that the record leaves out (round 10's F lacks them)" 47 "$(grep -c '^BAD  a kind of the listings that F lacks' "$S/p29.out")"
  expect "the private store after the listing (it keeps nothing)" 0 "$(count "$S/p29store")" ;;
p30)
  echo "== p30: KeepCode11 on four pairs"
  TMPDIR=$S/tmp bash "$N/p30.sh" > "$S/p30.out" 2>&1; x=$?; echo "p30 exit $x" >> "$S/p30.out"
  expect "p30.sh exit" 0 "$x"
  cmp -s "$N/p30.out" "$S/p30.out"; expect "p30.out line for line" same "$([ $? = 0 ] && echo same || echo differs)" ;;
hidden)
  echo "== hidden (F22): lines the tier runs that P27's rule replaces by constants"
  stubs=$(sed -n '/stubs="/,/"$/p' "$N/p27.sh" | tr -s ' \n"' ' ')
  for w in review_begin review_end review_deep review_runs deep_generated_affected; do
    expect "p27.sh has a stand-in for $w" yes "$([[ " $stubs " == *" $w "* ]] && echo yes || echo no)"
  done
  grep -nE 'review_begin\(\) \{|deep_generated_affected\(\) \{' "$N/p27.sh" | sed 's/^ */   p27.sh:/'
  ( set --; bad=0; export ACHATES_GRADLE_SHARED=1; . "$CO/scripts/gate.sh" || exit 2
    for w in tier_gate tier_deep; do
      expect "$w calls review_begin or review_deep" yes "$(declare -f "$w" | grep -qE '\breview_(begin|deep)\b' && echo yes || echo no)"
    done
    expect "review_begin queues each set's command (q_add or bg_begin of cmd=(bash \"\$run\" .))" yes \
      "$(declare -f review_begin | grep -q 'cmd=(bash "$run" .)' && declare -f review_begin | grep -qE '\bq_add\b' && declare -f review_begin | grep -qE '\bbg_begin\b' && echo yes || echo no)"
    expect "review_begin sets ACHATES_CACHE" no "$(declare -f review_begin | grep -q ACHATES_CACHE && echo yes || echo no)"
    expect "tier_deep's affected route calls deep_generated_affected (not as a step)" yes "$(declare -f tier_deep | grep -qE '^\s*if deep_generated_affected' && echo yes || echo no)"
    declare -f deep_generated_affected | grep 'bin/achates' | sed 's/^ */   deep_generated_affected: /'
    exit "$bad" )
  bad=$((bad + $?))
  expect "the loaded-world runner sets ACHATES_CACHE" 0 "$(cat scripts/review-loaded.sh scripts/review-loaded-run.sh | grep -c ACHATES_CACHE)"
  sets=0; lines=0
  for r in tests/fixtures/review/*/run.sh; do
    grep -q 'ACHATES_CACHE' "$r" && continue
    m=$(grep -vE '^\s*#' "$r" | grep -E '(\$achates|bin/achates)"? (fixtures (build|golden|dump)|evidence|diff|conformance|near-miss)\b' | grep -vE -- '--cache|--no-cache')
    [ -n "$m" ] || continue
    sets=$((sets + 1)); lines=$((lines + $(grep -c . <<<"$m")))
    echo "   $(basename "$(dirname "$r")"): $(grep -oE -- '--(with-waiting|verbose|root|show|all|out|built)\b' <<<"$m" | sort -u | tr '\n' ' ')"
  done
  expect "review sets with a line that keeps results in the inherited store (sets, lines)" "10 18" "$sets $lines"
  expect "options of those lines that no line of the listings has (--with-waiting, --verbose)" "2" \
    "$(cat tests/fixtures/review/*/run.sh | grep -vE '^\s*#' | grep -E '(\$achates|bin/achates)"? (fixtures build|evidence)\b' | grep -vE -- '--cache|--no-cache' | grep -oE -- '--(with-waiting|verbose)\b' | sort -u | wc -l | tr -d ' ')"
  st=$S/aff; mkdir -p "$st"
  "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates fixtures build --out "$S/aff-built" tests/fixtures/java/spec/Arith.java > "$S/aff-build.txt" 2>&1; expect "fixtures build exit" 0 "$?"
  before=$(count "$st/extract")
  "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates affected --since main --list units --generated 0 --built "$S/aff-built" tests/fixtures/java/spec/Arith.java > "$S/aff.out" 2> "$S/aff.err"
  expect "affected --since main --list units exit" 0 "$?"
  expect "extract/ entries that it keeps (Arith under javac and ecj)" 2 "$(( $(count "$st/extract") - before ))" ;;
evidence)
  echo "== evidence (F23): no output tells a witness run read from one computed"
  st=$S/wit; mkdir -p "$st"; fx=tests/fixtures/java/ownership/OwnMoveTwice.java
  "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates fixtures build --out "$S/wit-built" "$fx" > "$S/wit-build.txt" 2>&1; expect "fixtures build exit" 0 "$?"
  for i in 1 2; do
    "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates evidence --built "$S/wit-built" --verbose --mutation-rows "$fx" > "$S/wit$i.out" 2> "$S/wit$i.err"
    expect "run $i: exit, evidence/ entries after it" "0 6" "$? $(count "$st/evidence")"
  done
  cmp -s <(cat "$S/wit1.out" "$S/wit1.err") <(cat "$S/wit2.out" "$S/wit2.err")
  expect "stdout and stderr of the computing run and the reading run" "byte for byte the same" "$([ $? = 0 ] && echo 'byte for byte the same' || echo differ)"
  st=$S/evd; mkdir -p "$st"; fx=tests/fixtures/java/spec/Arith.java
  "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates fixtures build --out "$S/evd-built" "$fx" > "$S/evd-build.txt" 2>&1; expect "fixtures build exit" 0 "$?"
  for i in 1 2; do
    b=$(count "$st/diff")
    "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates evidence --built "$S/evd-built" --mutation-rows "$fx" > "$S/evd$i.out" 2> "$S/evd$i.err"; x=$?
    expect "run $i: exit, diff/ entries before and after, its line" "0 $([ $i = 1 ] && echo 0 || echo 8) 8 8 differential result(s) read" \
      "$x $b $(count "$st/diff") $(grep -oE '[0-9]+ differential result\(s\) read' "$S/evd$i.out")"
    echo "   run $i: model progress lines (only with --mutation-rows): $(grep -c "^mutation-progress	model" "$S/evd$i.err")"
  done
  grep -n 'unmutated copy, `achates evidence' mutation/RunCatalog.java | sed 's/^/   RunCatalog.java:/' ;;
k5)
  echo "== k5 (N53): the tier's fixtures build refuses a fixture whose witness throws or does not finish"
  grep -nE 'failure.set\("threw|return "did not finish|"witness-run"' frontend/fixture/src/main/java/achates/fixture/WitnessRunner.java frontend/fixture/src/main/java/achates/fixture/FixtureBuild.java | sed 's/^/   /'
  fx=tests/fixtures/java/ownership/OwnMoveTwice.java; R=$S/root-k5; st=$S/k5store; mkdir -p "$st"
  root "$R" tests; mkdir -p "$R/tests/fixtures/java/ownership"; ln -s "$CO/tests/fixtures/expected" "$R/tests/fixtures/expected"
  awk '/^\/\/ compilers: / { print "// compilers: javac"; next } { print } /^    static void run\(\) \{$/ { print "        if (System.nanoTime() != 0) throw new IllegalStateException(\"K5 plant: the driver throws\");" }' "$CO/$fx" > "$R/$fx"
  expect "the plant is in the driver" 1 "$(grep -c 'K5 plant' "$R/$fx")"
  out=$(cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$st" "$CO/bin/achates" fixtures build --root "$R" --out "$R/build/fixtures" "$R/$fx" 2>&1); x=$?
  expect "the tier's fixtures build of it: exit" 1 "$x"
  expect "its error" "witness-run ... threw" "$(grep -q 'witness-run: witness .*threw' <<<"$out" && echo 'witness-run ... threw' || printf '%s' "$out" | tail -n 1)"
  printf '%s\n' "$out" | grep -m1 'witness-run' | cut -c1-200 | sed 's/^/   /'
  echo "   class files it left: $(find "$R/build/fixtures" -name '*.class' 2>/dev/null | wc -l | tr -d ' ')"
  out=$(cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$st" "$CO/bin/achates" evidence --root "$R" --built "$R/build/fixtures" "$R/$fx" 2>&1); x=$?
  echo "   the tier's evidence on it: exit $x; evidence/ entries kept: $(count "$st/evidence"); $(printf '%s\n' "$out" | grep -m1 '^evidence:' | cut -c1-90)" ;;
keepcode)
  echo "== keepcode (N51): KeepCode11's closure and EvidenceJudge's lambdas"
  javap -p -cp "$L/cli-0.1.0.jar" achates.cli.EvidenceJudge | grep -oE 'lambda\$run\$[0-9]+\([^)]*\)' | sed 's/^/   lambda in EvidenceJudge: /'
  javap -c -p -cp "$L/cli-0.1.0.jar" achates.cli.EvidenceJudge | awk '/MonitorRun\$Result run\(java.util.List/,/^$/' | grep -oE 'InvokeDynamic #[0-9]+:apply' | head -1 | sed 's/^/   run: /'
  expect "M of P30's record names a lambda" no "$(grep -q 'lambda\$' "$N/p30.out" && echo yes || echo no)" ;;
notes)
  echo "== notes (N52): options of RunCatalog's lines that main's install does not have"
  base=$(git merge-base main HEAD)
  expect "main's EvidenceCommand has --mutation-rows" 0 "$(git show "$base":frontend/cli/src/main/java/achates/cli/EvidenceCommand.java | grep -c 'names = "--mutation-rows"')"
  expect "main's commands with --cache-below" 0 "$(git grep -c 'names = "--cache-below"' "$base" -- frontend/cli/src/main | wc -l | tr -d ' ')"
  expect "this branch's EvidenceCommand has --mutation-rows" 1 "$(grep -c 'names = "--mutation-rows"' frontend/cli/src/main/java/achates/cli/EvidenceCommand.java)" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "== $bad unexpected"
exit $((bad > 0))
