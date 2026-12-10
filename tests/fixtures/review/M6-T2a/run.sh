#!/usr/bin/env bash
# Reviewer probes for M6-T2a, step 0: "Task 2: the design" of plan/M6-tasks.md (the unsigned rows on M5's E1 to E3) before any
# text or code. Round 1 (tools/Rows2a.java, tools/Meta2a.java) attacked KU1 to KU4; round 2 (tools/P2k2a.java with
# tools/Reach2a.java, kt/Ranges2a.kt) attacked the redesign of decision "M6-T2a-r1": P2k, KU1's closed list, the owners, KU5;
# round 3 (tools/Forms3a.java with tools/Who3a.java, kt/Extra3a.kt, kt/Side3a.kt) attacks the second redesign of decision
# "M6-T2a-r2": CP1 to CP4, "One reading", P2k, F1's class in two parts, KU1's grammar, KU5's sentence 3
# (docs/reviews/M6-T2a.md, "Step 0, round 1" to "Step 0, round 3").
# Usage, from anywhere:
#   tests/fixtures/review/M6-T2a/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the output of tools/Rows2a.java equals expected/probes.txt, the output of tools/Spell4a.java equals expected/text.txt
# and tools/text4a.py passes, the output of tools/P2k2a.java equals expected/p2k.txt,
# the output of tools/Forms3a.java equals expected/forms.txt, and, when the pinned kotlin-metadata-jvm jar is on the install's path or in ACHATES_KOTLIN_METADATA_JAR, the output of
# tools/Meta2a.java equals expected/meta.txt (otherwise that check is skipped and said so). --update rewrites the pins (read
# their diff). --deep is accepted and adds nothing yet.
#
# The property (plan/M6-tasks.md, KU1 to KU4; docs/ir-spec.md 7.2; docs/promise/same-behavior.md section 2): every call that
# the pinned kotlinc writes for an unsigned construct is either a row of KU1's table, whose model agrees with the pinned JVM on
# every execution in A (G keeps every row's outcome a function of its arguments, and no code of the program runs inside a
# row), or stays UNKNOWN_EXTERNAL; and the unsigned flag changes no operation. tools/Rows2a.java compiles kt/Unsigned2a.kt
# with the pinned kotlinc and java/kotlin/jvm/internal/Intrinsics.java with javac (the CLI's own compilers, achates.fixture.
# Compilers, with the fixture flags), prints every method's instructions and the census of calls by descriptor, reads E3's
# grammar over each platform callee's closure (the image, then the pinned standard library jar), runs the JVM with the unit's
# Intrinsics before and after the jar, asks today's lifter, and runs the rows on the edge values against a BigInteger reading,
# interpreted and C2-compiled with the intrinsics. tools/Meta2a.java prints the kotlin.Metadata facts KU4 reads.
# tools/P2k2a.java (round 2) compiles kt/Ranges2a.kt, builds the unit classes of F1's class's members and of the two names the
# jar's reflection loads with ASM, a multi-release unit jar and two copies of the pinned jar; it asks the lifter's class-path
# index (achates.lift.ClassPath) what P2k would see on each class path, runs the pinned JVM with the harness's loader on each,
# today's lifter on the multi-release class path, and tools/Reach2a.java, the jar's code the rows, L29 and KS4 can run.
# tools/Forms3a.java (round 3, with tools/Who3a.java in a child JVM) plants the r2 note's section 1 forms of a class-path element
# and the forms it did not plant, reads each with the harness's loader and today's index; runs F1's class, part (b) (the
# program's own code defines a shadow Intrinsics with Lookup.defineClass whose checkNotNullParameter behaves as pinned on what
# it is given and writes an extracted constant that kt/Side3a.kt's g reads) on the JVM and through today's lifter and checker;
# and censuses kt/Extra3a.kt's forms. expected/forms.txt is its pin.
# expected/reading.md is the reviewer's reading of the design for each probe group, by hand; README.md has the findings.
# The text's round 1 (docs/reviews/M6-T2a.md, "Text, round 1") adds tools/Spell4a.java (with tools/Who3a.java in child JVMs): a
# backslash inside a class's own binary name (review/M4-T2a's S26 shape) and a module descriptor at a versioned path, read by the
# harness's loader, the application loader and today's index (pin expected/text.txt); and tools/text4a.py, which reads the text
# (docs/ir-spec.md 2.6 and its headings, docs/notes/kotlin-unsigned.md section 3) against that output and the pins
# expected/inventory4a.txt and expected/texts4a.txt (findings F1 to F3).
# The text's round 2 (docs/reviews/M6-T2a.md, "The text, round 2") adds Spell4a's `bsself` group: a class whose own binary
# name spells kotlin\jvm\internal\Intrinsics with backslashes, before the pinned jar in a jar and a directory, and text4a.py's
# check 4 on it (the repaired CP4 holds such a name; the JVM must never define it for the trusted name).
#
# None of the files carries the fixture marker: the reason codes and the row names are M6-T2a's text's, and the set waits for
# the unsigned tasks (M6-T2b, M6-T2c) from the switch on. No golden; no product code but today's lifter and its class-path
# index, asked as a record of today. About 17 CPU s (two in-process kotlinc runs, three javac runs, three bin/achates runs and
# one child JVM are most of it; round 3 adds about 6 CPU s: a kotlinc run, keytool and jarsigner, three bin/achates runs, two
# child JVMs; C2-T4a's refusal adds three bin/achates runs that stop at the parse).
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

for t in java javac; do command -v "$t" > /dev/null || { echo "M6-T2a review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2a review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
export ACHATES_CACHE="${ACHATES_CACHE:-$tmp/cache}"
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm asm-tree asm-util kotlin-compiler-embeddable kotlin-stdlib jackson-databind; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T2a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
fail=0

mkdir -p "$tmp/cls" "$tmp/out"
echo "== compile tools/Rows2a.java, tools/P2k2a.java, tools/Reach2a.java, tools/Forms3a.java, tools/Spell4a.java, tools/Who3a.java"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Rows2a.java" "$here/tools/P2k2a.java" "$here/tools/Reach2a.java" "$here/tools/Forms3a.java" "$here/tools/Spell4a.java" || { echo "M6-T2a review: FAIL the tools do not compile" >&2; exit 1; }
mkdir -p "$tmp/who"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$cp" -d "$tmp/who" "$here/tools/Who3a.java" || { echo "M6-T2a review: FAIL tools/Who3a.java does not compile" >&2; exit 1; }
echo "== run the probes (kotlinc, javac, the JVM, E3's grammar, bin/achates extract, the edge values)"
if ! java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Rows2a "$here" "$tmp/out" "$root" > "$tmp/probes.txt" 2> "$tmp/err.txt"; then
  tail -20 "$tmp/err.txt" >&2
  echo "M6-T2a review: FAIL tools/Rows2a.java did not finish" >&2
  exit 1
fi
if [ "$update" = 1 ]; then
  cp "$tmp/probes.txt" "$here/expected/probes.txt"
  echo "pin rewritten: $(wc -l < "$here/expected/probes.txt") lines"
elif diff -u "$here/expected/probes.txt" "$tmp/probes.txt" > "$tmp/diff.txt"; then
  echo "ok   $(grep -c '^shape ' "$tmp/probes.txt") shapes, $(grep -c '^G ' "$tmp/probes.txt") closures, $(grep -c '^shadow \|^achates ' "$tmp/probes.txt") JVM and lifter lines and $(grep -c '^edge ' "$tmp/probes.txt") cells equal the pin"
else
  head -60 "$tmp/diff.txt"
  echo "M6-T2a review probes: FAILED (the output differs from expected/probes.txt)" >&2
  fail=1
fi
grep -q "^edge-ref mismatches against the BigInteger reading: 0$" "$tmp/probes.txt" || { echo "M6-T2a review: FAIL a row disagrees with the BigInteger reading" >&2; fail=1; }
grep -q "^edge-c2: the C2-compiled table equals" "$tmp/probes.txt" || { echo "M6-T2a review: FAIL the C2-compiled table differs from the interpreted one" >&2; fail=1; }

echo "== run the round-2 probes (P2k on the index and the JVM, the ranges census, the reach of the rows)"
if ! java "${jvm[@]}" -cp "$tmp/cls:$cp" review.P2k2a "$here" "$tmp/out" "$root" > "$tmp/p2k.txt" 2> "$tmp/p2k.err"; then
  tail -20 "$tmp/p2k.err" >&2
  echo "M6-T2a review: FAIL tools/P2k2a.java did not finish" >&2
  exit 1
fi
if [ "$update" = 1 ]; then
  cp "$tmp/p2k.txt" "$here/expected/p2k.txt"
  echo "pin rewritten: $(wc -l < "$here/expected/p2k.txt") lines"
elif diff -u "$here/expected/p2k.txt" "$tmp/p2k.txt" > "$tmp/pdiff.txt"; then
  echo "ok   $(grep -c '^ranges ' "$tmp/p2k.txt") ranges lines, $(grep -c '^index \|^member \|^mr \|^reflect \|^achates ' "$tmp/p2k.txt") index, JVM and lifter lines and $(grep -c '^reach ' "$tmp/p2k.txt") reach lines equal the pin"
else
  head -60 "$tmp/pdiff.txt"
  echo "M6-T2a review round 2: FAILED (the output differs from expected/p2k.txt)" >&2
  fail=1
fi
grep -q "^reach .* 0 invokedynamic, 0 reflective loaders$" "$tmp/p2k.txt" || { echo "M6-T2a review: FAIL the rows' reach holds a reflective loader or an invokedynamic (KU3's names)" >&2; fail=1; }
grep -q "^mr (unit jar before the pinned jar): Intrinsics from unit-mr.jar" "$tmp/p2k.txt" || { echo "M6-T2a review: FAIL the JVM no longer loads the versioned entry of the multi-release unit jar (finding F3's member)" >&2; fail=1; }

echo "== run the round-3 probes (the forms of a class-path element on the harness's loader and the index, part (b)'s shadow, kt/Extra3a.kt)"
if ! java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Forms3a "$here" "$tmp/out" "$root" "$tmp/who" > "$tmp/forms.txt" 2> "$tmp/forms.err"; then
  tail -20 "$tmp/forms.err" >&2
  echo "M6-T2a review: FAIL tools/Forms3a.java did not finish" >&2
  exit 1
fi
if [ "$update" = 1 ]; then
  cp "$tmp/forms.txt" "$here/expected/forms.txt"
  echo "pin rewritten: $(wc -l < "$here/expected/forms.txt") lines"
elif diff -u "$here/expected/forms.txt" "$tmp/forms.txt" > "$tmp/fdiff.txt"; then
  echo "ok   $(grep -c '^form ' "$tmp/forms.txt") forms, $(grep -c '^inject ' "$tmp/forms.txt") inject lines and $(grep -c '^ranges3a ' "$tmp/forms.txt") ranges3a lines equal the pin"
else
  head -60 "$tmp/fdiff.txt"
  echo "M6-T2a review round 3: FAILED (the output differs from expected/forms.txt)" >&2
  fail=1
fi
grep -q "^inject with the shadow: .*g(new int\[0\]) = 99, g(null) throws java.lang.NullPointerException" "$tmp/forms.txt" || { echo "M6-T2a review: FAIL the injected shadow no longer runs inside g with the pinned behaviour on what it is given (part (b)'s member)" >&2; fail=1; }
# C2-T4a (N22's "the parse should stop"): an empty element of a class-path option is a usage refusal, never dropped and never read
# as the working directory: exit 2, one line with its 1-based position, no document, for extract (three places) and jvm-run.
[ "$(grep -c -E '^cli empty element[a-z, -]*: exit 2, 1 line: achates (extract|jvm-run): --classpath has an empty class-path element at position [12] \(positions are 1-based\)(; a document written: false)?$' "$tmp/forms.txt")" = 4 ] || { echo "M6-T2a review: FAIL an empty class-path element is no longer refused with exit 2, one line and no document (C2-T4a; N22)" >&2; fail=1; }
grep -q '^inject achates check g: .*"status":"ACCEPTED".*"extracted_constants"' "$tmp/forms.txt" || { echo "M6-T2a review: FAIL today's checker no longer accepts g with extracted_constants (part (b)'s member is no longer open on this branch: read the diff)" >&2; fail=1; }

echo "== run the text's round-1 and round-2 probes (a backslash inside a binary name, a versioned module descriptor, a backslash name spelling a trusted one) and read the text"
if ! java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Spell4a "$here" "$tmp/out" "$root" "$tmp/who" > "$tmp/text.txt" 2> "$tmp/text.err"; then
  tail -20 "$tmp/text.err" >&2
  echo "M6-T2a review: FAIL tools/Spell4a.java did not finish" >&2
  exit 1
fi
if [ "$update" = 1 ]; then
  cp "$tmp/text.txt" "$here/expected/text.txt"
  echo "pin rewritten: $(wc -l < "$here/expected/text.txt") lines"
elif diff -u "$here/expected/text.txt" "$tmp/text.txt" > "$tmp/tdiff.txt"; then
  echo "ok   $(grep -c '^spell \|^vmd \|^bsself ' "$tmp/text.txt") class paths of the text's rounds 1 and 2 equal the pin"
else
  head -40 "$tmp/tdiff.txt"
  echo "M6-T2a review text round 1: FAILED (the output differs from expected/text.txt)" >&2
  fail=1
fi
# tools/text4a.py reads docs/ir-spec.md and docs/notes/kotlin-unsigned.md (the text's rule 3 (c) inventory, section 3).
python3 "$here/tools/text4a.py" "$root" "$here" "$tmp/text.txt" || { echo "M6-T2a review: FAIL the text (findings F1 to F3 of the text's round 1, check 4 of its round 2)" >&2; fail=1; }

meta="${ACHATES_KOTLIN_METADATA_JAR:-$(ls "$lib"/kotlin-metadata-jvm-*.jar 2> /dev/null | head -1)}"
if [ -n "$meta" ] && [ -f "$meta" ]; then
  echo "== compile and run tools/Meta2a.java ($(basename "$meta"))"
  javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$meta:$cp" -d "$tmp/cls" "$here/tools/Meta2a.java" || { echo "M6-T2a review: FAIL tools/Meta2a.java does not compile" >&2; exit 1; }
  if ! java "${jvm[@]}" -cp "$tmp/cls:$meta:$cp" review.Meta2a "$tmp/out/kt" > "$tmp/meta.txt" 2> "$tmp/meta.err"; then
    tail -20 "$tmp/meta.err" >&2
    echo "M6-T2a review: FAIL tools/Meta2a.java did not finish" >&2
    exit 1
  fi
  if [ "$update" = 1 ]; then
    cp "$tmp/meta.txt" "$here/expected/meta.txt"
    echo "pin rewritten: $(wc -l < "$here/expected/meta.txt") lines"
  elif diff -u "$here/expected/meta.txt" "$tmp/meta.txt" > "$tmp/mdiff.txt"; then
    echo "ok   $(grep -c '^  ' "$tmp/meta.txt") metadata facts equal the pin"
  else
    head -40 "$tmp/mdiff.txt"
    echo "M6-T2a review metadata: FAILED (the output differs from expected/meta.txt)" >&2
    fail=1
  fi
else
  echo "skip metadata facts: no kotlin-metadata-jvm jar in $lib and ACHATES_KOTLIN_METADATA_JAR is unset (M6-T1b adds the jar)"
fi
[ "$update" = 1 ] && exit 0
[ "$fail" = 0 ] && echo "M6-T2a review probes: ok ($(tail -1 "$tmp/probes.txt"); $(grep '^reach ' "$tmp/p2k.txt" | head -1); $(grep -c '^form ' "$tmp/forms.txt") forms)"
exit $fail
