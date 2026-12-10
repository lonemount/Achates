#!/usr/bin/env bash
# Reviewer fixtures for M3-T16b (lean/AchatesExec/Bridge/Json.lean: the value format's reader and writer for the M3
# values: B, S, C, arrays of 1 to 30 dimensions, void outcomes, post; the typed layer by format type).
# Usage, from anywhere:
#   tests/fixtures/review/M3-T16b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script (scripts/gate.sh,
# review_fixtures). Needs lake, javac, java and python3 on PATH (the agent image has all four). Drivers of the M1-T4b
# set are reused as they are: ../M1-T4b/Diff.java prints the Java codec's verdict on a case file, ../M1-T4b/Diff.lean
# the bridge's, in the same words (`OK <canonical>` or `ERR <id>`).
#
# The property: for every signature over Z, B, S, C, I, J and arrays of them (1 to 30 dimensions) and every line, the
# bridge gives the verdict docs/value-format.md gives (the id of the first error in the order of section 9, or the
# canonical text), which is also the Java codec's; and the typed layer never passes a value as one of another type.
# 1. Props3.lean: the typed layer by format type (Ty.toType, Args, Comps shapes; respondOn under short/char/byte types,
#    void methods writing arrays, the 30-dimension type), the writer against a reference written from the text, round
#    trips of every 8- and 16-bit pattern and of seeded values of seeded types up to 30 dimensions.
# 2. pins.tsv (pins.py): 851 lines whose verdict is written from the text; both readers must give exactly it.
# 3. cases.tsv (cases.py, generated here): 27,262 agreement cases: every type of up to three dimensions against 72
#    value tokens as parameter, return and written parameter; pairs; one- and two-character descriptor strings; 28 to
#    40 dimensions against values of neighbouring depths.
# 4. Gen3.java: GEN3_N seeded lines over the M3 types (0 to 31 dimensions, post of written and other parameters,
#    values wrapped to cross the 32-level nesting limit); the two readers must agree on each.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
m1="$root/tests/fixtures/review/M1-T4b"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
GEN3_N="${GEN3_N:-30000}"
GEN3_SEED="${GEN3_SEED:-20261004}"

lean_run() { ( cd "$root/lean" && lake env lean "$@" ); }

if grep -n 'sorry' "$here"/*.lean; then
  echo "M3-T16b review: FAIL sorry in a fixture" >&2; fail=1
fi
for t in javac java python3; do
  if ! command -v "$t" > /dev/null; then echo "M3-T16b review: FAIL $t is not on PATH" >&2; exit 1; fi
done

# 0. Build what the fixtures import.
if ! ( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M3-T16b review: FAIL lake build AchatesExec AchatesProof" >&2; cat "$tmp/build.txt" >&2; exit 1
fi

# 1. Properties.
if lean_run "$here/Props3.lean" > "$tmp/props.txt" 2>&1; then
  echo "M3-T16b review: Props3.lean ok"
else
  echo "M3-T16b review: FAIL Props3.lean:" >&2; grep -v '^Hint\|^$' "$tmp/props.txt" | sed "s|$here/||" | head -40 >&2; fail=1
fi

# 2 to 4. The differential against the Java codec.
mkdir -p "$tmp/cls"
if ! javac -d "$tmp/cls" "$root"/frontend/value/src/main/java/achates/value/*.java "$m1/Diff.java" "$here/Gen3.java" > "$tmp/javac.txt" 2>&1; then
  echo "M3-T16b review: FAIL javac of frontend/value, Diff.java and Gen3.java:" >&2; cat "$tmp/javac.txt" >&2
  echo "M3-T16b review fixtures: FAILED" >&2; exit 1
fi
verdicts() { # <name> <cases file>: the two verdict files, $tmp/<name>-java.txt and $tmp/<name>-lean.txt; 1 on a driver failure
  local name="$1" cases="$2"
  java -cp "$tmp/cls" Diff verdict "$cases" > "$tmp/$name-java.txt" 2> "$tmp/$name-java-err.txt" || { echo "M3-T16b review: FAIL Diff.java on $name:" >&2; cat "$tmp/$name-java-err.txt" >&2; return 1; }
  lean_run --run "$m1/Diff.lean" "$cases" > "$tmp/$name-lean.txt" 2> "$tmp/$name-lean-err.txt" || { echo "M3-T16b review: FAIL Diff.lean on $name:" >&2; cat "$tmp/$name-lean-err.txt" >&2; return 1; }
  if grep -q CRASH "$tmp/$name-java.txt"; then echo "M3-T16b review: FAIL $name: the Java codec crashed on a case" >&2; return 1; fi
}
agree() { # <name> <cases file>: the two readers agree on every case
  local name="$1" cases="$2"
  verdicts "$name" "$cases" || { fail=1; return; }
  local n; n="$(wc -l < "$tmp/$name-lean.txt")"
  if cmp -s "$tmp/$name-java.txt" "$tmp/$name-lean.txt"; then
    echo "M3-T16b review: $name: $n cases, the Java codec and the bridge agree ($(grep -c '	OK' "$tmp/$name-lean.txt") accepted)"
  else
    echo "M3-T16b review: FAIL $name: the Java codec and the bridge differ (first lines; case n is the n-th non-comment line):" >&2
    diff "$tmp/$name-java.txt" "$tmp/$name-lean.txt" | cut -c1-200 | head -20 >&2; fail=1
  fi
}

# 2. The pins: the committed file is what pins.py writes, and each side gives exactly the listed verdict.
( cd "$tmp" && cp "$here/pins.py" . && python3 pins.py > /dev/null ) || { echo "M3-T16b review: FAIL pins.py" >&2; fail=1; }
if ! cmp -s "$tmp/pins.tsv" "$here/pins.tsv"; then
  echo "M3-T16b review: FAIL pins.tsv is not what pins.py writes (regenerate it)" >&2; fail=1
fi
if verdicts pins "$here/pins.tsv"; then
  grep -v '^#' "$here/pins.tsv" | grep -v '^$' > "$tmp/pins-rows.tsv"
  n=0; bad=0
  while IFS= read -r row; do
    n=$((n + 1))
    want="$(printf '%s\n' "$row" | cut -f5)"
    gotLean="$(sed -n "${n}p" "$tmp/pins-lean.txt" | cut -f2-)"
    gotJava="$(sed -n "${n}p" "$tmp/pins-java.txt" | cut -f2-)"
    if [ "$gotLean" != "$want" ]; then
      echo "M3-T16b review: FAIL pin $n ($(printf '%s\n' "$row" | cut -f1-3 | tr '\t' ' ')): the bridge says '${gotLean:0:80}', the text says '${want:0:80}'" >&2; bad=1
    fi
    if [ "$gotJava" != "$want" ]; then
      echo "M3-T16b review: FAIL pin $n ($(printf '%s\n' "$row" | cut -f1-3 | tr '\t' ' ')): the Java codec says '${gotJava:0:80}', the text says '${want:0:80}'" >&2; bad=1
    fi
  done < "$tmp/pins-rows.tsv"
  if [ "$bad" = 0 ]; then echo "M3-T16b review: pins: $n lines, both readers give the text's verdict"; else fail=1; fi
else
  fail=1
fi

# 3. The hand-picked agreement cases, generated here (27,262 lines: not committed).
( cd "$tmp" && cp "$here/cases.py" . && python3 cases.py > /dev/null ) || { echo "M3-T16b review: FAIL cases.py" >&2; fail=1; }
[ -f "$tmp/cases.tsv" ] && agree cases "$tmp/cases.tsv"

# 4. Generated lines.
java -cp "$tmp/cls" Gen3 "$GEN3_N" "$GEN3_SEED" "$tmp/gen3.tsv" || { echo "M3-T16b review: FAIL Gen3" >&2; fail=1; }
[ -f "$tmp/gen3.tsv" ] && agree "generated (n=$GEN3_N seed=$GEN3_SEED)" "$tmp/gen3.tsv"

if [ "$fail" = 0 ]; then
  echo "M3-T16b review fixtures: all ok"
else
  echo "M3-T16b review fixtures: FAILED" >&2
fi
exit "$fail"
