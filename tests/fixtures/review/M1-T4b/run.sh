#!/usr/bin/env bash
# Reviewer fixtures for M1-T4b (AchatesExec/Bridge/Json.lean: the value format's reader and writer).
# Usage, from anywhere:
#   tests/fixtures/review/M1-T4b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script
# (scripts/gate.sh, review_fixtures). Needs lake, javac and java on PATH (the agent image has all three).
#
# 1. Vectors.lean: all lines of tests/values/achates-value-0.1.ndjson and, since M3-T16b, of achates-value-0.1-m3.ndjson
#    through the bridge (the files are read with Lean.Json, never with the reader under test).
# 2. Props.lean: the typed layer resolves exactly the products a generated Main may write; every predefined
#    JExn is printable; round trips at the edges and on seeded values against a from-scratch decimal text;
#    isClassName against the format's grammar on every short string; whitespace in every position; the
#    20-character rule.
# 3. Diff.{java,lean}: the Java codec (frontend/value, compiled here from its sources) and the bridge give the
#    same verdict and the same canonical text on cases.tsv (hand-picked) and on GEN_N seeded generated lines;
#    known-diff.tsv lists the lines on which the two differ by design, and the formerly different lines fixed by
#    M2-T10, each with the verdict of each side, and since M3-T16a the lines of B, S, C and array signatures, whose
#    verdict is written from docs/value-format.md and required of both sides (the bridge reads them since M3-T16b;
#    the M3-T16b review's set, ../M3-T16b/, holds the differential over those types). cases.tsv and the generator stay
#    on the M1 types, so that the seed gives the lines it gave since M1.
# 4. Stress.lean: long and deep lines, verdict and time.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
GEN_N="${GEN_N:-20000}"
GEN_SEED="${GEN_SEED:-20260930}"

lean_run() { ( cd "$root/lean" && lake env lean "$@" ); }

if grep -n 'sorry' "$here"/*.lean; then
  echo "M1-T4b review: FAIL sorry in a fixture" >&2; fail=1
fi

# 0. Build what the fixtures import.
if ! ( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M1-T4b review: FAIL lake build AchatesExec AchatesProof" >&2; cat "$tmp/build.txt" >&2; exit 1
fi

# 1. The vector files (the M1 file had 183 lines at review time, the M3 file 135).
for vf in "achates-value-0.1.ndjson 183" "achates-value-0.1-m3.ndjson 135"; do
  set -- $vf
  if lean_run --run "$here/Vectors.lean" "$root/tests/values/$1" "$2" > "$tmp/vectors.txt" 2>&1; then
    echo "$1: $(tail -1 "$tmp/vectors.txt")"
  else
    echo "M1-T4b review: FAIL Vectors.lean on $1:" >&2; cat "$tmp/vectors.txt" >&2; fail=1
  fi
done

# 2. Properties.
if lean_run "$here/Props.lean" > "$tmp/props.txt" 2>&1; then
  echo "M1-T4b review: Props.lean ok"
else
  echo "M1-T4b review: FAIL Props.lean:" >&2; grep -v '^Hint\|^$' "$tmp/props.txt" | sed "s|$here/||" >&2; fail=1
fi

# 3. Differential against the Java codec.
for t in javac java; do
  if ! command -v "$t" > /dev/null; then echo "M1-T4b review: FAIL $t is not on PATH" >&2; exit 1; fi
done
mkdir -p "$tmp/cls"
if javac -d "$tmp/cls" "$root"/frontend/value/src/main/java/achates/value/*.java "$here/Diff.java" > "$tmp/javac.txt" 2>&1; then
  diff_set() { # <name> <cases file>
    local name="$1" cases="$2"
    java -cp "$tmp/cls" Diff verdict "$cases" > "$tmp/$name-java.txt" 2> "$tmp/$name-java-err.txt" || { echo "M1-T4b review: FAIL Diff.java on $name:" >&2; cat "$tmp/$name-java-err.txt" >&2; fail=1; return; }
    lean_run --run "$here/Diff.lean" "$cases" > "$tmp/$name-lean.txt" 2> "$tmp/$name-lean-err.txt" || { echo "M1-T4b review: FAIL Diff.lean on $name:" >&2; cat "$tmp/$name-lean-err.txt" >&2; fail=1; return; }
    local n; n="$(wc -l < "$tmp/$name-lean.txt")"
    if cmp -s "$tmp/$name-java.txt" "$tmp/$name-lean.txt"; then
      echo "M1-T4b review: $name: $n cases, the Java codec and the bridge agree ($(grep -c '	OK' "$tmp/$name-lean.txt") accepted)"
    else
      echo "M1-T4b review: FAIL $name: the Java codec and the bridge differ (first lines; case n is the n-th non-comment line):" >&2
      diff "$tmp/$name-java.txt" "$tmp/$name-lean.txt" | cut -c1-200 | head -20 >&2; fail=1
    fi
    if grep -q CRASH "$tmp/$name-java.txt"; then
      echo "M1-T4b review: FAIL $name: the Java codec crashed on a case" >&2; fail=1
    fi
  }
  diff_set cases "$here/cases.tsv"
  java -cp "$tmp/cls" Diff gen "$GEN_N" "$GEN_SEED" "$tmp/gen.tsv"
  diff_set "generated (n=$GEN_N seed=$GEN_SEED)" "$tmp/gen.tsv"
  # Known differences: each side must give exactly its listed verdict (`*` in the Java column: reported only).
  java -cp "$tmp/cls" Diff verdict "$here/known-diff.tsv" > "$tmp/kd-java.txt" 2>&1
  lean_run --run "$here/Diff.lean" "$here/known-diff.tsv" > "$tmp/kd-lean.txt" 2>&1
  n=0; kdfail=0
  grep -v '^#' "$here/known-diff.tsv" | grep -v '^$' > "$tmp/kd.tsv"
  while IFS= read -r kdline; do   # `read` with a tab IFS would collapse the empty post column: cut the fields
    n=$((n + 1))
    wantLean="$(printf '%s\n' "$kdline" | cut -f5)"
    wantJava="$(printf '%s\n' "$kdline" | cut -f6)"
    gotLean="$(sed -n "${n}p" "$tmp/kd-lean.txt" | cut -f2-)"
    gotJava="$(sed -n "${n}p" "$tmp/kd-java.txt" | cut -f2-)"
    if [ "$gotLean" != "$wantLean" ]; then
      echo "M1-T4b review: FAIL known-diff $n: the bridge says '${gotLean:0:80}', expected '${wantLean:0:80}'" >&2; kdfail=1
    fi
    if [ "$wantJava" = "*" ]; then
      echo "M1-T4b review: known-diff $n (reported only): the Java codec says '${gotJava:0:60}'"
    elif [ "$gotJava" != "$wantJava" ]; then
      echo "M1-T4b review: FAIL known-diff $n: the Java codec says '${gotJava:0:80}', expected '${wantJava:0:80}'" >&2; kdfail=1
    fi
  done < "$tmp/kd.tsv"
  if [ "$kdfail" = 0 ]; then echo "M1-T4b review: known-diff: $n lines as listed"; else fail=1; fi
else
  echo "M1-T4b review: FAIL javac of frontend/value and Diff.java:" >&2; cat "$tmp/javac.txt" >&2; fail=1
fi

# 4. Long and deep lines.
if lean_run --run "$here/Stress.lean" > "$tmp/stress.txt" 2>&1; then
  tail -1 "$tmp/stress.txt"
else
  echo "M1-T4b review: FAIL Stress.lean:" >&2; cat "$tmp/stress.txt" >&2; fail=1
fi

if [ "$fail" = 0 ]; then
  echo "M1-T4b review fixtures: all ok"
else
  echo "M1-T4b review fixtures: FAILED" >&2
fi
exit "$fail"
