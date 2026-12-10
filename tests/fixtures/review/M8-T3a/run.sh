#!/usr/bin/env bash
# Reviewer fixtures for M8-T3a (lean/ProofRegression/{GcdIter,GcdRec,WrapSum,GcdSubtract}.lean: funCorrect for gcd, iterative and
# recursive, and for a wrapping sum; equivModel of the subtraction gcd against `euclid`, a Euclid gcd of the statement's module).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T3a/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake, java, javac and python3 on PATH.
#
# The property (docs/promise/proof-templates.md v6, sections 2 to 5; the M8 task list, M8-T3a, the reviewer's list): each of the four
# statements is its template's schema with the holes of the review request (its table "The four statements", round 2's `fn`), and
# says what its name says about the Java method: at every input of its `pre` the method's result is the theorem's (the spec's value,
# or what `euclid` computes through the equivalence); `euclid` does its own work. The keys: this set names no left-out path of the
# gate (REVIEW_LEFT_OUT), so its memo key leaves them out.
#
# 0. lean/ReviewM8T3a/Euclid.lean, the reviewer's own proof: `euclid a b` is Nat.gcd of the values, for every a b; with the
#    equivalence and gcdEuclid_correct, the Java methods gcdEuclid and gcdSubtract agree on positive ints (the theorem's name).
# 1. lean/ReviewM8T3a/Pins.lean: each theorem's type is the reviewer's instance of the schema, term for term after beta reduction and
#    `match` auxiliaries unfolded, and its achates_template names the template; `euclid`'s equation is pinned, and nothing `euclid`
#    is built from is a model's or another suite file's constant.
# 2. tools/Oracle3a.java runs gcdEuclid, RecursionGcd.gcd, gcdSubtract and AlgoWrapSum.sum (javac, from tests/fixtures/java/tricky/)
#    on edge and seeded inputs inside `pre` and prints, per input, a Lean example that gets the JVM's result from the theorem: its
#    `pre` by decide, its spec's value by decide (gcdSubtract's through the equivalence and step 0). All must build.
# 3. Controls: the oracle's line with a result one off (gcdEuclid and gcdSubtract), and its line at (4, -6), outside `pre`, must not
#    build, so that step 2 can fail. Steps 2 and 3 need step 0's module and are skipped (the set failed) without it.
#
# The ProofRegression modules the four files import are compiled here, into a scratch olean directory that comes first on LEAN_PATH
# (Lean takes a package's modules from the first entry that has its directory), so the set never reads or writes lean/.lake's
# ProofRegression while the gate's `make proofs` builds it. AchatesExec and AchatesProof are lean/.lake's (`lake build AchatesProof`).
# About 15 CPU s: fourteen small lean runs, five lean checks, one javac, one JVM.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
say() { echo "M8-T3a review: $*" >&2; }
for t in lake java javac python3; do command -v "$t" > /dev/null || { say "FAIL $t is not on PATH"; exit 1; }; done

if grep -nwE 'sorry|sorryAx|axiom|native_decide' "$here"/lean/ReviewM8T3a/*.lean; then say "FAIL a forbidden word in a fixture"; fail=1; fi

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  say "FAIL lake build AchatesProof"; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp="$tmp/olean:$(cd "$root/lean" && lake env printenv LEAN_PATH)" || { say "FAIL lake env"; exit 1; }
# elan picks the toolchain from lean/lean-toolchain: every lean runs from lean/.
lean_in() { ( cd "$root/lean" && LEAN_PATH="$lp" lean "$@" ); }

# The ProofRegression modules the four theorems' files import, dependencies first.
python3 -I - "$root/lean" ProofRegression.GcdIter ProofRegression.GcdRec ProofRegression.WrapSum ProofRegression.GcdSubtract \
    > "$tmp/modules.txt" 2> "$tmp/modules.err" <<'PY' || { say "FAIL the import closure:"; cat "$tmp/modules.err" >&2; exit 1; }
import os, re, sys
base, roots = sys.argv[1], sys.argv[2:]
order, seen = [], set()
def visit(m):
    if m in seen: return
    seen.add(m)
    path = os.path.join(base, *m.split('.')) + '.lean'
    for line in open(path, encoding='utf-8'):
        g = re.match(r'import\s+(\S+)\s*$', line)
        if g and g.group(1).startswith('ProofRegression.'): visit(g.group(1))
    order.append(m)
for r in roots: visit(r)
print('\n'.join(order))
PY
while IFS= read -r m; do
  rel="${m//.//}"
  mkdir -p "$tmp/olean/$(dirname "$rel")"
  if ! lean_in -R "$root/lean" -o "$tmp/olean/$rel.olean" "$root/lean/$rel.lean" > "$tmp/mod.txt" 2>&1; then
    say "FAIL $m does not build:"; sed -n '1,30p' "$tmp/mod.txt" >&2; exit 1
  fi
done < "$tmp/modules.txt"

# 0. The reviewer's module: what `euclid` (gcdSubtract_eq_gcdEuclid's fn) computes, and the name's reading; steps 2 and 3 need it.
mkdir -p "$tmp/olean/ReviewM8T3a"
euclid=1
if ! lean_in -R "$here/lean" -o "$tmp/olean/ReviewM8T3a/Euclid.olean" "$here/lean/ReviewM8T3a/Euclid.lean" > "$tmp/euclid.txt" 2>&1; then
  say "FAIL 0 (ReviewM8T3a.Euclid: euclid is not Euclid's gcd, or gcdEuclid and gcdSubtract do not follow; steps 2 and 3 skipped):"
  sed -n '1,30p' "$tmp/euclid.txt" >&2; fail=1; euclid=0
fi

# 1. The pins.
if ! lean_in "$here/lean/ReviewM8T3a/Pins.lean" > "$tmp/pins.txt" 2>&1; then
  say "FAIL 1 (pins):"; sed -n '1,40p' "$tmp/pins.txt" >&2; fail=1
elif [ "$(grep -c '^pinned ' "$tmp/pins.txt")" != 4 ] || [ "$(grep -c '^equation ' "$tmp/pins.txt")" != 1 ] \
    || [ "$(grep -c '^own ' "$tmp/pins.txt")" != 1 ]; then
  say "FAIL 1 (pins): want four 'pinned' lines, one 'equation' and one 'own':"; cat "$tmp/pins.txt" >&2; fail=1
fi

# 2. The JVM's results from the theorems.
mkdir -p "$tmp/cls"
if ! javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -d "$tmp/cls" \
    "$root"/tests/fixtures/java/tricky/{AlgoGcdIter,RecursionGcd,AlgoWrapSum}.java "$here/tools/Oracle3a.java" > "$tmp/javac.txt" 2>&1; then
  say "FAIL javac:"; cat "$tmp/javac.txt" >&2; exit 1
fi
jvm() { java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xss8m -cp "$tmp/cls" Oracle3a "$@"; }
header='import ProofRegression.GcdIter
import ProofRegression.GcdRec
import ProofRegression.WrapSum
import ProofRegression.GcdSubtract
import ReviewM8T3a.Euclid'
if [ "$euclid" = 1 ]; then
  if ! jvm > "$tmp/oracle.lines" 2> "$tmp/oracle.err"; then say "FAIL the oracle:"; cat "$tmp/oracle.err" >&2; exit 1; fi
  n="$(grep -c '^example : ' "$tmp/oracle.lines")"
  for k in AlgoGcdIter.gcdEuclid RecursionGcd.gcd AlgoGcdIter.gcdSubtract AlgoWrapSum.sum; do
    c="$(grep -c "^example : _root_\.tricky\.$k " "$tmp/oracle.lines")"
    [ "$c" -ge 20 ] || { say "FAIL 2: only $c lines for $k"; fail=1; }
  done
  { echo "$header"; cat "$tmp/oracle.lines"; } > "$tmp/Oracle.lean"
  if ! lean_in "$tmp/Oracle.lean" > "$tmp/oracle.txt" 2>&1 || grep -q 'error' "$tmp/oracle.txt"; then
    say "FAIL 2: a theorem does not give the JVM's result at an input of its pre (the line numbers are $tmp/Oracle.lean's, header 5 lines):"
    grep -A6 'error' "$tmp/oracle.txt" | sed -n '1,40p' >&2
    grep -oE 'Oracle\.lean:[0-9]+' "$tmp/oracle.txt" | sort -u | head -5 | while IFS=: read -r _ l; do sed -n "${l}p" "$tmp/Oracle.lean" | cut -c1-240 >&2; done
    fail=1
  fi

  # 3. The controls.
  if ! jvm control > "$tmp/control.lines" 2> "$tmp/control.err" || [ "$(grep -c '^example : ' "$tmp/control.lines")" != 3 ]; then
    say "FAIL the oracle's controls:"; cat "$tmp/control.err" "$tmp/control.lines" >&2; fail=1
  else
    i=0
    while IFS= read -r line; do
      i=$((i + 1)); { echo "$header"; echo "$line"; } > "$tmp/Control$i.lean"
      if lean_in "$tmp/Control$i.lean" > "$tmp/control$i.txt" 2>&1 || ! grep -q 'Tactic `decide` proved that the proposition' "$tmp/control$i.txt"; then
        say "FAIL 3: control $i built, or failed for another reason than decide (step 2 could not fail): $line"; cat "$tmp/control$i.txt" >&2; fail=1
      fi
    done < "$tmp/control.lines"
  fi
fi

if [ "$fail" = 0 ]; then echo "M8-T3a review: ok ($n JVM results from the four theorems, 4 statements pinned)"; exit 0; fi
say "FAILED"; exit 1
