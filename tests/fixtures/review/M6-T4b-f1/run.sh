#!/usr/bin/env bash
# Reviewer set for M6-T4b-f1 (docs/reviews/M6-T4b-f1.md, round 1): the typed junctions TJ0 to TJ4 and the bound TB of docs/ownership.md
# section 4, "Typed junctions", the write rule and 5.1 rule 4, on hand-written documents in the shapes the diff touches: a dead
# narrowing arm's first junction inside a loop body that continues (a01), inside an outline (a02), a switch case (a03) and a block
# left by a break (a04); a write before the arm's junction (a05); the narrowed local as an argument (a06) and as a receiver (a08);
# a value-class variant's arm (a07); live arguments whose paths go through a sibling-typed field (a09, a10); a constructor (a11).
# The judge is the text read a second time: tools/docs4bf1.py writes the documents and the reviewer's expectation for each
# (expect.txt), and review/M6-T4b's tools/Judge4b.java runs the product's validator, reader, writer and checker over them in one JVM;
# its tools/judge4b.py reads the result against the expectations (expected/findings.txt records disagreements; none), and
# expected/judge.txt pins the product's answers byte for byte. Check 2: the four control-flow documents through bin/achates check,
# lean, lake build and run, every outcome as the text gives it (models.txt).
# Usage:
#   tests/fixtures/review/M6-T4b-f1/run.sh [<repo root>]     (default: the current directory)
# PIN=1 rewrites expected/judge.txt (the reviewer, never the gate). About 45 CPU s alone by the shell's count (merge step (e), six model documents). Needs python3, java, javac (the pinned
# JDK 21), the CLI's install and lean/ with its library built (the gate's Lean step).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac lake; do command -v "$t" > /dev/null || { echo "M6-T4b-f1 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T4b-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit; do ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T4b-f1 review: FAIL no $j jar in $lib" >&2; exit 1; }; done
t4b="$here/../M6-T4b/tools"
for f in docs4b.py Judge4b.java judge4b.py; do [ -f "$t4b/$f" ] || { echo "M6-T4b-f1 review: FAIL no $t4b/$f" >&2; exit 1; }; done
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xshare:auto)

echo "== 1. the documents (tools/docs4bf1.py) through review/M6-T4b's Judge4b.java, against the expectations and the pin (expected/judge.txt)"
# C2-T1t: the tool's own exit, from the pipe's first place (with no pipefail `| sed ... || fail` read sed's status, never the tool's)
python3 "$here/tools/docs4bf1.py" "$tmp/docs" | sed 's/^/   /'; st=("${PIPESTATUS[@]}")
[ "${st[0]}" = 0 ] && [ "${st[1]}" = 0 ] || fail "docs4bf1.py (exit ${st[0]}; sed ${st[1]})"
mkdir -p "$tmp/cls"
javac "${jvm[@]/#/-J}" -nowarn -cp "$lib/*" -d "$tmp/cls" "$t4b/Judge4b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M6-T4b-f1 review: FAIL the driver does not compile" >&2; exit 1; }
java "${jvm[@]}" -cp "$tmp/cls:$lib/*" achates.own.Judge4b "$tmp/docs" > "$tmp/judge.txt" 2> "$tmp/judge.err" || { cat "$tmp/judge.err"; fail "the driver"; }
if python3 "$t4b/judge4b.py" "$tmp/judge.txt" "$tmp/docs/expect.txt" "$here/expected/findings.txt" > "$tmp/cmp.txt" 2>&1; then sed 's/^/   /' "$tmp/cmp.txt"
else sed 's/^/   /' "$tmp/cmp.txt"; fail "the expectations (see above)"; fi
if [ "${PIN:-}" = 1 ]; then cp "$tmp/judge.txt" "$here/expected/judge.txt"; echo "   pinned expected/judge.txt"; fi
if cmp -s "$tmp/judge.txt" "$here/expected/judge.txt"; then echo "   ok   the product's answers are expected/judge.txt byte for byte"
else diff "$here/expected/judge.txt" "$tmp/judge.txt" | head -40 | sed 's/^/   /'; fail "the product's answers differ from expected/judge.txt (read the diff; PIN=1 rewrites it)"; fi

echo "== 2. the model documents (four control-flow shapes; b01 and b02 since merge step (e)): check, lean, lake build and run; every outcome as the text's meaning gives it (models.txt)"
cut -f1 "$tmp/docs/models.txt" | awk 'NF && !seen[$0]++' > "$tmp/mdocs.txt"
while read -r doc; do
  d="$tmp/m/$doc"; mkdir -p "$d"; cp "$tmp/docs/$doc.ir.json" "$d/d.ir.json"
  if ! { "$root/bin/achates" check --out "$d/m.json" "$d/d.ir.json" < /dev/null > "$d/check.txt" 2>&1 && grep -q " 0 rejected" "$d/check.txt"; }; then
    sed 's/^/   /' "$d/check.txt" | head -5; fail "$doc: check (every method is accepted)"; continue
  fi
  if ! { "$root/bin/achates" lean --manifest "$d/m.json" --out "$d/pkg" "$d/d.ir.json" < /dev/null > "$d/lean.txt" 2>&1 && grep -q " 0 not emitted" "$d/lean.txt"; }; then
    sed 's/^/   /' "$d/lean.txt" | head -5; fail "$doc: lean (every accepted method is emitted)"; continue
  fi
  if ! (cd "$d/pkg" && lake build < /dev/null > ../lake.txt 2>&1); then grep -E "error" "$d/lake.txt" | head -8 | sed 's/^/   /'; fail "$doc: lake build"; continue; fi
  if grep -q "warning:" "$d/lake.txt"; then grep "warning:" "$d/lake.txt" | head -5 | sed 's/^/   /'; fail "$doc: a warning in generated code"; continue; fi
  awk -F'\t' -v d="$doc" '$1 == d { print $2 }' "$tmp/docs/models.txt" | awk '!seen[$0]++' > "$d/methods.txt"
  n=0
  while read -r id; do
    n=$((n + 1))
    awk -F'\t' -v d="$doc" -v m="$id" '$1 == d && $2 == m { print $3 }' "$tmp/docs/models.txt" > "$d/in$n.ndjson"
    awk -F'\t' -v d="$doc" -v m="$id" '$1 == d && $2 == m { print $4 }' "$tmp/docs/models.txt" > "$d/want$n.txt"
    "$root/bin/achates" run --ir "$d/d.ir.json" --lean-exe "$d/pkg/.lake/build/bin/main" --method "$id" --inputs "$d/in$n.ndjson" \
      --timeout 60000 --startup-timeout 120000 < /dev/null > "$d/got$n.txt" 2> "$d/got$n.err" || true
    if cmp -s "$d/got$n.txt" "$d/want$n.txt"; then echo "   ok   $doc $id: $(wc -l < "$d/got$n.txt") outcome(s) as the text gives them"
    else echo "   want: $(cat "$d/want$n.txt")"; echo "   got:  $(cat "$d/got$n.txt")"; head -3 "$d/got$n.err" | sed 's/^/   /'; fail "the model of $doc $id"; fi
  done < "$d/methods.txt"
done < "$tmp/mdocs.txt"

if [ "$fails" = 0 ]; then echo "M6-T4b-f1 review: all ok"; exit 0; fi
echo "M6-T4b-f1 review: FAILED ($fails)"; exit 1
