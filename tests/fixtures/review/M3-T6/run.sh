#!/usr/bin/env bash
# Reviewer fixtures for M3-T6 (`achates evidence`: the verdict and reasons of every judged part against the manifest, the evidence kinds,
# the attribution of the monitor's findings to activations, the results under tests/fixtures/expected/evidence). Usage, from anywhere:
#   tests/fixtures/review/M3-T6/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, python3 and bin/achates (fixtures build,
# fixtures list, evidence). No product class is on any tool's class path: the judge of the results is tools/results.py over the M3-T3c
# review's header reading; the probes are driven through the CLI itself, on scratch roots built from tools/probes.
#
# The property (docs/fixture-format.md sections 3.2, 6.1, 6.2, 10 and 12.1): for every judged method of every active part under every
# wired compiler, the result says the verdict and reasons equal the manifest's by the rules of 3.2 and each evidence kind of the part
# passed, where `monitor` passes only when the witness ran an activation of that method in which the monitor found a check that 6.1
# names for each sharing code (a finding outside an activation of the method, or before it, is not the method's), `diff+monitor` is
# the differential's result under its key, `none` runs nothing, and (since M4-T6) no kind is pending; a result that is not what the run
# gives, a stale one or a missing one of an earlier milestone fails, and no fixture is edited.
#   1. tools/results.py: every result file under tests/fixtures/expected/evidence against its fixture header (the M3-T3c reading),
#      its manifest golden and `achates fixtures list --json`: the ids judged, their order, verdict, manifest status, reasons as the
#      manifest has them, the kinds (the part's, and what 6.1 derives), no `fail` and no `pending` (12.1 since M4-T6), no detail
#      of the run on diff+monitor or none, every active built (fixture, compiler) pair with a result and no result without one;
#      532 files and 4,078 methods at this review. Power: eight changes planted in copies in memory are each reported.
#      M6-G3 (reviewer's step on the sets, 2026-10-20): a stop fixture (the listing's `stop` field, docs/fixture-format.md 14) has no
#      result and needs none; a result at its path is stale (SF6). 1b plants both in a copy of the results: one ordinary active built
#      result moved to the first stop fixture's path must give exactly two failures, that one missing and the stop's stale.
#      Since M6-G4 (fixture-format.md section 15): a document fixture (java/document/<Name>.ir; in the list, `extension` ir and
#      `compilers` [document]) runs no evidence kind and has no result file, so none is asked of it, and a file at its result path
#      (document/<stem>.evidence.json) fails as stale; at least 8 in the list, and two plants of that rule (a file at the path, the
#      fixture listed under javac) are reported.
#   2. The probes of tools/probes as fixtures of a scratch root (javac and ECJ): `achates evidence --all --verbose` must give every line
#      of tools/attribution.txt: recursion, a helper, nested judged methods, a throw, wide and object parameters, a StackOverflowError,
#      the class's statics, an uncalled method, another thread, a fresh loader per witness, the shapes of Weave (overloads, synchronized,
#      throws, private, a nested class, the witness in the primary class), a `<clinit>` call, F1: an innocent method whose arguments
#      the witness aliased before the call must not be credited with check 1, and F2 (round 2): a method that only permutes the rows of
#      an array the witness had aliased is not credited either, while a sharing made on top of one is (Discount); a sharing moved
#      without changing any array's reach count is hidden, a return alias or a third reach is credited (Reach); the kinds of M4-T6
#      (static-write and shared-vs-copied pass, the instance method's differential fails: re-derived at M4-T6's review); the 3.2 rules
#      (Wrong.java, Native.java). The probes run on two roots made the same way (since M5-mutdeep-f2's step 5, 2026-10-16). Root A holds
#      every probe but Instance, and its exit code is 1: every probe but Right contradicts the manifest on this branch (arrays wait for
#      M3-T1c), and nothing else fails there. Root I holds Instance alone, and its exit code is 2. Neither root has the Lean runtime, so
#      the library's build for Instance's differential fails in root I. That failure is the harness's (L2), and under MC6 (plan/M5-tasks.md,
#      M5-mutdeep-f2; the twenty-seventh note of 2026-10-16 to the fourth amendment) a run with an L2 ends with exit 2, whatever its units
#      gave, after its `evidence: ` summary line. Each line of tools/attribution.txt is read from the log of the root that holds its probe.
#   3. The witness memo follows the bytes: Uncalled's witness is changed to call `never`, the root is rebuilt, and `never` passes.
#   4. The result rules of 12.1 on a second root with Right.java (M3) and Old.java (M2): no result yet fails for Old and lists Right;
#      --update writes both (Right's equals tools/expected/Right.evidence.json) and the next run finds them equal; a changed status
#      fails; a stale file fails with --all, not with a path, and --update --all removes it; Wrong.java gets no file and exits 1.
#   --deep: the kotlinc probes (KtAlias.kt, KtTop.kt); Slow.java (a witness over the 20 s is refused by the build check first); the
#      real repository with a private store: `achates diff` on Arith stores 8 results, then `achates evidence` reads the 8 under the same
#      key and adds nothing (never a second run); the ownership fixtures: every monitor check passes (35; they waited at M3-T6 and
#      are active now: since M4-F1a the directory also holds M4 fixtures that wait for M4-T2a's activation, which --with-waiting
#      would judge before their lifter exists, so the step leaves them out, re-derived at M4-T6's review).
# About 30 CPU s in the gate part.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=()
if [ "$deep" = 0 ]; then
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java python3; do
  command -v "$t" > /dev/null || { echo "M3-T6 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M3-T6 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M3-T6 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export PYTHONDONTWRITEBYTECODE=1   # results.py imports the M3-T3c set's headers.py: no __pycache__ in another set's directory
expected="$root/tests/fixtures/expected"
[ -d "$expected/evidence" ] && [ -d "$expected/manifest" ] || { echo "M3-T6 review: FAIL goldens missing under $expected" >&2; exit 1; }
[ -f "$here/../M3-T3c/tools/headers.py" ] || { echo "M3-T6 review: FAIL the M3-T3c review's headers.py is missing" >&2; exit 1; }

echo "== 1. every evidence result against its header, its manifest golden and the harness's list (tools/results.py)"
listing=()
# The build outputs the list reports are made here, from the declared fixtures (M5-T10b: a set's world holds none of the gate's
# build/fixtures, and in the checkout another step may be writing them); the compiles come from the product's memo.
if ! "$achates" fixtures build --out "$tmp/built" > "$tmp/build.txt" 2>&1; then
  tail -5 "$tmp/build.txt" | sed 's/^/   /'; fail "achates fixtures build --out <scratch> (the outputs the list reports)"
elif "$achates" fixtures list --json --built "$tmp/built" > "$tmp/list.json" 2> "$tmp/list.err"; then listing=(--list "$tmp/list.json")
else echo "   (achates fixtures list --json failed: $(tail -1 "$tmp/list.err"); the harness cross-check is skipped)"; fi
python3 "$here/tools/results.py" "$root" "$expected/evidence" "$expected/manifest" "${listing[@]}" --min-files 532 --min-methods 4078 --min-documents 8 --plant > "$tmp/results.txt" 2>&1; rc=$?
summary="$(grep '^results: ' "$tmp/results.txt" | tail -1)"
if [ "$rc" = 0 ] && [[ "$summary" == *" 0 failures" ]] && [[ "$summary" == *" 8 plants reported"* ]]; then ok "the results are what the headers and the manifests say ($summary)"
else grep -v '^ok ' "$tmp/results.txt" | head -12; fail "the results against the headers and manifests: exit $rc, '$summary'"; fi
# 1b (M6-G3): the stop fixtures' rule (SF6) and that its skip is narrow, on a copy of the results: the first ordinary result of an active,
# built pair (by its path) moved to the first stop fixture's path (assembler); exactly its pair missing and the stop's file stale.
if [ "${#listing[@]}" = 2 ]; then
  cp -r "$expected/evidence" "$tmp/ev-plant"
  moved="$(python3 - "$tmp/list.json" "$tmp/ev-plant" <<'PY'
import json, os, sys
listing = json.load(open(sys.argv[1], encoding="utf-8")); ev = sys.argv[2]
stops = [f["key"] for f in listing["fixtures"] if any("stop" in p for p in f["parts"])]
pairs = sorted("%s/%s" % (c, f["key"].rsplit(".", 1)[0]) for f in listing["fixtures"] if f["active"] and f["key"] not in stops
               for c, b in f["built"].items() if b and os.path.isfile(os.path.join(ev, c, f["key"].rsplit(".", 1)[0] + ".evidence.json")))
if not stops or not pairs:
    sys.exit("no stop fixture (%d) or no ordinary result (%d) to plant with" % (len(stops), len(pairs)))
dst = "assembler/%s.evidence.json" % stops[0].rsplit(".", 1)[0]
os.rename(os.path.join(ev, pairs[0] + ".evidence.json"), os.path.join(ev, dst))
print(pairs[0], stops[0], dst)
PY
)" || fail "1b: could not plant ($moved)"
  read -r gone stop dst <<<"$moved"
  python3 "$here/tools/results.py" "$root" "$tmp/ev-plant" "$expected/manifest" "${listing[@]}" > "$tmp/results-plant.txt" 2>&1; rc=$?
  if [ -n "${stop:-}" ] && [ "$rc" = 1 ] && [ "$(grep -c '^FAIL ' "$tmp/results-plant.txt")" = 2 ] \
     && grep -qF "FAIL $dst: a result for the stop fixture tests/fixtures/$stop: stale" "$tmp/results-plant.txt" \
     && grep -q "^FAIL no result for the active, built fixture ${gone#*/}\.[a-z]* under ${gone%%/*}$" "$tmp/results-plant.txt"; then
    ok "1b: ${gone}'s result moved to the stop fixture $stop: its pair missing, the stop's file stale, nothing else ($(grep -c '^FAIL ' "$tmp/results-plant.txt") failures)"
  else grep '^FAIL \|^results: ' "$tmp/results-plant.txt" | head -8; fail "1b: the planted copy (${gone:-?} moved to ${stop:-?}): exit $rc, wanted exactly its missing pair and the stale stop result"; fi
fi
# M6-G4 (section 15): the document fixtures, read from the list by their kind, have no result file; two plants of that rule are reported
docs="$(grep '^document fixtures: ' "$tmp/results.txt" | tail -1)"
if [ "${#listing[@]}" = 0 ]; then :   # the list failed above: the cross-check is skipped, as for the other fixtures
elif [[ "$docs" =~ ^document\ fixtures:\ ([0-9]+)\ listed\ .*,\ 0\ with\ a\ result\ file\ or\ another\ listing\;\ 2\ of\ 2\ plants\ reported$ ]] && [ "${BASH_REMATCH[1]}" -ge 8 ]; then
  ok "no document fixture has a result file, and the rule's two plants are reported ($docs)"
else fail "the document fixtures against section 15: wanted at least 8 listed, 0 with a result file, 2 of 2 plants; got '$docs'"; fi

# A scratch root: the files achates needs (versions.toml, lean/lean-toolchain, a STATUS.md with the milestone and an empty waiting
# section) and the named probes as fixtures under tests/fixtures/review/probe (the marker put on their first line).
mkroot() {   # mkroot <dir> <probe>...: the root; its fixtures are built into <dir>/build/fixtures
  local r="$1"; shift
  mkdir -p "$r/tests/fixtures/review/probe" "$r/lean"
  cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
  printf '# STATUS\n\n**Milestone:** M3\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
  local p
  for p in "$@"; do { echo "// achates-fixture"; tail -n +2 "$here/tools/probes/$p"; } > "$r/tests/fixtures/review/probe/$p"; done
}
build() {   # build <root> [paths...]
  local r="$1"; shift
  "$achates" fixtures build --root "$r" --out "$r/build/fixtures" --cache "$r/.achates-cache" "$@" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "fixtures build in $r"; return 1; }
  grep -q ' 0 error(s)' "$tmp/build.txt" || { tail -5 "$tmp/build.txt"; fail "fixtures build in $r reports errors"; return 1; }
}
evidence() {   # evidence <root> <log name> <args...>: sets rc
  local r="$1" name="$2"; shift 2
  "$achates" evidence --root "$r" --built "$r/build/fixtures" --cache "$r/.achates-cache" --show 200 "$@" > "$tmp/$name.txt" 2>&1; rc=$?
}
# expect <log name> <compilers to judge, space-separated> [<probe>=<log name>]...: every line of tools/attribution.txt whose compilers
# apply, a named probe's read from its own log and every other line from the first; prints "<n> <bad>", and the missing lines (with
# what the run has for the id) to $tmp/<log name>.missing
expect() {
  local log="$1" comps="$2" n=0 bad=0 line file id cs text c want from o
  shift 2
  : > "$tmp/$log.missing"
  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue ;; esac
    file="$(sed -E 's/^([^ ]+)  +.*/\1/' <<<"$line")"
    id="$(sed -E 's/^[^ ]+  +([^ ]+)  +.*/\1/' <<<"$line")"
    cs="$(sed -E 's/^[^ ]+  +[^ ]+  +([^ ]+)  +.*/\1/' <<<"$line")"
    text="$(sed -E 's/^[^ ]+  +[^ ]+  +[^ ]+  +//; s/  +#.*$//' <<<"$line")"
    [ "$cs" = all ] && { case "$file" in *.kt) cs=kotlinc ;; *) cs=javac,ecj ;; esac; }
    from="$log"
    for o in "$@"; do [ "${o%%=*}" = "$file" ] && from="${o#*=}"; done
    for c in ${cs//,/ }; do
      [[ " $comps " == *" $c "* ]] || continue
      n=$((n + 1))
      want="review/probe/$file [$c] $id: $text"
      grep -qF -- "$want" "$tmp/$from.txt" || { bad=$((bad + 1)); { echo "   missing from $from: $want"; grep -F -- "review/probe/$file [$c] $id: " "$tmp/$from.txt" | head -3 | sed 's/^/   got:     /'; } >> "$tmp/$log.missing"; }
    done
  done < "$here/tools/attribution.txt"
  echo "$n $bad"
}

echo "== 2. the probes through achates evidence (javac, ECJ): the attribution of tools/attribution.txt"
# Two roots made the same way (header, item 2): root A, every probe but Instance (exit 1, the code's and the manifest's failures alone),
# and root I, Instance alone (exit 2: the library's build for its differential fails in a root with no Lean runtime, the harness's L2)
A="$tmp/rootA" I="$tmp/rootI"
mkroot "$A" Recurse.java Helper.java Nested.java Innocent.java Discount.java Reach.java Throws.java Wide.java Clinit.java Overflow.java Threaded.java Statics.java Uncalled.java \
  Fresh.java Shapes.java Pending.java Wrong.java Native.java
mkroot "$I" Instance.java
if build "$A"; then
  evidence "$A" probesA --all --verbose
  [ "$rc" = 1 ] || fail "achates evidence on the probes of root A: exit $rc (wanted 1: the probes contradict the manifest on purpose)"
  summary="$(grep '^evidence: ' "$tmp/probesA.txt" | tail -1)"
  : > "$tmp/probesI.txt"; summaryI="not run"
  if build "$I"; then
    evidence "$I" probesI --all --verbose
    [ "$rc" = 2 ] || fail "achates evidence on Instance alone, root I: exit $rc (wanted 2: the library's build in a root with no Lean runtime fails, an L2, MC6)"
    summaryI="$(grep '^evidence: ' "$tmp/probesI.txt" | tail -1)"
    [ -n "$summaryI" ] || fail "root I's run has no 'evidence: ' summary line"
  fi
  read -r n bad < <(expect probesA "javac ecj" Instance.java=probesI)
  if [ "$bad" = 0 ] && [ "$n" -ge 70 ]; then ok "every expected attribution and verdict line, $n lines under javac and ECJ (root A: $summary; root I: $summaryI)"
  else cat "$tmp/probesA.missing"; fail "$bad of $n expected lines are missing from the runs (root A: $summary; root I: $summaryI)"; fi
  grep -q 'could not run\|VerifyError\|ClassFormatError' "$tmp/probesA.txt" "$tmp/probesI.txt" && { grep -h 'could not run\|VerifyError\|ClassFormatError' "$tmp/probesA.txt" "$tmp/probesI.txt" | head -3; fail "a woven class did not load or verify"; }
  # the same run again: the witness runs come from the memo and say the same
  evidence "$A" probesA2 --all --verbose
  if diff <(grep ': monitor ' "$tmp/probesA.txt" | sort) <(grep ': monitor ' "$tmp/probesA2.txt" | sort) > /dev/null; then ok "a second run (the witness results from the memo) gives the same monitor lines"
  else fail "the second run's monitor lines differ from the first's"; fi
  [ -d "$A/.achates-cache/evidence" ] && ok "the witness runs are stored under <cache>/evidence" || fail "no <cache>/evidence directory after the runs"

  echo "== 3. the witness memo follows the bytes: Uncalled's witness now calls never"
  sed -i 's|static void run() { Uncalled.called(new int\[2\]\[1\]); }|static void run() { Uncalled.called(new int[2][1]); Uncalled.never(new int[2][1]); }|' "$A/tests/fixtures/review/probe/Uncalled.java"
  grep -q 'Uncalled.never(new' "$A/tests/fixtures/review/probe/Uncalled.java" || fail "could not change Uncalled's witness"
  if build "$A" "$A/tests/fixtures/review/probe/Uncalled.java"; then
    evidence "$A" uncalled --verbose "$A/tests/fixtures/review/probe/Uncalled.java"
    if grep -qF 'probe.Uncalled#never([[I)V: monitor pass: witness probe.UncalledDriver#run: 1 activation(s), checks [1]' "$tmp/uncalled.txt"; then ok "after the change, never has its activation (javac and ECJ: $(grep -cF 'never([[I)V: monitor pass' "$tmp/uncalled.txt") lines)"
    else grep 'never' "$tmp/uncalled.txt" | head -3; fail "never still has no activation after the witness changed: the memo did not follow the bytes"; fi
  fi
fi

echo "== 4. the result rules of 12.1: Right.java (M3) and Old.java (M2) on a root of their own"
B="$tmp/rootB"
mkroot "$B" Right.java Old.java
E="$B/tests/fixtures/expected/evidence/javac/review/probe"
if build "$B"; then
  evidence "$B" b1 --all
  if [ "$rc" = 1 ] && grep -q 'Old' "$tmp/b1.txt" && grep -q 'missing' "$tmp/b1.txt" && grep -q '1 missing (a fixture of M3, listed)' "$tmp/b1.txt" && grep -q '2 method(s) judged, 2 pass' "$tmp/b1.txt" || grep -q '10 method(s) judged, 10 pass' "$tmp/b1.txt"; then
    if [ "$rc" = 1 ] && grep -q '1 missing (a fixture of M3, listed)' "$tmp/b1.txt"; then ok "no result yet: Old (M2) fails as missing, Right (M3) is listed, exit 1 ($(grep '^evidence: ' "$tmp/b1.txt"))"
    else head -5 "$tmp/b1.txt"; fail "no result yet: exit $rc (wanted 1 with Old missing and Right listed)"; fi
  else head -5 "$tmp/b1.txt"; fail "no result yet: exit $rc, not the expected report"; fi
  grep -q '10 method(s) judged, 10 pass, 0 pending, 0 fail' "$tmp/b1.txt" || { grep '^evidence: ' "$tmp/b1.txt"; fail "Right and Old: not 10 methods judged, 10 pass"; }
  evidence "$B" b2 --all --update
  if [ "$rc" = 0 ] && [ -f "$E/Right.evidence.json" ] && [ -f "$E/Old.evidence.json" ]; then ok "--update writes the two results, exit 0"
  else head -5 "$tmp/b2.txt"; fail "--update: exit $rc, files: $(ls "$E" 2>/dev/null | tr '\n' ' ')"; fi
  if cmp -s "$E/Right.evidence.json" "$here/tools/expected/Right.evidence.json"; then ok "Right's result is tools/expected/Right.evidence.json byte for byte"
  else diff "$here/tools/expected/Right.evidence.json" "$E/Right.evidence.json" | head -8; fail "Right's result differs from tools/expected/Right.evidence.json"; fi
  evidence "$B" b3 --all
  if [ "$rc" = 0 ] && grep -q '2 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/b3.txt"; then ok "the next run finds both equal, exit 0"
  else head -5 "$tmp/b3.txt"; fail "the run after --update: exit $rc"; fi
  cp "$E/Right.evidence.json" "$tmp/Right.keep"
  sed -i '0,/"status": "pass"/s//"status": "fail"/' "$E/Right.evidence.json"
  evidence "$B" b4 --all
  if [ "$rc" = 1 ] && grep -q 'Right' "$tmp/b4.txt" && grep -q '1 differ' "$tmp/b4.txt"; then ok "a stored result with one status changed: reported, exit 1"
  else head -5 "$tmp/b4.txt"; fail "a changed stored result: exit $rc"; fi
  cp "$tmp/Right.keep" "$E/Right.evidence.json"
  cp "$tmp/Right.keep" "$E/Stale.evidence.json"
  evidence "$B" b5 --all
  if [ "$rc" = 1 ] && grep -q 'Stale' "$tmp/b5.txt"; then ok "a stale result file fails --all, exit 1"
  else head -5 "$tmp/b5.txt"; fail "a stale result with --all: exit $rc"; fi
  evidence "$B" b6 "$B/tests/fixtures/review/probe/Right.java"
  if [ "$rc" = 0 ] && ! grep -q 'Stale' "$tmp/b6.txt"; then ok "a run on a path does not judge the stale file, exit 0"
  else head -5 "$tmp/b6.txt"; fail "a run on a path with a stale file beside: exit $rc"; fi
  evidence "$B" b7 --all --update
  if [ "$rc" = 0 ] && [ ! -f "$E/Stale.evidence.json" ] && cmp -s "$E/Right.evidence.json" "$tmp/Right.keep"; then ok "--update --all removes the stale file and leaves the others"
  else head -5 "$tmp/b7.txt"; fail "--update --all with a stale file: exit $rc, stale $([ -f "$E/Stale.evidence.json" ] && echo kept || echo removed)"; fi
  { echo "// achates-fixture"; tail -n +2 "$here/tools/probes/Wrong.java"; } > "$B/tests/fixtures/review/probe/Wrong.java"
  if build "$B" "$B/tests/fixtures/review/probe/Wrong.java"; then
    evidence "$B" b8 --all --update
    if [ "$rc" = 1 ] && [ ! -f "$E/Wrong.evidence.json" ] && cmp -s "$E/Right.evidence.json" "$tmp/Right.keep" && [ "$(grep -c 'review/probe/Wrong.java \[javac\]' "$tmp/b8.txt")" = 7 ]; then ok "a fixture with failing parts: 7 failures printed, no result written for it, the others kept, exit 1"
    else head -9 "$tmp/b8.txt"; fail "a failing fixture under --update: exit $rc, Wrong.evidence.json $([ -f "$E/Wrong.evidence.json" ] && echo written || echo 'not written')"; fi
  fi
fi

if [ "$deep" = 1 ]; then
  echo "== deep 1. the kotlinc probes"
  K="$tmp/rootK"
  mkroot "$K" KtAlias.kt KtTop.kt
  if build "$K"; then
    evidence "$K" kt --all --verbose
    read -r n bad < <(expect kt "kotlinc")
    if [ "$bad" = 0 ] && [ "$n" -ge 3 ]; then ok "the kotlinc attribution lines ($n)"; else cat "$tmp/kt.missing"; fail "$bad of $n kotlinc lines missing"; fi
  fi
  echo "== deep 2. a witness over the 20 s is refused by the build check (fixture-format 8), before any evidence"
  mkroot "$K" Slow.java
  t0=$(date +%s)
  "$achates" fixtures build --root "$K" --out "$K/build/fixtures" --cache "$K/.achates-cache" "$K/tests/fixtures/review/probe/Slow.java" > "$tmp/slow.txt" 2>&1; rc=$?
  t1=$(date +%s)
  if [ "$rc" != 0 ] && grep -q 'witness-run: witness probe.SlowDriver#run did not finish in 20 s' "$tmp/slow.txt" && [ $((t1 - t0)) -ge 18 ]; then ok "the slow witness: the build check refuses it after $((t1 - t0)) s, so achates evidence never sees it (MonitorRun's own 20 s is a second guard)"
  else tail -3 "$tmp/slow.txt"; fail "the slow witness: build exit $rc after $((t1 - t0)) s"; fi
  echo "== deep 3. the real repository, a private store: achates diff stores Arith's 8 results, achates evidence reads them under the same key and runs no second differential"
  ST="$tmp/store"; mkdir -p "$ST"
  ( cd "$root" && "$achates" diff --cache "$ST" --method all --profile quick --generated 0 tests/fixtures/java/spec/Arith.java > "$tmp/arith-diff.txt" 2>&1 ); rc=$?
  find "$ST/diff" -type f 2>/dev/null | sort > "$tmp/diff-before.txt"
  ( cd "$root" && "$achates" evidence --cache "$ST" tests/fixtures/java/spec/Arith.java > "$tmp/arith.txt" 2>&1 ); rc2=$?
  find "$ST/diff" -type f 2>/dev/null | sort > "$tmp/diff-after.txt"
  if [ "$rc" = 0 ] && [ "$rc2" = 0 ] && [ "$(wc -l < "$tmp/diff-before.txt")" = 8 ] && grep -q '8 differential result(s) read' "$tmp/arith.txt" && cmp -s "$tmp/diff-before.txt" "$tmp/diff-after.txt"; then ok "Arith: diff stored 8 results, evidence read 8 and added none (the same key), both exit 0, the results equal the committed ones"
  else tail -n 2 "$tmp/arith-diff.txt" "$tmp/arith.txt"; fail "Arith through diff then evidence: exit $rc then $rc2, $(wc -l < "$tmp/diff-before.txt") then $(wc -l < "$tmp/diff-after.txt") stored results"; fi
  echo "== deep 4. the ownership fixtures (active; the M4 ones wait for M4-T2a): every monitor check passes"
  ( cd "$root" && "$achates" fixtures build --out "$tmp/own-built" tests/fixtures/java/ownership tests/fixtures/kotlin/ownership > "$tmp/own-build.txt" 2>&1 ) || { tail -3 "$tmp/own-build.txt"; fail "the ownership fixtures do not build"; }
  ( cd "$root" && "$achates" evidence --built "$tmp/own-built" --verbose --show 0 tests/fixtures/java/ownership tests/fixtures/kotlin/ownership > "$tmp/own.txt" 2>&1 ); rc=$?
  passes="$(grep -c ': monitor pass: ' "$tmp/own.txt")"; failsm="$(grep -c ': monitor fail: \|: monitor: ' "$tmp/own.txt")"
  if [ "$passes" -ge 35 ] && [ "$failsm" = 0 ] && [ "$rc" = 0 ]; then ok "ownership witnesses: $passes monitor checks pass, none fail, exit 0"
  else grep ': monitor fail: \|: monitor: ' "$tmp/own.txt" | head -5; fail "ownership witnesses: $passes pass, $failsm fail"; fi
fi

echo "M3-T6 review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: kotlinc, the slow witness, Arith through diff then evidence, the ownership witnesses' || echo 'the gate part'))"
if [ "$fails" = 0 ]; then echo "M3-T6 review fixtures: all ok"; else echo "M3-T6 review fixtures: FAILED" >&2; exit 1; fi
