#!/usr/bin/env bash
# Reviewer set for M6-T4e (a node of a closed class tree at the boundary, after promise v4; docs/reviews/M6-T4e.md, the reviewer step
# before round 1): group B's review set (plan/M6-tasks.md, "Waiting lines at the switch"; STATUS.md's waiting line
# `tests/fixtures/review/M6-T4e/` holds its parts until group B's activation). Usage, from anywhere:
#   tests/fixtures/review/M6-T4e/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property (docs/ownership.md 3.1, "The boundary (promise v4)"; docs/naming.md, "Node boundaries (promise v4)"; docs/value-format.md
# 15; docs/fixture-format.md 9.1; promise v4's node row of same-behavior.md section 2): a supported node is a type at a parameter (`this`
# included), a result and a field; its value is the exact variant, so the model and the JVM agree on the class as well as the fields
# (two variants with no field are two values); the input builder makes a node parameter as each variant in turn; and what the text
# still refuses stays refused for its own reason (the two fresh roots at a join, AMBIGUOUS_PATH; N14's repeated reads,
# UNSUPPORTED_INSN:checkcast). The two fixtures bring review/M6-T4a's boundary probe (kt/Seal4.kt: `retNode`, `H.s`, `fieldIs`, a
# node's own method) to M6-T4e's text, under kotlinc (Boundary4e.kt) and javac and ECJ (Boundary4eJ.java). Round 1 adds Round4e.kt
# (kotlinc: paths through boundary nodes, fresh variants moved into node fields, write-backs through node parameters, fields and `this`,
# nullable node boundaries, value and mixed trees, nested and `object` variants, review/M6-T4b's O17; and what the text still refuses:
# stale bindings to a node field, open trees) and Round4eJ.java (javac and ECJ: a node's static method and constructor, a callee's write
# through a node field, a node's methods calling each other, a variant's method selected for a node receiver).
# Checked here (written while the fixtures waited with group B, so --with-waiting; group B's activation, 70b2914af, made them active and
# wrote their goldens, and the flag judges the same files):
#   1. lint and `fixtures build` of the four fixtures (six units);
#   2. `achates evidence` on each: the headers' verdicts and reasons, and the differential (model against the JVM, inputs as 9.1 builds
#      them) of every ACCEPT part;
#   3. (round 3) the node paths that 9.1's default builder does not reach (depth 3; a node field's variant from its field seed), read on
#      the activation's stored rows: Round4e's deep (C under G.h.s), dag (YA holding ZV), callTake (both nodes WC), nulField (A at the
#      nullable field), mixT, asq, setS and Round4eJ's deepM (an inner node's second variant). tools/paths4e.py runs the differential's
#      own package (built by 2) on 49 hand lines and wants expected/paths4e.tsv's JVM outcomes byte for byte, with one plant; --deep runs
#      `achates jvm-run` on them again against the same pins.
# One JVM at a time, -XX:ActiveProcessorCount=1. About 27 CPU s on the branch alone (six Lean packages for the differential; 3 runs the
# built executables, under a second). No wall-clock limit.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in java javac; do command -v "$t" > /dev/null || { echo "M6-T4e review: FAIL $t is not on PATH" >&2; exit 1; }; done
"$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T4e review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
unset ACHATES_CACHE_BELOW     # 2 runs the differential afresh, so it builds the packages that 3 runs
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
achates() { "$root/bin/achates" "$@"; }

echo "== 1. lint and build (--with-waiting)"
achates fixtures lint --with-waiting "$here" > "$tmp/lint.txt" 2>&1
if grep -q '^4 fixture file(s), 4 valid, 0 error(s)' "$tmp/lint.txt"; then ok "lint: the four fixtures' headers"; else tail -5 "$tmp/lint.txt"; fail "lint"; fi
if achates fixtures build --with-waiting --out "$tmp/fx" --cache "$tmp/cache" "$here" > "$tmp/build.txt" 2>&1 \
   && grep -q '^6 built, .* 0 error(s)' "$tmp/build.txt"; then ok "build: 6 units (Boundary4e.kt and Round4e.kt under kotlinc, Boundary4eJ.java and Round4eJ.java under javac and ecj)"
else tail -5 "$tmp/build.txt"; fail "fixtures build"; fi

echo "== 2. achates evidence on each fixture (verdicts, reasons, the differential of the ACCEPT parts)"
for f in Boundary4e.kt:11 Boundary4eJ.java:20 Round4e.kt:54 Round4eJ.java:20; do
  n="${f##*:}"; f="${f%:*}"
  achates evidence --with-waiting --built "$tmp/fx" --cache "$tmp/cache" "$here/$f" > "$tmp/ev.txt" 2>&1
  s="$(grep '^evidence: ' "$tmp/ev.txt" | tail -1)"
  if [[ "$s" == "evidence: $n method(s) judged, $n pass, 0 pending, 0 fail,"* ]]; then ok "evidence $f: $s"
  else
    grep "^review/M6-T4e/\|^tests/fixtures/review/M6-T4e/\|^achates evidence:" "$tmp/ev.txt" | cut -c1-400 | head -12
    fail "evidence $f: ${s:-no evidence line} (wanted $n judged, $n pass)"
  fi
done

echo "== 3. the node paths that the default builder does not reach (docs/fixture-format.md 9.1), hand lines against the JVM's pinned outcomes"
jvm=(); [ "$deep" = 1 ] && jvm=(--jvm "$tmp/fx")
python3 "$here/tools/paths4e.py" "${jvm[@]}" "$root" "$here/expected/paths4e.tsv" > "$tmp/paths.txt" 2>&1; rc=$?
while IFS= read -r l; do
  case "$l" in
    "ok   "*) ok "${l#ok   }" ;;
    "FAIL "*) fail "${l#FAIL }" ;;
    *) echo "     $l" ;;
  esac
done < "$tmp/paths.txt"
[ "$rc" = 0 ] || grep -q '^FAIL ' "$tmp/paths.txt" || fail "tools/paths4e.py exited $rc"

echo "M6-T4e review: $oks ok, $fails failed"
[ "$fails" = 0 ]
