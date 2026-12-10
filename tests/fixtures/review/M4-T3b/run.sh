#!/usr/bin/env bash
# Reviewer fixtures for M4-T3b (docs/ownership.md section 6.1: the active fixture parts and their evidence for every rule).
# Usage, from anywhere:
#   tests/fixtures/review/M4-T3b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (plan/M4-tasks.md, M4-T3b, "Review"): every name the index gives exists, covers its rule, and has a passing
# result; and what the text of 6.1 says about them holds (docs/fixture-format.md sections 3 to 6 and 12.1). Kept true by:
#   1. tools/index3b.py, a second reading of 6.1 from the text alone: the rows against the rules of section 6; each link and
#      path; each cited file's header parsed here (fixture-format 2 to 4), its compilers, the parts the reference names
#      (`::` selectors exactly, or every part), active (3.1), verdict, evidence, `rule:` token; each REJECT part's codes against
#      the codes section 6 gives its rule; the judged methods under each compiler resolved here from the class files of the
#      build (section 4) and equal to the listing's; each method's saved result (12.1): verdict, manifest status, reasons by
#      3.2, kinds, `pass`, a witness with an activation and, for a sharing code, a check that 6.1 names for it; every rule:
#      requirement of plan/coverage.toml's M3 and M4 tables with a cited part in its language; the prose's named cases; each
#      cited ACCEPT reference with a method whose IR golden shows the construct its rule accepts (tools/constructs.py); the
#      M4-F9 leaf entries cited;
#   2. power: 17 tables planted in memory (a verdict, a kind, a path, a link, a selector dropped or added, a row dropped, a
#      part of another rule, a part with the token and another rule's code, a reference with no construct, a leaf entry left
#      out) and 10 saved results planted as read (a kind failing, a method missing, the wrong monitor check, an accept
#      rejected, an extra code, no activation, other kinds, another fixture's head, a rejected callee accepted, and since
#      M6-T1e a part the prose says is accepted saved as rejected): each must be reported; and each construct predicate must
#      reject at least 10 ACCEPT references of other rules;
#   3. --deep only: `achates evidence` on every cited file with an empty memo store (the results are recomputed, not read)
#      must pass and equal the saved ones, and the differential of every cited ACCEPT method must have rows.
# Needs python3 and bin/achates, and the class files of `achates fixtures build --out build/fixtures` (the gate's build; a run
# alone builds the cited fixtures it finds missing). A few CPU s in the gate; --deep about 6 CPU min.
# Floors (each "at least" below) are the counts of the text when they were pinned, so that a row or a part dropped is reported.
# Since M5-T2-f1 (2026-10-20): J6 asks L38's flow at step 3 only, so the Kotlin twins OwnStaticArrayWrite.kt and
# OwnStaticArrayWriteNested.kt (the object's <clinit> builds INSTANCE: CLINIT_SIDE_EFFECT at step 1, evidence none) left 6.1's
# statics row; read before and after by name (docs/reviews/M5-T2-f1.md, "The floors of review/M4-T3b after F1"), the difference is
# those two files, their three parts (write, bump; write), the three kotlinc results and two result files, nothing else: 140, 347, 585
# became 138, 344, 582, and --deep's 597 methods and 212 results 594 and 210. The differential's 393 ACCEPT methods did not move.
# With M6-T1e's four files (below): --deep's methods 594 - 15 + 26 = 605 (the four files out: 3 + 2 parts under two compilers, 3 + 2
# under kotlinc; in: 3 + 7 and 3 + 3), the result files 210 - 6 + 6 = 210, and the differential's ACCEPT methods 393 + 6 = 399
# (OwnMaybeNullEscape first and sameGroup, Java under two compilers and Kotlin; every other part of the four files in is REJECT, and the
# four out had no ACCEPT part on main).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

command -v python3 > /dev/null || { echo "M4-T3b review: FAIL python3 is not on PATH" >&2; exit 1; }
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M4-T3b review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M4-T3b review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export PYTHONDONTWRITEBYTECODE=1 PYTHONPATH="$here/tools"
py=(python3 "$here/tools/index3b.py" "$root")

# The cited files (tests/fixtures/<path> of each link of the table), and their class files: the gate's build has them.
python3 - "$root" > "$tmp/cited.txt" <<'EOF'
import os, sys
sys.path.insert(0, os.environ["PYTHONPATH"])
import index3b
own = open(os.path.join(sys.argv[1], "docs/ownership.md"), encoding="utf-8").read()
rows, _, _ = index3b.parse_table(own)
for p in sorted({p for r in rows for refs in (r[2], r[3]) for p, _, _ in refs}):
    print("tests/fixtures/" + p)
EOF
mapfile -t cited < "$tmp/cited.txt"
[ "${#cited[@]}" -ge 138 ] || fail "the table cites ${#cited[@]} files (wanted at least 138, M4-T3b; M5-T2-f1)"
missing=()
for f in "${cited[@]}"; do
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  [ -f "$root/$f" ] || continue
  case "$rel" in
    java/*) [ -d "$root/build/fixtures/javac/$stem" ] && [ -d "$root/build/fixtures/ecj/$stem" ] || missing+=("$root/$f") ;;
    kotlin/*) [ -d "$root/build/fixtures/kotlinc/$stem" ] || missing+=("$root/$f") ;;
  esac
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --root "$root" --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 \
    || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} cited fixture(s)"; }
fi
"$achates" fixtures list --root "$root" --json > "$tmp/list.json" 2> "$tmp/list.err" \
  || { cat "$tmp/list.err"; echo "M4-T3b review: FAIL achates fixtures list --json" >&2; exit 1; }

echo "== 1. docs/ownership.md 6.1 against the headers, the build, the saved results, coverage.toml and the IR goldens"
"${py[@]}" "$tmp/list.json" > "$tmp/index.txt" 2>&1; rc=$?
grep -E '^(ok|FAIL) ' "$tmp/index.txt" | sed 's/^/     /'
summary="$(grep '^index: ' "$tmp/index.txt" | tail -1)"
counts="$(grep -o '[0-9]* paths, [0-9]* parts, [0-9]* compiler-method results' "$tmp/index.txt" | head -1)"
# The floors are the counts of the text. M6-T1e's repair of 6.1 (F1): the nonnull-params and callee-models REJECT rows cite OwnCalleeRow
# wrap, wrapTwice and OwnMaybeNullEscape passMaybe (Java), storeMaybe (Kotlin) where they cited OwnMaybeNullUse may, testedFirst and
# OwnCalleeRejected g, h: 12 compiler-method results (4 + 2, 4 + 2) became 9 (4 + 2, 2 + 1), 8 parts 6, the 4 files 4 others. With
# M5-T2-f1's twins (above) the merged text reads 138, 344, 579, read by name against each side (docs/reviews/M6-T1e.md, "Merge step (d)").
if [ "$rc" = 0 ] && [[ "$summary" =~ ^index:\ ([0-9]+)\ rows,\ ([0-9]+)\ checks,\ 0\ FAIL$ ]] && [ "${BASH_REMATCH[1]}" -ge 32 ] \
   && [[ "$counts" =~ ^([0-9]+)\ paths,\ ([0-9]+)\ parts,\ ([0-9]+)\ compiler ]] && [ "${BASH_REMATCH[1]}" -ge 138 ] \
   && [ "${BASH_REMATCH[2]}" -ge 344 ] && [ "${BASH_REMATCH[3]}" -ge 579 ]; then ok "every cited part holds ($summary; $counts)"
else tail -3 "$tmp/index.txt"; fail "the index: exit $rc, '$summary', '$counts' (wanted 0 FAIL, at least 32 rows, 138 paths, 344 parts, 579 results; M5-T2-f1, M6-T1e)"; fi

echo "== 2. power: planted tables and results, and the construct predicates"
"${py[@]}" "$tmp/list.json" --plant --power > "$tmp/power.txt" 2>&1; rc=$?
grep '^power \|^MISSED' "$tmp/power.txt" | sed 's/^/     /'
tables="$(grep ' planted tables reported$' "$tmp/power.txt" | tail -1)"
results="$(grep ' planted results reported$' "$tmp/power.txt" | tail -1)"
preds="$(grep '^predicate power: ' "$tmp/power.txt" | tail -1)"
if [[ "$tables" =~ ^([0-9]+)\ of\ ([0-9]+)\ planted ]] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] && [ "${BASH_REMATCH[2]}" -ge 17 ]; then ok "power: $tables"
else fail "power: '$tables' (wanted every plant reported, at least 17)"; fi
if [[ "$results" =~ ^([0-9]+)\ of\ ([0-9]+)\ planted ]] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] && [ "${BASH_REMATCH[2]}" -ge 10 ]; then ok "power: $results"
else fail "power: '$results' (wanted every plant reported, at least 10)"; fi
if [ "$preds" = "predicate power: 0 of 15 predicates reject fewer than 10 other references" ]; then ok "$preds"
else fail "construct predicates: '$preds'"; fi

if [ "$deep" = 1 ]; then
  echo "== 3. --deep: the cited files' evidence recomputed with an empty memo store, and their differential rows"
  cache="$tmp/cache"
  "$achates" evidence --root "$root" --cache "$cache" "${cited[@]/#/$root/}" > "$tmp/ev.txt" 2>&1; rc=$?
  ev="$(grep '^evidence: ' "$tmp/ev.txt" | tail -1)"; eq="$(grep '^evidence results: ' "$tmp/ev.txt" | tail -1)"
  if [ "$rc" = 0 ] && [[ "$ev" =~ ^evidence:\ ([0-9]+)\ method\(s\)\ judged,\ ([0-9]+)\ pass,\ 0\ pending,\ 0\ fail ]] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] \
     && [ "${BASH_REMATCH[1]}" -ge 605 ] && [[ "$eq" =~ ^evidence\ results:\ ([0-9]+)\ equal\ to\ tests/fixtures/expected/evidence,\ 0\ differ ]] && [ "${BASH_REMATCH[1]}" -ge 210 ]; then
    ok "fresh evidence of the cited files ($ev; $eq)"
  else tail -5 "$tmp/ev.txt"; fail "fresh evidence of the cited files: exit $rc, '$ev', '$eq' (wanted every method pass, at least 605, and at least 210 results equal; M5-T2-f1, M6-T1e)"; fi
  "$achates" diff --root "$root" --cache "$cache" --method=all --generated=0 "${cited[@]/#/$root/}" > "$tmp/diff.txt" 2>&1; rc=$?
  # the totals line, by its form: since M5-deeprow-f2 (804a84dc) a line of timeouts, crashes and rows not run follows it (each of
  # those makes its method FAIL, so "0 fail" still covers them)
  total='^[0-9]+ method\(s\) in [0-9]+ unit\(s\): '
  totals="$(grep -cE "$total" "$tmp/diff.txt")"; last="$(grep -E "$total" "$tmp/diff.txt" | head -1)"
  zero="$(awk '$1 == "pass" && $2 + 0 < 1' "$tmp/diff.txt" | wc -l)"
  low="$(awk '$1 == "pass" && $2 + 0 < 2 && $0 !~ /#[^ ]*\(\)/' "$tmp/diff.txt" | wc -l)"
  # one line per method, else the two counts above read nothing (Report prints them up to METHOD_LINES methods, then by unit)
  lines="$(awk '$1 == "pass"' "$tmp/diff.txt" | wc -l)"
  if [ "$rc" = 0 ] && [ "$zero" = 0 ] && [ "$low" = 0 ] && [ "$totals" = 1 ] && [[ "$last" =~ ^([0-9]+)\ method\(s\).*\ 0\ fail,\ 0\ not\ modeled,\ 0\ error ]] && [ "${BASH_REMATCH[1]}" -ge 399 ] \
     && [ "$lines" = "${BASH_REMATCH[1]}" ]; then
    ok "differential rows of the cited ACCEPT methods ($last; $(tail -1 "$tmp/diff.txt"))"
  else tail -3 "$tmp/diff.txt"; fail "differential of the cited files: exit $rc, $zero with no row, $low with parameters and under 2 rows, $lines method line(s), $totals totals line(s), '$last'"; fi
fi

if [ "$fails" -gt 0 ]; then echo "M4-T3b review: $fails FAIL"; exit 1; fi
echo "M4-T3b review: all ok"
