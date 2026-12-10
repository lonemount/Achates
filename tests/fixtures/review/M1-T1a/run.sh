#!/usr/bin/env bash
# Runs every M1-T1a review fixture against a checkout. Usage, from anywhere:
#   tests/fixtures/review/M1-T1a/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` and `achates extract` do not exist before M1-T2/M3, so
# this script is the evidence runner (about 20 s): it needs `java` and `javac` (the pinned JDK 21).
#   1. tools/Canon.java reads every M1 example document of docs/ir-spec.md section 11, checks that it
#      is the canonical bytes of what it says (section 9), that it passes the rules of section 10,
#      and that the interpreter of section 4 agrees with the JVM on the compiled source (edge inputs).
#      Then it applies every patch of the "Violation" column of section 10 to its example and checks
#      that the validator reports the rule of that row. Canon is a reader of the M1 subset: since
#      M2-T1a the spec also has the `m2-…` examples and section 10a (control flow, calls, outlines);
#      Canon reads those examples as strict JSON only, skips a patch on an `m2-…` example, and
#      reports any M2 construct in an M1 document with the tag `M2`. The M2 reading is the M2-T1a
#      review's (tests/fixtures/review/M2-T1a), not this set's.
#   2. The same checks for each fixture here (Fresh, Bools, Names, Refuse, Sort, Iinc, Consts, Slots)
#      with its expected/<Name>.ir.json, plus: every `line` is the line of the method's declaration.
#      When `achates extract` exists, its output for <Name>.java must equal expected/<Name>.ir.json
#      byte for byte (M1-T2).
#   2b. Since M2-T2c, the scope of these expected documents: each is the M1 lifter's document (Lifter.lift, which the
#      lifter's GoldenTest compares byte for byte), and the tool's golden under tests/fixtures/expected/ir/javac/review/M1-T1a
#      (achates extract: the lifter and the structurer of M2) must be the same bytes on every method but those the header
#      gives to M2 (Refuse's nb, a branch: refused here, lifted there), with no record this set does not expect.
#   3. The JVM oracle for L7 and A1: narrow/ZZ and narrow/ZI, patched to boolean descriptors, under
#      the default JIT, -Xint and -Xcomp; the output must equal narrow/expected.txt.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail=0

javac -d "$tmp/tools" "$here"/tools/*.java || { echo "run: tools do not compile" >&2; exit 1; }

echo "== section 11 examples of $root/docs/ir-spec.md"
java -cp "$tmp/tools" Canon spec "$root/docs/ir-spec.md" "$tmp/spec" || fail=1

echo "== section 10 patches of $root/docs/ir-spec.md"
java -cp "$tmp/tools" Canon patches "$root/docs/ir-spec.md" || fail=1

for f in Fresh Bools Names Refuse Sort Iinc Consts Slots; do
  echo "== fixture $f"
  java -cp "$tmp/tools" Canon fixture "$here/$f.java" "$here/expected/$f.ir.json" "$tmp/fx-$f" || fail=1
done

echo "== the tool's goldens against the expected documents (the M2 lifter's scope, M2-T2c)"
for f in Fresh Bools Names Refuse Sort Iinc Consts Slots; do
  g="$root/tests/fixtures/expected/ir/javac/review/M1-T1a/$f.ir.json"
  if [ -f "$g" ]; then java -cp "$tmp/tools" Canon golden "$here/$f.java" "$here/expected/$f.ir.json" "$g" || fail=1
  else echo "FAIL golden $f: $g is missing"; fail=1; fi
done

echo "== JVM oracle: boolean narrowing on ireturn (L7), arguments unnarrowed (A1)"
javac -g -d "$tmp/narrow" "$here/narrow/ZZ.java" "$here/narrow/ZI.java" || fail=1
java -cp "$tmp/tools" Patch "$tmp/narrow/narrow/ZZ.class" '(I)I' '(Z)Z' || fail=1
java -cp "$tmp/tools" Patch "$tmp/narrow/narrow/ZI.class" '(I)I' '(Z)I' || fail=1
for mode in "" "-Xint" "-Xcomp"; do
  if java $mode -cp "$tmp/tools:$tmp/narrow" Oracle > "$tmp/oracle.txt" 2>&1 && diff -u "$here/narrow/expected.txt" "$tmp/oracle.txt" > "$tmp/oracle.diff"; then
    echo "ok   oracle ${mode:-default}"
  else
    echo "FAIL oracle ${mode:-default}"; cat "$tmp/oracle.txt" "$tmp/oracle.diff" 2>/dev/null; fail=1
  fi
done

if [ "$fail" = 0 ]; then echo "M1-T1a review fixtures: all ok"; else echo "M1-T1a review fixtures: FAILED" >&2; fi
exit "$fail"
