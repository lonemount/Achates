#!/usr/bin/env bash
# Reviewer probes for M6-T4a, step 0, rounds 1 to 3: "Task 4: the design" of plan/M6-tasks.md (KS1 to KS8 as redesigned after
# round 1, decision "M6-T4a-r1", and after round 2, decision "M6-T4a-r2": a closed tree read from its root, only where the JVM
# closes it; a dropped delegation call linked as the JVM links it, with the nest test asked of the pinned JVM; a node a type of
# locals before promise v4) before any text or code (docs/reviews/M6-T4a.md, "Step 0, round 1" to "Step 0, round 3").
# Usage, from anywhere:
#   tests/fixtures/review/M6-T4a/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the output of tools/Seal4a.java equals expected/probes.txt; --update rewrites the pin (read its diff). --deep is
# accepted and adds nothing yet.
#
# The property (plan/M6-tasks.md, KS1; docs/promise/assumptions.md, closed_world case 3): for a method that the design takes, the
# test, the cast and the default arm of a closed hierarchy agree with the JVM on every execution in A: the leaves are all the
# classes of its instances, no cast that the lifter drops throws, and every object in a place of the hierarchy's type has a model
# value. tools/Seal4a.java compiles kt/Seal4.kt with the pinned kotlinc and java/Seal4j.java with javac and ECJ (the CLI's own
# compilers, achates.fixture.Compilers, with the fixture flags), prints what they write (version, flags, PermittedSubclasses,
# fields, constructors, the chain of each test and cast), runs every probe function on the JVM with the inputs that
# expected/reading.md names, and loads class files that ASM writes here against JVMS 4.7.31 and 5.3.5 as HotSpot applies them.
# expected/reading.md is the reviewer's reading of the design for each probe, by hand; README.md has the findings.
#
# Round 3 adds the nest test against new of the variant on 28 planted nests (3c), the delegation plants (3d), more edges (3e),
# every throwable of the pinned standard library against KS4's sentence (4b), and ir/cycle.json, which bin/achates validate-ir
# judges: a document whose two records are each other's super is valid today (round 3, F6: the validator's shape check in KS1
# must say that a marked record's chain of supers reaches a root). When the validator rejects it, this step fails and the
# reviewer step of M6-T4b moves the document to the patch tables.
#
# Round 5 (the person's, limited to F7's repair and N30 to N32) adds tools/Trees5.java, the fourth redesign's one statement of
# the rule (KS1's table, read as W) against V1 to V6 on forests of 8 and 12 names mutated and on random documents with lists of
# up to 5, pinned in expected/trees5.txt (no disagreement); and section 6, kt/Seal4r5.kt: an object case's identity and equality
# forms, a data object, three `is` arms (N30).
#
# Round 4 (the person's, limited to the validator's rule on marked records and the notes' sentences) adds tools/Trees4.java, an
# independent reading of the plan's record-definition against the six checks V1 to V6 on every document of two alphabets and on
# plants, pinned in expected/trees.txt (F7: the plan's "every name of it but the root" admits a root that lists itself, which V3
# and KS1 (c) refuse); and section 5, kt/Seal4r4.kt: an object case tested with `is` and the field types of a variant.
#
# Text round 1 (the reviewer's round on the text 13e5cef3, after step 0's round 5) adds tools/text4a.py, last: 10e's patches and
# examples judged by an independent reading of the rules' words, and the round's findings F1 to F3 as checks on docs/ir-spec.md
# and docs/naming.md (README.md, "Text, round 1"); reads declares the text and the six pinned reasons that F1 reads. Text
# round 2 (on the repair 8628740c) finds the validator section by its title, adds F1's other half and N4 (README.md, "Text, round 2").
#
# None of the files carries the fixture marker: the reason codes are M6-T4a's text's to name, and the set waits for the sealed
# tasks (M6-T4b, M6-T4c) from the switch on. No golden; the one product command is validate-ir on ir/cycle.json. The CLI's
# install gives the compilers, ASM and the pinned standard library. About 5 CPU s (the in-process kotlinc is most of it);
# 426 checks since round 3; 438 and the sweep (about 4 CPU s more) since round 4; 473 and two sweeps (about 2 CPU s more) since round 5.
set -u
deep=0; update=0
while [ $# -gt 0 ]; do
  case "$1" in
    --deep) deep=1; shift ;;
    --update) update=1; shift ;;
    *) break ;;
  esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac; do command -v "$t" > /dev/null || { echo "M6-T4a review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T4a review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm asm-tree asm-util kotlin-compiler-embeddable kotlin-stdlib ecj; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T4a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)

mkdir -p "$tmp/cls" "$tmp/out"
echo "== compile tools/Seal4a.java"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Seal4a.java" || { echo "M6-T4a review: FAIL tools/Seal4a.java does not compile" >&2; exit 1; }
echo "== run the probes (kotlinc, javac, ECJ, the JVM, ASM class files)"
if ! java "${jvm[@]}" -Xss16m -cp "$tmp/cls:$cp" review.Seal4a "$here" "$tmp/out" $([ "$deep" = 1 ] && echo --deep) > "$tmp/probes.txt" 2> "$tmp/err.txt"; then
  tail -20 "$tmp/err.txt" >&2
  echo "M6-T4a review: FAIL tools/Seal4a.java did not finish" >&2
  exit 1
fi
echo "== compile and run tools/Trees4.java (round 4: the validator's rule on marked records, three readings against V1 to V6)"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -d "$tmp/cls" "$here/tools/Trees4.java" || { echo "M6-T4a review: FAIL tools/Trees4.java does not compile" >&2; exit 1; }
if ! java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -cp "$tmp/cls" review.Trees4 > "$tmp/trees.txt" 2> "$tmp/err4.txt"; then
  tail -20 "$tmp/err4.txt" >&2
  echo "M6-T4a review: FAIL tools/Trees4.java did not finish" >&2
  exit 1
fi
echo "== compile and run tools/Trees5.java (round 5: the one statement of the rule, read as W, against V1 to V6 on forests of 8 and 12 names, mutated)"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -d "$tmp/cls" "$here/tools/Trees5.java" || { echo "M6-T4a review: FAIL tools/Trees5.java does not compile" >&2; exit 1; }
if ! java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -cp "$tmp/cls" review.Trees5 > "$tmp/trees5.txt" 2> "$tmp/err5.txt"; then
  tail -20 "$tmp/err5.txt" >&2
  echo "M6-T4a review: FAIL tools/Trees5.java did not finish" >&2
  exit 1
fi
if [ "$update" = 1 ]; then
  cp "$tmp/probes.txt" "$here/expected/probes.txt"
  cp "$tmp/trees.txt" "$here/expected/trees.txt"
  cp "$tmp/trees5.txt" "$here/expected/trees5.txt"
  echo "pins rewritten: $(wc -l < "$here/expected/probes.txt") lines of probes.txt, $(wc -l < "$here/expected/trees.txt") of trees.txt, $(wc -l < "$here/expected/trees5.txt") of trees5.txt"
  exit 0
fi
if diff -u "$here/expected/probes.txt" "$tmp/probes.txt" > "$tmp/diff.txt"; then
  echo "ok   $(grep -c '^jvm \|^load ' "$tmp/probes.txt") JVM lines and $(grep -c '^class \|^  ' "$tmp/probes.txt") shape lines equal the pin"
  echo "M6-T4a review probes: ok ($(tail -1 "$tmp/probes.txt"))"
else
  head -60 "$tmp/diff.txt"
  echo "M6-T4a review probes: FAILED (the output differs from expected/probes.txt)" >&2
  exit 1
fi
if diff -u "$here/expected/trees.txt" "$tmp/trees.txt" > "$tmp/diff4.txt"; then
  echo "ok   trees: $(grep -c '^plant ' "$tmp/trees.txt") plants and $(grep -c '^sweep \|^random ' "$tmp/trees.txt") sweeps equal the pin ($(grep -c 'N on 0$' "$tmp/trees.txt") sweeps where the note's reading equals V)"
else
  head -40 "$tmp/diff4.txt"
  echo "M6-T4a review trees: FAILED (the output differs from expected/trees.txt)" >&2
  exit 1
fi
if diff -u "$here/expected/trees5.txt" "$tmp/trees5.txt" > "$tmp/diff5.txt"; then
  echo "ok   trees5: $(grep -c '^plant ' "$tmp/trees5.txt") plants and $(grep -c '^mutation sweep\|^random sweep' "$tmp/trees5.txt") sweeps equal the pin ($(grep -c 'W disagrees with V on 0;' "$tmp/trees5.txt") sweeps where the one statement equals V)"
else
  head -40 "$tmp/diff5.txt"
  echo "M6-T4a review trees5: FAILED (the output differs from expected/trees5.txt)" >&2
  exit 1
fi
echo "== validate-ir on ir/cycle.json (round 3, F6: a super cycle of two records)"
if "$root/bin/achates" validate-ir "$here/ir/cycle.json" > "$tmp/v.txt" 2>&1 && grep -q ": valid," "$tmp/v.txt"; then
  echo "ok   ir/cycle.json is valid: the validator admits a super cycle of records today (KS1's shape bullets alone would pass a marking on it)"
else
  cat "$tmp/v.txt"
  echo "M6-T4a review: ir/cycle.json is no longer valid; the validator rejects a super cycle now: move the document to M6-T4b's patch tables" >&2
  exit 1
fi
echo "== tools/text4a.py (text rounds 1 and 2: 10e on its examples by the reviewer's reading; F1 to F3 and N4 on the text)"
if ! python3 "$here/tools/text4a.py" "$root"; then
  echo "M6-T4a review: FAIL the text round's checks (docs/reviews/M6-T4a.md, 'Text, round 1')" >&2
  exit 1
fi
