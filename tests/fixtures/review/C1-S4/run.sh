#!/usr/bin/env bash
# Reviewer fixtures for C1-S4 (the goldens of the 14 fixture files of step 4 and the second pass, 19 builds, under
# tests/fixtures/expected/{ir,lean,manifest,evidence}). Usage, from anywhere:
#   tests/fixtures/review/C1-S4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/C1-S4.md): for each of the 14 files and each compiler of its header, every golden (IR, manifest, Lean) and the
# evidence result are what the text gives for the file's class files, and each header part's verdict, reasons and evidence kinds are the
# text's: docs/ir-spec.md 2.7 (the batch and the sharing walk), 7 "The type rows (step 3)", 7.2 E2 item 3, L15 "Entry", L38.1 to L38.4
# (D1 to D4); docs/ownership.md 5.2 `statics` and 8 (`extracted_constants`); docs/fixture-format.md 2 to 4, 6.1, 6.2, 8 and 12.1;
# docs/naming.md "Constants (M5)". A golden is checked against the text, not against the tool.
# Checked here:
#   1. tools/headers4.py: the manifest, evidence and Lean goldens of the 19 builds against their headers (the header's own rules, 3.2 on
#      the reasons, 6.1's evidence table with MUTABLE_STATIC's choice and the witness rule, the evidence result's shape and its monitor and
#      static-read details, Main's registry, Funs.lean's definitions and its comment block from the IR and manifest goldens, Consts.lean's
#      definitions from the IR golden's constants by naming.md), 12 plants in memory and six header vectors.
#   2. tools/records4.py: every method record (status, reasons with detail, offset and line, `extracted_constants`) and every constant of
#      the 19 documents against expected/records.tsv, the records derived by hand from the listings, the bytecode and the text.
#   3. tools/facts4.py: the class files of the 19 builds read with javap against the facts that make each verdict the text's (the handler,
#      the second <clinit> and its nop, the writers and the subclass, the JDK superclass, B = A, the merge of [I and [J at the join and the
#      arraycopy's offsets and lines, the two stores of a row and the calls with T first).
#   4. tools/Load.java: L38.4 on the JVM alone: the four single holders define, link and initialize in a fresh loader with the platform
#      parent (so D4 is not why their reads are refused), LrA and LrB fail to link alone, each for want of the other, and link together.
#   5. probes/Variants4.asm through the CLI in a scratch root: a second <clinit>(I)V of `return` alone is accepted (the nop alone refuses
#      CsHolder), a one-way need links the class that needs nothing and refuses the other, a putstatic naming an unrelated class is a writer
#      (L38.2 "whatever owner"), and `evidence` judges the two REJECT parts with SR1 (b) naming that writer.
#   --deep adds 6. the 19 builds' goldens regenerated with no cache (fixtures golden --no-cache), and 7. achates evidence on the 14 files
#      with an empty cache, the deep profile and seed 7: 43 methods, every result equal to the committed one.
# Needs java and javac (the pinned JDK 21), javap, python3, bin/achates and the CLI's install, and the class files of
# `achates fixtures build --out build/fixtures` (the gate's build; the script builds the files it judges when they are missing). One JVM
# at a time, -XX:ActiveProcessorCount=1.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac javap python3; do
  command -v "$t" > /dev/null || { echo "C1-S4 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "C1-S4 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "C1-S4 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)

# The 14 files of C1-S4 (plan/C1-tasks.md, C1-S4, steps 1 and 2; tests/fixtures/CATALOG.md, "Notes on the C1-S4 files").
fixtures=(
  tests/fixtures/java/ownership/OwnStaticRowStored.java
  tests/fixtures/java/ownership/OwnStaticTablePassedToReader.java
  tests/fixtures/java/spec/JdkArraycopyObjectOperand.java
  tests/fixtures/java/spec/StaticJdkSuper.java
  tests/fixtures/java/spec/StaticTableUnreadAlias.java
  tests/fixtures/java/spec/StaticClinitHandler.asm
  tests/fixtures/java/spec/StaticClinitSecond.asm
  tests/fixtures/java/spec/StaticLoaderReuse.asm
  tests/fixtures/java/spec/StaticWriterUncalled.asm
  tests/fixtures/java/spec/StaticWriterViaSubclass.asm
  tests/fixtures/kotlin/ownership/OwnStaticRowStored.kt
  tests/fixtures/kotlin/ownership/OwnStaticTablePassedToReader.kt
  tests/fixtures/kotlin/spec/JdkArraycopyObjectOperand.kt
  tests/fixtures/kotlin/spec/StaticTableUnreadAlias.kt
)
missing=()
for f in "${fixtures[@]}"; do
  [ -f "$root/$f" ] || { fail "$f is gone (update the list of this set)"; continue; }
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  for c in $(sed -n 's|^// compilers: ||p' "$root/$f" | tr ',' ' '); do
    [ -d "$root/build/fixtures/$c/$stem" ] || { missing+=("$root/$f"); break; }
  done
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

echo "== 1. the manifest, evidence and Lean goldens against the headers, and the plants"
( cd "$root" && python3 "$here/tools/headers4.py" "$root" "${fixtures[@]}" --plant ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/headers.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 19 builds against their headers: 43 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant ' "$tmp/headers.txt")" = 13 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 12 plants reported, six header vectors"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

echo "== 2. every record and constant of the 19 documents against the pins of the text"
python3 "$here/tools/records4.py" "$root" "$here/expected/records.tsv" > "$tmp/records.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/records.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   19 builds: 52 method records and 16 constants equal to the pins of the text$' "$tmp/records.txt"; then ok "$(sed 's/^ok   //' "$tmp/records.txt")"
else fail "the records against expected/records.tsv (exit $rc)"; fi

echo "== 3. the class files of the 19 builds against the facts of the text (javap)"
python3 "$here/tools/facts4.py" "$root" --built "$root/build/fixtures" > "$tmp/facts.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/facts.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the class files of the 19 builds hold the facts of the text: 244 checks$' "$tmp/facts.txt"; then ok "$(sed 's/^ok   //' "$tmp/facts.txt")"
else fail "the class files against the facts (exit $rc)"; fi

echo "== 4. L38.4 on the JVM alone: the holders in a fresh loader with the platform parent"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -d "$tmp/cls" "$here/tools/Load.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; fail "tools/Load.java does not compile"; }
b="$root/build/fixtures/assembler/java/spec"
run_load() { java "${jvm[@]}" -cp "$tmp/cls" Load "$@" 2>&1; }
expect_load() {   # expect_load <what> <command output> <wanted line>...
  local what="$1" out="$2"; shift 2
  local w bad=0
  for w in "$@"; do grep -qxF -- "$w" <<<"$out" || { bad=1; echo "     missing: $w"; }; done
  [ "$(grep -c '^spec\.' <<<"$out")" = "$#" ] || { bad=1; echo "     $(grep -c '^spec\.' <<<"$out") lines, wanted $#"; }
  if [ "$bad" = 0 ]; then ok "$what"; else echo "$out" | sed 's/^/     /'; fail "$what"; fi
}
expect_load "ChHolder and ChClean define, link and initialize alone: the handler is the grammar's fault, not the JVM's" \
  "$(run_load "$b/StaticClinitHandler" spec.ChHolder spec.ChClean)" "spec.ChHolder: ok T=[5, 6, 7]" "spec.ChClean: ok T=[5, 6, 7]"
expect_load "CsHolder (49, two <clinit>) and CsClean define and initialize alone: the second <clinit> is inspected by the grammar, not refused by the JVM" \
  "$(run_load "$b/StaticClinitSecond" spec.CsHolder spec.CsClean)" "spec.CsHolder: ok T=[5, 6, 7]" "spec.CsClean: ok T=[5, 6, 7]"
expect_load "WuHolder and WswHolder define and initialize alone (their writers are never run); WswSub declares no T of its own" \
  "$(run_load "$b/StaticWriterUncalled" spec.WuHolder; run_load "$b/StaticWriterViaSubclass" spec.WswHolder spec.WswSub+spec.WswHolder)" \
  "spec.WuHolder: ok T=[5, 6, 7]" "spec.WswHolder: ok T=[5, 6, 7]" "spec.WswSub: java.lang.NoSuchFieldException: T" "spec.WswHolder: ok T=[5, 6, 7]"
expect_load "LrA and LrB fail to link alone, each for want of the other, and link in either order when one loader holds both" \
  "$(run_load "$b/StaticLoaderReuse" spec.LrA spec.LrB spec.LrA+spec.LrB spec.LrB+spec.LrA)" \
  "spec.LrA: java.lang.NoClassDefFoundError: spec/LrB <- java.lang.ClassNotFoundException: spec.LrB" \
  "spec.LrB: java.lang.NoClassDefFoundError: spec/LrA <- java.lang.ClassNotFoundException: spec.LrA" \
  "spec.LrA: ok T=[5, 6, 7]" "spec.LrB: ok T=[5, 6, 7]" "spec.LrB: ok T=[5, 6, 7]" "spec.LrA: ok T=[5, 6, 7]"

echo "== 5. probes/Variants4.asm through the CLI in a scratch root"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/java/spec" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M5\n' > "$sr/STATUS.md"
{ printf '// achates-fixture\n// source: jvm-spec\n// feature: Variants4\n// compilers: assembler\n// milestone: M5\n// covers: rule:statics\n'
  printf '// method: lrC(I)I\n// verdict: REJECT\n// reason: CLINIT_SIDE_EFFECT\n// evidence: none\n'
  printf '// method: woAt(I)I\n// verdict: REJECT\n// reason: MUTABLE_STATIC\n// evidence: static-read\n\n'
  cat "$here/probes/Variants4.asm"; } > "$sr/tests/fixtures/java/spec/Variants4.asm"
if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/pbuild.txt" 2>&1; then tail -3 "$tmp/pbuild.txt"; fail "the probe listing does not build"
else
  entries=()
  for m in csOk lrC lrD woAt; do entries+=("--entry=spec.Variants4#$m(I)I"); done
  if ! "$achates" extract --classpath "$sr/out/assembler/java/spec/Variants4" --compiler assembler --out "$sr/doc.json" "${entries[@]}" > "$tmp/pextract.txt" 2>&1; then
    tail -3 "$tmp/pextract.txt"; fail "achates extract on the probe"
  else
    python3 - "$sr/doc.json" > "$tmp/pdoc.txt" 2>&1 <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
for m in sorted(d['methods'], key=lambda m: m['id']):
    print(m['id'], json.dumps(m['refused'], separators=(',', ':')) if 'refused' in m else 'lifted')
for c in d.get('constants', []):
    print('constant %s#%s:%s %s' % (c['class'], c['name'], c['type'], json.dumps([a['elements'] for a in c['arrays']], separators=(',', ':'))))
PY
    want='spec.Variants4#csOk(I)I lifted
spec.Variants4#lrC(I)I [{"code":"CLINIT_SIDE_EFFECT","at":0}]
spec.Variants4#lrD(I)I lifted
spec.Variants4#woAt(I)I [{"code":"MUTABLE_STATIC","at":0}]
constant spec.CsOk#T:[I [["5","6","7"]]
constant spec.LrD#T:[I [["5","6","7"]]'
    if [ "$(cat "$tmp/pdoc.txt")" = "$want" ]; then ok "the probe's document: a second <clinit> of return alone accepted, a one-way need refuses one class and links the other, a putstatic naming an unrelated class is a writer"
    else diff <(echo "$want") "$tmp/pdoc.txt" | sed 's/^/     /'; fail "the probe's document against the text's verdicts"; fi
    "$achates" check --out "$sr/man.json" "$sr/doc.json" > "$tmp/pcheck.txt" 2>&1 && grep -q ': 4 method(s), 2 accepted, 2 rejected' "$tmp/pcheck.txt" \
      && ok "achates check on the probe: 2 accepted, 2 rejected" || { tail -2 "$tmp/pcheck.txt"; fail "achates check on the probe"; }
  fi
  "$achates" evidence --root "$sr" --built "$sr/out" --cache "$sr/cache" "$sr/tests/fixtures/java/spec/Variants4.asm" --verbose > "$tmp/pevidence.txt" 2>&1; rc=$?
  if [ "$rc" = 0 ] && grep -q '^evidence: 2 method(s) judged, 2 pass, 0 pending, 0 fail' "$tmp/pevidence.txt" \
     && grep -qF 'spec.Variants4#woAt(I)I: static-read pass: SR1 (b): getstatic @0 spec/WoHolder.T:[I; writer spec/WoHolder#poke()V putstatic @3 spec/WoOther.T:[I; SR2: no putstatic' "$tmp/pevidence.txt"; then
    ok "achates evidence on the probe: 2 parts pass, SR1 (b) names the writer that names the unrelated class"
  else tail -4 "$tmp/pevidence.txt" | sed 's/^/     /'; fail "achates evidence on the probe (exit $rc)"; fi
fi

if [ "$deep" = 1 ]; then
  echo "== 6. (--deep) the goldens of the 19 builds regenerated with no cache"
  # 136 = the seven modules of each of the 19 packages (133, M12-T4) and the JdkExternal_Template.lean of the three JdkArraycopyObjectOperand packages.
  ( cd "$root" && "$achates" fixtures golden --no-cache "${fixtures[@]}" ) > "$tmp/golden.txt" 2>&1; rc=$?
  tail -3 "$tmp/golden.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^golden IR: 19 document(s), 19 equal' "$tmp/golden.txt" && grep -q '^golden manifests: 19 manifest(s), 19 equal' "$tmp/golden.txt" \
     && grep -q '^golden Lean: 136 module(s) in 19 package(s), 136 equal' "$tmp/golden.txt"; then ok "19 IR documents, 19 manifests and 136 Lean files equal with no cache"
  else fail "fixtures golden --no-cache (exit $rc)"; fi
  echo "== 7. (--deep) achates evidence on the 14 files, an empty cache, the deep profile, seed 7"
  mkdir -p "$tmp/cache"
  ( cd "$root" && "$achates" evidence --cache "$tmp/cache" --profile deep --seed 7 "${fixtures[@]}" ) > "$tmp/evidence.txt" 2>&1; rc=$?
  tail -2 "$tmp/evidence.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 43 method(s) judged, 43 pass, 0 pending, 0 fail' "$tmp/evidence.txt" \
     && grep -q '^evidence results: 19 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/evidence.txt"; then ok "43 methods pass, 19 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
fi

if [ "$fails" = 0 ]; then echo "C1-S4 review fixtures: all ok"; exit 0; fi
echo "C1-S4 review fixtures: $fails FAILED"; exit 1
