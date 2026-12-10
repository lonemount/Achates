#!/usr/bin/env bash
# Reviewer fixtures for M8-T3c (lean/ProofRegression: dotPrefix_exnFree, search_exnFree, search_loopInv, triSum_loopInv).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T3c/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake, javac and java on PATH.
#
# The property: each statement is its template's schema with the holes filled (docs/promise/proof-templates.md 3.1, 3.2),
# and says what its name and the target's sentence (tests/fixtures/proof-targets.md) say: each exnFree's pre is the weakest
# (the model returns on no input outside it), searchPost pins a negative answer and makes a found key nonnegative, and on
# the JVM's runs each pre and post agree with what the Java methods do.
#
# The proof modules and the models they import are compiled from source into a private olean directory, first on
# LEAN_PATH, so the set never runs Lake on ProofRegression beside the gate's `proofs` step and reads no olean it writes.
#   lean/ReviewM8T3c/Cmd.lean       the check commands (#review_stmt, #review_witness, #review_closure, #review_axioms)
#   lean/ReviewM8T3c/Stmt.lean      each statement against the reviewer's instance of its schema; witnesses; constants reached
#   lean/ReviewM8T3c/Read.lean      the readings the oracle module needs (decide for searchPost; pairSum's closed form)
#   lean/ReviewM8T3c/Meaning.lean   the reviewer's theorems about each pre and post
#   java/Oracle3c.java              the JVM's runs, written as a Lean module of `decide`s (expected/Oracle.lean), compiled
# REVIEW_M8T3C_SRC=<dir> reads the proof modules from <dir> instead of <root>/lean/ProofRegression (a planted copy).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
src="${REVIEW_M8T3C_SRC:-$root/lean/ProofRegression}"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
mods=(AlgoPrecondition AlgoBinSearch AlgoNestedLoops)
proofs=(AlgoPreconditionDotPrefix AlgoBinSearchSearch AlgoNestedLoopsTriSum)

if grep -nE '\b(sorry|sorryAx|admit|native_decide|ofReduceBool)\b|^[[:space:]]*(private |protected )?axiom\b' "$here"/lean/ReviewM8T3c/*.lean "$here"/java/*.java; then
  echo "M8-T3c review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T3c review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp="$( cd "$root/lean" && lake env printenv LEAN_PATH )" || { echo "M8-T3c review: FAIL lake env" >&2; exit 1; }
# One module to an olean under $tmp/olean: plain lean, $tmp/olean first, so that every ProofRegression module is the one compiled here.
lean_mod() {  # <source root> <module path without .lean>
  mkdir -p "$tmp/olean/$(dirname "$2")"
  ( cd "$root/lean" && LEAN_PATH="$tmp/olean:$lp" lean -R "$1" -o "$tmp/olean/$2.olean" "$1/$2.lean" )
}
mkdir -p "$tmp/src/ProofRegression"
cp -R "$root/lean/ProofRegression/Models" "$tmp/src/ProofRegression/Models"
for p in "${proofs[@]}"; do cp "$src/$p.lean" "$tmp/src/ProofRegression/$p.lean"; done
for m in "${mods[@]}"; do
  for f in Types Consts Funs; do
    if ! lean_mod "$tmp/src" "ProofRegression/Models/java/tricky/$m/$f" > "$tmp/model.txt" 2>&1; then
      echo "M8-T3c review: FAIL the model $m/$f does not build:" >&2; sed -n '1,20p' "$tmp/model.txt" >&2; exit 1
    fi
  done
done
for p in "${proofs[@]}"; do
  if ! lean_mod "$tmp/src" "ProofRegression/$p" > "$tmp/proof.txt" 2>&1; then
    echo "M8-T3c review: FAIL ProofRegression/$p.lean does not build:" >&2; sed -n '1,20p' "$tmp/proof.txt" >&2; exit 1
  fi
done

# The reviewer's modules: Cmd, Read (the oracle module imports it), Meaning, Stmt. Any message (a warning too) fails.
for r in Cmd Read Meaning Stmt; do
  if ! lean_mod "$here/lean" "ReviewM8T3c/$r" > "$tmp/$r.txt" 2>&1 || [ -s "$tmp/$r.txt" ]; then
    echo "M8-T3c review: FAIL lean/ReviewM8T3c/$r.lean:" >&2; sed -n '1,40p' "$tmp/$r.txt" >&2; fail=1
  fi
done

# The JVM's runs: the fixture classes by javac, the driver writes the oracle module; it must be expected/Oracle.lean and build.
mkdir -p "$tmp/classes" "$tmp/oracle/ReviewM8T3c"
if ! javac -nowarn -d "$tmp/classes" $(for m in "${mods[@]}"; do echo "$root/tests/fixtures/java/tricky/$m.java"; done) \
    "$here/java/Oracle3c.java" > "$tmp/javac.txt" 2>&1; then
  echo "M8-T3c review: FAIL javac:" >&2; sed -n '1,20p' "$tmp/javac.txt" >&2; fail=1
elif ! java -cp "$tmp/classes" Oracle3c > "$tmp/oracle/ReviewM8T3c/Oracle.lean" 2> "$tmp/oracle.err"; then
  echo "M8-T3c review: FAIL the JVM's runs differ from the target's sentences:" >&2; sed -n '1,20p' "$tmp/oracle.err" >&2; fail=1
else
  if ! cmp -s "$tmp/oracle/ReviewM8T3c/Oracle.lean" "$here/expected/Oracle.lean"; then
    echo "M8-T3c review: FAIL the oracle module differs from expected/Oracle.lean:" >&2
    diff "$here/expected/Oracle.lean" "$tmp/oracle/ReviewM8T3c/Oracle.lean" | sed -n '1,20p' >&2; fail=1
  fi
  if ! lean_mod "$tmp/oracle" "ReviewM8T3c/Oracle" > "$tmp/Oracle.txt" 2>&1 || [ -s "$tmp/Oracle.txt" ]; then
    echo "M8-T3c review: FAIL the JVM's runs against the statements' pre and post (expected/Oracle.lean):" >&2
    sed -n '1,40p' "$tmp/Oracle.txt" >&2; fail=1
  fi
fi

if [ "$fail" = 0 ]; then echo "M8-T3c review: ok"; exit 0; fi
echo "M8-T3c review: FAILED" >&2; exit 1
