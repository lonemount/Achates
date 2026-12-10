#!/usr/bin/env bash
# Reviewer probes for M6-T3a, step 0, round 1: "Task 3: the design" of plan/M6-tasks.md (KD1 to KD4: data classes, the companion's
# instance as one more production of L38.3, the marker of kotlinc's default arguments, the generated methods) before any text or
# code (docs/reviews/M6-T3a.md, "Step 0, round 1").
# Usage, from anywhere:
#   tests/fixtures/review/M6-T3a/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the output of tools/Probe3a.java equals expected/probes.txt and the CLI's verdicts of the probe entries equal
# expected/verdicts.txt; --update rewrites both pins (read their diffs). --deep is accepted and adds nothing yet.
#
# The property (plan/M6-tasks.md, KD2 and KD3; docs/ir-spec.md L38; docs/promise/assumptions.md, extracted_constants): a constant
# that the companion production lets extraction read is a function of the bytes of D and D$Companion and the pinned JDK alone, and
# a method that KD3 takes behaves on the JVM the same whatever its marker argument holds. tools/Probe3a.java compiles kt/Probe3a.kt
# and kt/Probe3b.kt with the pinned kotlinc (the CLI's own compiler, achates.fixture.Compilers, with the fixture flags), prints what
# it writes (versions, flags, fields, every <clinit> read against L38.3 and the production, every method whose last parameter is a
# reference and whether its slot is loaded, the argument before every $default and marker-constructor call), runs L38.4's fresh
# loader on the classes KD2 names (D alone, D with D$Companion, superinterfaces, a named companion, the companion at class-file
# versions 49 to 51 with and without frames), and runs the taken $default methods with null and other markers.
# expected/verdicts.txt is what the product (bin/achates extract --closure, then check) says today of the entries in entries.txt:
# the codes that refuse each construct before M6-T3b; M6-T3b's reviewer step re-pins it (the changed lines are the point).
# expected/reading.md is the reviewer's reading of the design for each probe, by hand; README.md has the findings.
#
# Round 2 (the redesign, decision "M6-T3a, the redesign"; docs/reviews/M6-T3a.md, "Step 0, round 2") adds kt/Probe3c.kt (companions
# whose functions need other unit classes to verify, KD3's private and vararg forms, KD4's overrides by class kind, a value class),
# the loader rows g to k (what C's verification loads, C named like a platform class under both readings of the loader, C's
# attributes, its constructors' flags, two outer classes naming one C) and an ASM caller with an argument that has an effect in the
# marker's place; their entries join entries.txt.
# The text's round 1 (docs/reviews/M6-T3a.md, "The text, round 1") adds the 10e example's classes p/A and p/B (assembled by the
# driver into the class-path directory, judged through entries.txt, with the Lean name of each accepted entry in the verdicts pin),
# tools/text10e.py (10e's example and violation patches parse and apply; docs/naming.md's name for the example's helper is the
# product's) and tools/census4.py (every Object-method entry of the stored golden manifests, pinned in expected/kd4-census.txt).
# M6-F7 (the first static entry, assembler/java/spec/AllStaticLink's static hashCode()I) has the census read each entry's ACC_STATIC
# in its class file (the fixtures built by bin/achates fixtures build under $tmp): instance entries print and count as before, a
# static one prints after the word `static` and counts on its own, and an ACCEPTED instance entry, OBJECT_METHOD on a static one or
# an IR golden whose receiver count disagrees with the flag fails whatever the pin says (README.md, "M6-F7, the KD4 census").
# None of the files carries the fixture marker: the reason codes are M6-T3a's text's to name, and the set waits for the D group
# (M6-T3b) from the switch on. About 13 CPU s (the in-process kotlinc and the CLI's JVMs are most of it).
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
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac; do command -v "$t" > /dev/null || { echo "M6-T3a review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T3a review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm asm-tree asm-util kotlin-compiler-embeddable kotlin-stdlib; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T3a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"

mkdir -p "$tmp/cls" "$tmp/out" "$tmp/cache"
echo "== compile tools/Probe3a.java"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Probe3a.java" || { echo "M6-T3a review: FAIL tools/Probe3a.java does not compile" >&2; exit 1; }
echo "== run the probes (kotlinc, ASM, fresh loaders, the JVM)"
if ! java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Probe3a "$here" "$tmp/out" > "$tmp/probes.txt" 2> "$tmp/err.txt"; then
  tail -20 "$tmp/err.txt" >&2
  echo "M6-T3a review: FAIL tools/Probe3a.java did not finish" >&2
  exit 1
fi
echo "== the product's verdicts of entries.txt today (extract --closure, check)"
entries=()
while IFS= read -r e; do [ -n "$e" ] && [ "${e:0:1}" != "#" ] && entries+=("--entry=$e"); done < "$here/entries.txt"
if ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" extract --compiler=kotlinc --classpath="$tmp/out/Probe3a:$tmp/out/Probe3b:$tmp/out/Probe3c:$stdlib" --closure --out="$tmp/ir.json" "${entries[@]}" > "$tmp/extract.txt" 2>&1; then
  tail -20 "$tmp/extract.txt" >&2
  echo "M6-T3a review: FAIL achates extract" >&2
  exit 1
fi
if ! ACHATES_CACHE="$tmp/cache" "$root/bin/achates" check --out="$tmp/manifest.json" "$tmp/ir.json" > "$tmp/check.txt" 2>&1; then
  tail -20 "$tmp/check.txt" >&2
  echo "M6-T3a review: FAIL achates check" >&2
  exit 1
fi
python3 - "$tmp/manifest.json" > "$tmp/verdicts.txt" <<'PY'
import json, sys
m = json.load(open(sys.argv[1]))
for e in sorted(m['methods'], key=lambda e: e['id']):
    rs = '; '.join(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in e.get('reasons', []))
    lean = ('  lean=' + e['lean']) if e.get('lean') else ''
    print(f"{e['status']:8s} {e['id']}  {rs}{lean}".rstrip())
PY
echo "== KD4's census of the stored golden manifests (tools/census4.py; each entry's ACC_STATIC read in its class file)"
mkdir -p "$tmp/census"
python3 "$here/tools/census4.py" "$root" "$tmp/census" > "$tmp/kd4-census.txt"; crc=$?
if [ "$crc" -ge 2 ]; then tail -3 "$tmp/kd4-census.txt" >&2; echo "M6-T3a review: FAIL tools/census4.py" >&2; exit 1; fi
if [ "$update" = 1 ]; then
  if [ "$crc" != 0 ]; then
    grep '^FAIL' "$tmp/kd4-census.txt" >&2
    echo "M6-T3a review: FAIL the census finds what KD4's text forbids; no pin rewritten" >&2; exit 1
  fi
  cp "$tmp/probes.txt" "$here/expected/probes.txt"
  cp "$tmp/verdicts.txt" "$here/expected/verdicts.txt"
  cp "$tmp/kd4-census.txt" "$here/expected/kd4-census.txt"
  echo "pins rewritten: $(wc -l < "$here/expected/probes.txt") probe lines, $(wc -l < "$here/expected/verdicts.txt") verdict lines, $(wc -l < "$here/expected/kd4-census.txt") census lines"
  exit 0
fi
fail=0
if [ "$crc" != 0 ]; then
  grep '^FAIL' "$tmp/kd4-census.txt" >&2
  echo "M6-T3a review KD4 census: FAILED (an entry that docs/ownership.md 6 forbids, whatever the pin says)" >&2; fail=1
fi
if diff -u "$here/expected/kd4-census.txt" "$tmp/kd4-census.txt" > "$tmp/diff3.txt"; then
  grep '^# ' "$tmp/kd4-census.txt" | sed 's/^# /ok   /'
else
  head -40 "$tmp/diff3.txt"; echo "M6-T3a review KD4 census: FAILED (the golden manifests' Object-method entries differ from expected/kd4-census.txt)" >&2; fail=1
fi
echo "== the text (docs/ir-spec.md 10e's example and patches; docs/naming.md's names for it; tools/text10e.py)"
if python3 "$here/tools/text10e.py" "$root" "$tmp/manifest.json"; then :; else echo "M6-T3a review text: FAILED (docs/ir-spec.md 10e or docs/naming.md disagrees with its own example or the product)" >&2; fail=1; fi
if diff -u "$here/expected/probes.txt" "$tmp/probes.txt" > "$tmp/diff.txt"; then
  echo "ok   $(grep -c '^  [a-k]  ' "$tmp/probes.txt") loader lines, $(grep -c '^class ' "$tmp/probes.txt") classes and $(grep -c 'KD3-marker' "$tmp/probes.txt") KD3 markers equal the pin"
else
  head -60 "$tmp/diff.txt"; echo "M6-T3a review probes: FAILED (the output differs from expected/probes.txt)" >&2; fail=1
fi
if diff -u "$here/expected/verdicts.txt" "$tmp/verdicts.txt" > "$tmp/diff2.txt"; then
  echo "ok   $(grep -c '^ACCEPTED' "$tmp/verdicts.txt") accepted and $(grep -c '^REJECTED' "$tmp/verdicts.txt") rejected entries equal the pin"
else
  head -60 "$tmp/diff2.txt"; echo "M6-T3a review verdicts: FAILED (the product's verdicts differ from expected/verdicts.txt)" >&2; fail=1
fi
[ "$fail" = 0 ] && echo "M6-T3a review probes: ok ($(tail -1 "$tmp/probes.txt"))"
exit $fail
