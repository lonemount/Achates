#!/usr/bin/env bash
# Reviewer fixtures for M8-T3b (lean/ProofRegression/{PopTricks,Crc32Step,Adler32,Crc32ExnFree}.lean: funCorrect for
# AlgoPopCount.popTricks, AlgoCrcStep.crc32Step and AlgoAdler.adler32, exnFree for AlgoCrcStep.crc32).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T3b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs lake, java, javac (JDK 21), python3.
#
# The property: each of the four theorems says what its name says, on every input the method returns on: popTricks is
# the number of set bits of every int; crc32Step is one byte of the reflected CRC-32 of java.util.zip.CRC32 from every
# state; adler32 is the Adler-32 of RFC 1950 (java.util.zip.Adler32) of every non-null array; crc32 returns on every
# non-null array. No `pre` excludes an input on which the model returns, no `spec` restates the model. Each is an
# instance of the doc's schema (docs/promise/proof-templates.md 3.1, 3.3) and carries the doc's fingerprint.
#
# (1) lean/ReviewM8T3b/Statements.lean: the reviewer's statements, each proved by the prover's theorem alone (a weaker
#     theorem does not check); the two array `pre` are the models' domain of normal return (null throws); published
#     values through the theorems; each theorem's template, and exactly one witness of it in its module. Built with no
#     message (a warning, `sorry` among them, fails).
# (2) tools/schema.py writes a module from the doc's own `funCorrect` and `exnFree` blocks, filled with the reviewer's
#     holes of (1) and proved by the prover's theorems, and each theorem's attribute compared with the fingerprint
#     section 6 computes from the doc (round 2). Built with no message.
# (3) tools/Oracle.java and lean/ReviewM8T3b/Oracle.lean on 2585 inputs (edge ints, every byte from three states, arrays
#     up to 70000 bytes, Adler's 65521 wrap), against the JDK (Integer.bitCount, a CRC-32 table read off
#     java.util.zip.CRC32, CRC32, Adler32), the JVM's run of each method first agreeing with the JDK, and crc32(null),
#     adler32(null) throwing NullPointerException: (a) the reviewer's specifications of (1); (b) the generated models
#     themselves, run as compiled code with no theorem and no bv_decide certificate (round 2; arrays over 6000 bytes
#     skipped, 2575 inputs).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
src="$here/lean"
mkdir -p "$tmp/olean/ReviewM8T3b" "$tmp/classes"

if grep -nwE 'sorry|sorryAx|axiom|native_decide|implemented_by|unsafe' "$src"/ReviewM8T3b/*.lean; then
  echo "M8-T3b review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

mods=(ProofRegression.PopTricks ProofRegression.Crc32Step ProofRegression.Adler32 ProofRegression.Crc32ExnFree)
if ! ( cd "$root/lean" && lake build AchatesProof AchatesProof.Array "${mods[@]}" ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T3b review: FAIL lake build of the four theorems' modules" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi

# The reviewer's specifications, which (1), (2) and (3a) use; each part below runs whether or not another failed.
if ! ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean -R "$src" -o "$tmp/olean/ReviewM8T3b/Specs.olean" \
       "$src/ReviewM8T3b/Specs.lean" ) > "$tmp/specs.txt" 2>&1 || [ -s "$tmp/specs.txt" ]; then
  echo "M8-T3b review: FAIL Specs.lean:" >&2; sed -n '1,40p' "$tmp/specs.txt" >&2; exit 1
fi

# (1)
if ! ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean -R "$src" -o "$tmp/olean/ReviewM8T3b/Statements.olean" \
       "$src/ReviewM8T3b/Statements.lean" ) > "$tmp/statements.txt" 2>&1; then
  echo "M8-T3b review: FAIL (1) a theorem does not prove the reviewer's statement:" >&2; sed -n '1,40p' "$tmp/statements.txt" >&2; fail=1
elif [ -s "$tmp/statements.txt" ]; then
  echo "M8-T3b review: FAIL (1) Statements.lean builds with messages:" >&2; sed -n '1,40p' "$tmp/statements.txt" >&2; fail=1
fi

# (2)
if ! python3 -I "$here/tools/schema.py" "$root/docs/promise/proof-templates.md" "$tmp/Schema.lean" > "$tmp/schema.txt" 2>&1; then
  echo "M8-T3b review: FAIL (2) the doc's schemas:" >&2; sed -n '1,20p' "$tmp/schema.txt" >&2; fail=1
elif ! ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean "$tmp/Schema.lean" ) > "$tmp/schema.txt" 2>&1 \
     || [ -s "$tmp/schema.txt" ]; then
  echo "M8-T3b review: FAIL (2) a theorem is not the doc's schema with the reviewer's holes, or not its fingerprint:" >&2
  sed -n '1,40p' "$tmp/schema.txt" >&2; fail=1
fi

# (3)
if ! javac -d "$tmp/classes" "$root/tests/fixtures/java/tricky/AlgoPopCount.java" "$root/tests/fixtures/java/tricky/AlgoCrcStep.java" \
     "$root/tests/fixtures/java/tricky/AlgoAdler.java" "$here/tools/Oracle.java" > "$tmp/javac.txt" 2>&1; then
  echo "M8-T3b review: FAIL (3) javac:" >&2; sed -n '1,20p' "$tmp/javac.txt" >&2; fail=1
elif ! java -cp "$tmp/classes" Oracle "$tmp/vectors.txt" "$tmp/jdk.txt" > "$tmp/oracle.txt" 2>&1; then
  echo "M8-T3b review: FAIL (3) the JVM's run of the methods disagrees with the JDK:" >&2; sed -n '1,20p' "$tmp/oracle.txt" >&2; fail=1
else
  for mode in spec model; do
    if ! ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean --run "$src/ReviewM8T3b/Oracle.lean" "$mode" "$tmp/vectors.txt" ) \
         > "$tmp/$mode.txt" 2> "$tmp/$mode.err"; then
      echo "M8-T3b review: FAIL (3) Oracle.lean $mode:" >&2; sed -n '1,20p' "$tmp/$mode.err" >&2; fail=1; continue
    fi
    # Each line: the input, the Lean value ("-" for an array the model run skips), the JDK's.
    if ! paste -d ' ' "$tmp/vectors.txt" "$tmp/$mode.txt" "$tmp/jdk.txt" | awk -v mode="$mode" -v lines="$(wc -l < "$tmp/jdk.txt")" '
           $(NF-1) == "-" && mode == "model" { skip++; next }
           { n++ }
           $(NF-1) != $NF { bad++; if (bad <= 20) print "  " substr($0, 1, 200) }
           END { if (n + skip != lines || skip > 10) { print "  " n " compared, " skip " skipped, of " lines; bad++ }
                 exit bad > 0 }' > "$tmp/$mode.diff"; then
      if [ "$mode" = spec ]; then
        echo "M8-T3b review: FAIL (3a) a specification differs from the JDK (input, the specification's value, the JDK's):" >&2
      else
        echo "M8-T3b review: FAIL (3b) a model differs from the JDK (input, the model's value, the JDK's):" >&2
      fi
      cat "$tmp/$mode.diff" >&2; fail=1
    fi
  done
fi

if [ "$fail" = 0 ]; then echo "M8-T3b review: ok"; exit 0; fi
echo "M8-T3b review: FAILED" >&2; exit 1
