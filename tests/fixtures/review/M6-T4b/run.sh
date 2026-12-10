#!/usr/bin/env bash
# Reviewer set for M6-T4b (the closed-tree consumers: IR, checker, emitter), filed at the reviewer step before round 1
# (docs/reviews/M6-T4b.md). The judge is the text read a second time: tools/docs4b.py writes 81 hand-written IR documents with the
# reviewer's expectation for each from docs/ir-spec.md 2.6.1, 3.2.4, 3.3, 4.1, 6.1 and 10f, docs/ownership.md 3.1 and docs/naming.md
# "Closed class trees"; tools/Judge4b.java runs the product's validator, reader, writer and checker over them in one JVM;
# tools/judge4b.py reads the result against the expectations, with the recorded disagreements of expected/findings.txt (one that
# now agrees prints STALE, not a failure; the reviewer's next round removes it) and the pin expected/judge.txt byte for byte; then one document the checker
# accepts whole goes through bin/achates check, lean, lake build and run, and every outcome must equal the one the reviewer derived by
# hand from the text's meaning (expected/model.txt is written by docs4b.py). Rounds 1 to 4 and M6-T4b-f1 (check 5): the model documents of parts E
# to I, each built alone and run on outcomes derived by hand (models.txt); expected/emit-findings.txt records the documents whose
# `achates lean` or `lake build` fails with a recorded message (STALE once repaired).
# Usage:
#   tests/fixtures/review/M6-T4b/run.sh [--deep] [<repo root>]     (default: the current directory; --deep adds nothing yet)
# PIN=1 rewrites expected/judge.txt (the reviewer, never the gate). About 40 CPU s. Needs python3, java, javac (the pinned JDK 21),
# the CLI's install and lean/ with its library built (the gate's Lean step; bin/achates --version builds the install when stale).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac lake; do command -v "$t" > /dev/null || { echo "M6-T4b review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T4b review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit; do ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T4b review: FAIL no $j jar in $lib" >&2; exit 1; }; done
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xshare:auto)

echo "== 1. the documents (tools/docs4b.py) and the driver (tools/Judge4b.java, in the package achates.own, against the install's jars)"
# C2-T1t: the tool's own exit, from the pipe's first place (with no pipefail `| sed ... || fail` read sed's status, never the tool's)
python3 "$here/tools/docs4b.py" "$tmp/docs" | sed 's/^/   /'; st=("${PIPESTATUS[@]}")
[ "${st[0]}" = 0 ] && [ "${st[1]}" = 0 ] || fail "docs4b.py (exit ${st[0]}; sed ${st[1]})"
mkdir -p "$tmp/cls"
javac "${jvm[@]/#/-J}" -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Judge4b.java" "$here/tools/Runs4b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M6-T4b review: FAIL the driver does not compile" >&2; exit 1; }
# Round 2: every `achates run` of checks 3 and 5 in one JVM (tools/Runs4b.java, the CLI's own command line), one list per check.
runs() { java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Runs4b "$1" < /dev/null > "$1.out" 2>&1 || { sed 's/^/   /' "$1.out" | head -5; fail "the runs of $1 (tools/Runs4b.java)"; }; }
# M12-S3a (P8 of the test review): the `achates check` and `achates lean` of checks 3 and 5 the same way (Runs4b --cli: the CLI's own
# command line, each command's output and exit code in files of its own), one JVM for the twelve checks and one for the leans, where
# each was a CLI start (24). `clis <list>` runs a list (<log>\t<argument>...); `cli1 <log> <argument>...` answers with that command's
# exit code and leaves its output in <log>, as `bin/achates <argument>... > <log> 2>&1` did: from the list's run when the JVM reached
# the line (<log>.rc), else by running the command alone through bin/achates now, so a list's JVM that stops early costs time and
# no check, and every failure stays the line of its own document.
clis() { java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Runs4b --cli "$1" < /dev/null > "$1.out" 2>&1 || true; }
cli1() {
  local log="$1"; shift
  if [ -f "$log.rc" ]; then return "$(cat "$log.rc")"; fi
  "$root/bin/achates" "$@" < /dev/null > "$log" 2>&1
}
java "${jvm[@]}" -cp "$tmp/cls:$lib/*" achates.own.Judge4b "$tmp/docs" > "$tmp/judge.txt" 2> "$tmp/judge.err" || { cat "$tmp/judge.err"; fail "the driver"; }

echo "== 2. the expectations, the recorded disagreements (expected/findings.txt) and the pin (expected/judge.txt)"
: > "$tmp/stale.txt"
if python3 "$here/tools/judge4b.py" "$tmp/judge.txt" "$tmp/docs/expect.txt" "$here/expected/findings.txt" "$tmp/stale.txt" > "$tmp/cmp.txt" 2>&1; then sed 's/^/   /' "$tmp/cmp.txt"
else sed 's/^/   /' "$tmp/cmp.txt"; fail "the expectations (see above)"; fi
if [ "${PIN:-}" = 1 ]; then cp "$tmp/judge.txt" "$here/expected/judge.txt"; echo "   pinned expected/judge.txt"; fi
# Round 2: a STALE recorded method's line is left out of the comparison on both sides (it now agrees with the text, and a builder may
# not edit expected/); every other line is compared byte for byte, a recorded method's own line too while it still disagrees.
unstale() { awk -v list="$tmp/stale.txt" 'BEGIN { while ((getline l < list) > 0) drop[l] = 1 } /^doc / { d = substr($0, 5) } /^method / && ((d " " $2) in drop) { next } { print }' "$1"; }
unstale "$tmp/judge.txt" > "$tmp/judge.cmp"; unstale "$here/expected/judge.txt" > "$tmp/pin.cmp"
if [ -s "$tmp/stale.txt" ]; then echo "   note the lines of $(wc -l < "$tmp/stale.txt") STALE recorded method(s) are left out of the comparison with expected/judge.txt"; fi
if cmp -s "$tmp/judge.cmp" "$tmp/pin.cmp"; then echo "   ok   the product's answers are expected/judge.txt byte for byte"
else diff "$tmp/pin.cmp" "$tmp/judge.cmp" | head -40 | sed 's/^/   /'; fail "the product's answers differ from expected/judge.txt (read the diff; PIN=1 rewrites it)"; fi

echo "== 3. the model: c01-model through check, lean, lake build and run; every outcome as the text's meaning gives it"
m="$tmp/model"; mkdir -p "$m"; cp "$tmp/docs/c01-model.ir.json" "$m/"
# The two lists: every check (this model's and check 5's documents), then the lean of this model (check 3 runs it whatever its check
# said) and of each document of check 5 whose check passed (check 5 runs no lean after a failed check).
cut -f1 "$tmp/docs/models.txt" | awk 'NF && !seen[$0]++' > "$tmp/mdocs.txt"
printf '%s\tcheck\t--out\t%s\t%s\n' "$m/check.txt" "$m/m.json" "$m/c01-model.ir.json" > "$tmp/checks.tsv"
printf '%s\tlean\t--manifest\t%s\t--out\t%s\t%s\n' "$m/lean.txt" "$m/m.json" "$m/pkg" "$m/c01-model.ir.json" > "$tmp/leans.tsv"
while read -r doc; do
  d="$tmp/m5/$doc"; mkdir -p "$d"; cp "$tmp/docs/$doc.ir.json" "$d/d.ir.json"
  printf '%s\tcheck\t--out\t%s\t%s\n' "$d/check.txt" "$d/m.json" "$d/d.ir.json" >> "$tmp/checks.tsv"
done < "$tmp/mdocs.txt"
clis "$tmp/checks.tsv"
while read -r doc; do
  d="$tmp/m5/$doc"
  if cli1 "$d/check.txt" check --out "$d/m.json" "$d/d.ir.json" && grep -q " 0 rejected" "$d/check.txt"; then
    printf '%s\tlean\t--manifest\t%s\t--out\t%s\t%s\n' "$d/lean.txt" "$d/m.json" "$d/pkg" "$d/d.ir.json" >> "$tmp/leans.tsv"
  fi
done < "$tmp/mdocs.txt"
clis "$tmp/leans.tsv"
if cli1 "$m/check.txt" check --out "$m/m.json" "$m/c01-model.ir.json" && grep -q " 0 rejected" "$m/check.txt"; then echo "   ok   check: $(cat "$m/check.txt" | head -1)"
else cat "$m/check.txt" | sed 's/^/   /'; fail "check"; fi
if cli1 "$m/lean.txt" lean --manifest "$m/m.json" --out "$m/pkg" "$m/c01-model.ir.json" && grep -q " 0 not emitted" "$m/lean.txt"; then echo "   ok   lean: $(head -1 "$m/lean.txt")"
else sed 's/^/   /' "$m/lean.txt"; fail "lean"; fi
if [ "$fails" = 0 ]; then
  if (cd "$m/pkg" && lake build > ../lake.txt 2>&1) && ! grep -q "warning:" "$m/lake.txt"; then echo "   ok   lake build: $(tail -1 "$m/lake.txt")"
  else tail -20 "$m/lake.txt" | sed 's/^/   /'; fail "lake build (or a warning in generated code)"; fi
fi
if [ "$fails" = 0 ]; then
  cut -f1 "$tmp/docs/model.txt" | awk '!seen[$0]++' > "$m/methods.txt"
  : > "$m/runs.tsv"; n=0
  while read -r id; do
    n=$((n + 1))
    grep -F "$id	" "$tmp/docs/model.txt" | cut -f2 > "$m/in$n.ndjson"; grep -F "$id	" "$tmp/docs/model.txt" | cut -f3 > "$m/want$n.txt"
    printf '%s\t%s\t%s\t%s\t%s\n' "$m/c01-model.ir.json" "$m/pkg/.lake/build/bin/main" "$id" "$m/in$n.ndjson" "$m/got$n.txt" >> "$m/runs.tsv"
  done < "$m/methods.txt"
  runs "$m/runs.tsv"
  n=0
  while read -r id; do
    n=$((n + 1))
    if cmp -s "$m/got$n.txt" "$m/want$n.txt"; then echo "   ok   $id: $(wc -l < "$m/got$n.txt") outcome(s) as the text gives them"
    else echo "   want: $(cat "$m/want$n.txt")"; echo "   got:  $(cat "$m/got$n.txt" 2>/dev/null)"; head -3 "$m/got$n.txt.err" 2>/dev/null | sed 's/^/   /'; fail "the model of $id"; fi
  done < "$m/methods.txt"
fi

echo "== 4. section 9 read twice on M6's forms: review/M3-R2's Canon2 against IrWriter on every valid document (tools/Canon4b.java)"
r2="$here/../M3-R2/tools"
[ -f "$r2/Canon2.java" ] && [ -f "$r2/Json2.java" ] || { echo "M6-T4b review: FAIL no $r2/Canon2.java or Json2.java" >&2; exit 1; }
mkdir -p "$tmp/canon"
if javac "${jvm[@]/#/-J}" -nowarn -cp "$lib/*" -d "$tmp/canon" "$r2/Json2.java" "$r2/Canon2.java" "$here/tools/Canon4b.java" > "$tmp/canon/javac.txt" 2>&1; then
  if java "${jvm[@]}" -cp "$tmp/canon:$lib/*" review.Canon4b "$tmp/docs" "$tmp/docs/expect.txt" > "$tmp/canon/out.txt" 2>&1; then sed 's/^/   /' "$tmp/canon/out.txt"
  else sed 's/^/   /' "$tmp/canon/out.txt" | head -20; fail "section 9 read twice (Canon2 and IrWriter differ, or a round trip)"; fi
else cat "$tmp/canon/javac.txt"; fail "Canon4b does not compile"; fi

echo "== 5. rounds 1 to 4 and M6-T4b-f1: tools/docs4b.py parts E to I, each model document built alone and run (models.txt); expected/emit-findings.txt"
ef="$here/expected/emit-findings.txt"
while read -r tag doc msg; do
  case "$tag" in ''|'#'*) continue ;; esac
  grep -qxF "$doc" "$tmp/mdocs.txt" || fail "$tag $doc: recorded in expected/emit-findings.txt, but parts E to I have no such model document"
done < "$ef"
recof() { awk -v d="$1" '$1 !~ /^#/ && $2 == d { print; exit }' "$ef"; }
: > "$tmp/m5runs.tsv"; : > "$tmp/m5built.txt"
while read -r doc; do
  d="$tmp/m5/$doc"
  rec="$(recof "$doc")"
  tag="${rec%% *}"; msg="$(printf '%s' "$rec" | cut -d' ' -f3-)"
  if ! { cli1 "$d/check.txt" check --out "$d/m.json" "$d/d.ir.json" && grep -q " 0 rejected" "$d/check.txt"; }; then
    sed 's/^/   /' "$d/check.txt" | head -5; fail "$doc: check (every method of a part E, F, G, H or I document is accepted)"; continue
  fi
  if ! { cli1 "$d/lean.txt" lean --manifest "$d/m.json" --out "$d/pkg" "$d/d.ir.json" && grep -q " 0 not emitted" "$d/lean.txt"; }; then
    if [ -n "$rec" ] && grep -qF -- "$msg" "$d/lean.txt"; then
      echo "   note $tag $doc: lean fails as recorded ($(grep -m1 -F -- "$msg" "$d/lean.txt" | cut -c1-120))"
    else sed 's/^/   /' "$d/lean.txt" | head -5; fail "$doc: lean (every accepted method is emitted)"; fi
    continue
  fi
  if ! (cd "$d/pkg" && lake build < /dev/null > ../lake.txt 2>&1); then
    if [ -n "$rec" ] && grep -qF -- "$msg" "$d/lake.txt"; then
      echo "   note $tag $doc: lake build fails as recorded ($(grep -m1 -F -- "$msg" "$d/lake.txt" | cut -c1-120))"
    else grep -E "error" "$d/lake.txt" | head -8 | sed 's/^/   /'; fail "$doc: lake build"; fi
    continue
  fi
  if grep -q "warning:" "$d/lake.txt"; then grep "warning:" "$d/lake.txt" | head -5 | sed 's/^/   /'; fail "$doc: a warning in generated code"; continue; fi
  awk -F'\t' -v d="$doc" '$1 == d { print $2 }' "$tmp/docs/models.txt" | awk '!seen[$0]++' > "$d/methods.txt"
  n=0
  while read -r id; do
    n=$((n + 1))
    awk -F'\t' -v d="$doc" -v m="$id" '$1 == d && $2 == m { print $3 }' "$tmp/docs/models.txt" > "$d/in$n.ndjson"
    awk -F'\t' -v d="$doc" -v m="$id" '$1 == d && $2 == m { print $4 }' "$tmp/docs/models.txt" > "$d/want$n.txt"
    printf '%s\t%s\t%s\t%s\t%s\n' "$d/d.ir.json" "$d/pkg/.lake/build/bin/main" "$id" "$d/in$n.ndjson" "$d/got$n.txt" >> "$tmp/m5runs.tsv"
  done < "$d/methods.txt"
  echo "$doc" >> "$tmp/m5built.txt"
done < "$tmp/mdocs.txt"
if [ -s "$tmp/m5runs.tsv" ]; then runs "$tmp/m5runs.tsv"; fi
while read -r doc; do
  d="$tmp/m5/$doc"; rec="$(recof "$doc")"; tag="${rec%% *}"
  bad=0; n=0
  while read -r id; do
    n=$((n + 1))
    if cmp -s "$d/got$n.txt" "$d/want$n.txt"; then echo "   ok   $doc $id: $(wc -l < "$d/got$n.txt") outcome(s) as the text gives them"
    else echo "   want: $(cat "$d/want$n.txt")"; echo "   got:  $(cat "$d/got$n.txt" 2>/dev/null)"; head -3 "$d/got$n.txt.err" 2>/dev/null | sed 's/^/   /'; fail "$doc: the model of $id"; bad=1; fi
  done < "$d/methods.txt"
  if [ -n "$rec" ]; then
    # a builder may not edit expected/: a repair leaves the line stale (printed, no failure); the reviewer's next round removes it
    if [ "$bad" = 0 ]; then echo "   STALE $tag $doc: the package builds and every outcome is the text's; the reviewer removes the line from expected/emit-findings.txt"
    else fail "$tag $doc: the package builds now, but not every outcome is the text's"; fi
  fi
done < "$tmp/m5built.txt"

if [ "$fails" = 0 ]; then echo "M6-T4b review fixtures: all ok"; exit 0; fi
echo "M6-T4b review fixtures: FAILED ($fails)" >&2
exit 1
