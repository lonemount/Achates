#!/usr/bin/env bash
# Reviewer fixtures for M6-F5 (the test writer's 21 files of the coverage asks carried from M5, CATALOG.md "The coverage asks carried
# from M5 (M6-F5)", and the triage step's goldens of the 17 group-none files, since round 2 of UnsupClassNameGrammar's two files, and
# since M6-T1c's activation (group N's waiting lines removed; triage's 42052ceb3) of UnsupNelDetail's two, under
# tests/fixtures/expected/{ir,manifest,lean,evidence}).
# Usage, from anywhere:
#   tests/fixtures/review/M6-F5/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M6-F5.md): for each of the 17 group-none files, the header's verdicts, reasons and evidence kinds are
# what the texts give for its class files under every compiler of the header (docs/ir-spec.md 2.7, section 7 with 7.1 and 7.2, L38;
# docs/ownership.md sections 3 to 8; docs/naming.md; docs/fixture-format.md 2 to 4, 6.1, 6.2, 7, 8, 12.1); every golden (IR,
# manifest, Lean) and evidence result says the same; each Kotlin file and its Java twin say the same; UnsupNelDetail (group N) waited
# with no golden until M6-T1c's activation and is judged like the group-none files since; and the catalog keeps every row it had, with
# one entry per stem that agrees with its files. Round 2 adds the class-name
# file UnsupClassNameGrammar (listing and Kotlin twin): its verdicts are docs/ownership.md section 3's class-name guard, applied
# before the type fixed point, and its row's group, its waiting lines and its goldens agree (plan/M6-tasks.md, "Waiting lines at the
# switch" and R8; docs/fixture-format.md 3.1, `waiting-active`). A golden is checked against the texts, the class files and the JVM,
# never against the tool.
# Checked here:
#   1. tools/headers9.py: the manifest, evidence and Lean goldens of the 28 builds against their headers by the format's own rules
#      (parts, selectors and witnesses resolved by javap, the `.asm` primary class, 3.2's reason comparison, 6.1's evidence kinds and
#      6.2's details for static-write, static-read and shared-vs-copied, Funs.lean's comments in naming.md's spelling, Main.lean's
#      registry, ir_sha256), and 43 plants in memory (since M6-T1c's activation three on UnsupNelDetail: a manifest and an evidence
#      result that give another verdict, and N8's raw U+0085 in the checker's detail).
#   2. tools/scan9.py: every method record of the 26 documents derived again from `javap -c -p -s -l` by section 7's steps (a type
#      analysis of its own for step 3's rows and for E2 item 3's operand types), 7.1's closure and M*, E1/E2 (the blocked range fills
#      included), L38 with tools/Batch9.java's extraction and walk of 2.7 on the JVM, then the checker's S* over the own reasons
#      pinned in expected/checker.tsv: status and reasons (code, detail with V-RSN-1's U+FFFD, at, line) equal to the manifest's and
#      the IR's; the IR's `constants` equal the JVM's records of the keys that lifted methods read; the accepted records' words,
#      externals and hazards as pinned by hand in expected/records.tsv; 264 plants.
#   3. tools/ir9.py (28 documents): every JDK call of the lifted bodies in 7.2's IR form (target, arguments, the null checks in parameter order with
#      the call's line, no size or index check of its own), every static read in 2.7's form, and the javac and ECJ goldens one
#      document but for `compiler`; 102 plants.
#   4. tools/lean9.py (28 packages): Types, Consts, Bridge, Main and JdkExternal_Template written again from the IR and manifest
#      goldens by docs/naming.md and ir-spec 7.2 and compared byte for byte, and Funs.lean up to its bodies (imports, comments,
#      signatures, the JDK model names each function uses); the structures and formats of the value and owned classes only, by
#      names9.py's type classes; 238 plants.
#   4a. tools/names9.py (round 2): UnsupClassNameGrammar's two builds derived again from javap: the class set and records of
#      ir-spec 2.6, section 3's type classes with the class-name guard before the fixed point, each method's own reasons, S* and
#      the closure reasons of section 8, closed_world, and the accepted entries as pinned by hand; 10 plants.
#   5. tools/catalog9.py: the rows of 3.14 and 3.15 kept (expected/catalog-base.txt), one entry row per M6-F5 stem whose M and Status
#      agree with its files (CATALOG.md section 0), the section's group per file, the class-name file of plan/M6-tasks.md's list, no
#      waiting line and every golden (IR, manifest, evidence, the five Lean modules) of every file, group N's too since M6-T1c's
#      activation removed its lines, the twins' headers agree; 18 plants (five on UnsupNelDetail: a line back as M6-S1 wrote it,
#      a directory line over it, a manifest golden and a Lean module gone, the whole state before the activation), three of them
#      round 1's F1 and F2 as the branch had them (the in-memory repair of round 1 is gone: the branch holds the repair since
#      ee7ff9173, and the judge reads it). Round 2's F3: the class-name row says group N, and the files have goldens and no waiting
#      line; `--routes` applies each of F3's two repairs in memory and finds nothing on either (2 plants each; since M6-T1c's
#      activation route (b), group N, has no line and every golden, and round 2's (b), the lines and no golden, is one of its plants).
#   6. probes/Probes9.java, KtProbes9.kt and Probes9Asm.asm through the CLI in a scratch root (fixtures build --root, extract
#      --closure, check), pinned in expected/probes-*.txt and derived again by scan9.py where it is the lifter's: the claims beside the
#      headers (the zero-length and empty writes M6-F5 dropped, a wrapper of a wrapper, a helper that reads a reference static, a copy
#      that links in a caller that 7.1 or the structurer alone refuses, a null source, [Z and [B, a blocked range fill, Kotlin's
#      IntArray.fill and copyOf, U+0085 in an absent callee's and in a rejected callee's name); and probes/Probes9Names.asm, the
#      class-name guard (expected/probes-names.txt, 21 records, each derived again by names9.py --probe; 4 plants).
#   --deep adds 7. the goldens of the 21 files regenerated with no cache (fixtures golden --no-cache), 8. achates evidence on them
#      with an empty cache, the deep profile and seed 7, every result equal to the committed one, and 9. the differential of the
#      probe's callTwice, whose callee is a static method of a refused class (a scratch root whose lean/ is the checkout's).
# Needs java and javap (the pinned JDK 21), python3, bin/achates and the CLI's install (its kotlin-stdlib jar resolves platform
# calls), and the class files of `achates fixtures build --out build/fixtures` (the gate's build; the script builds the files it
# judges when they are missing). One JVM at a time, -XX:ActiveProcessorCount=1.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javap python3; do
  command -v "$t" > /dev/null || { echo "M6-F5 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M6-F5 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M6-F5 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
export PYTHONUTF8=1 LC_ALL=C.UTF-8 PYTHONDONTWRITEBYTECODE=1   # names9.py and lean9.py import scan9.py and names9.py: no __pycache__ in the set
stdlib="$(ls "$root"/frontend/cli/build/install/achates/lib/kotlin-stdlib-[0-9]*.jar 2> /dev/null | head -1)"
[ -n "$stdlib" ] || { echo "M6-F5 review: FAIL the CLI's install has no kotlin-stdlib jar" >&2; exit 1; }

# The 17 group-none files of M6-F5 (tests/fixtures/CATALOG.md, "The coverage asks carried from M5 (M6-F5)") and, since M6-T1c's
# activation removed group N's waiting lines, UnsupNelDetail's two (expected/checker.tsv pins its callee's ALIAS_RETURN).
judged=()
for s in OwnJdkStaticFill OwnJdkCopyOfFresh OwnJdkConstPackage OwnExternalRefusedCaller OwnIdentityCopyLinked OwnStaticNonFinalRead; do
  judged+=("tests/fixtures/java/ownership/$s.java" "tests/fixtures/kotlin/ownership/$s.kt")
done
judged+=(tests/fixtures/java/spec/StaticBatchMix.java tests/fixtures/kotlin/spec/StaticBatchMix.kt tests/fixtures/java/spec/UnsupArraycopyDead.asm
         tests/fixtures/java/spec/UnsupNelDetailLifter.asm tests/fixtures/kotlin/spec/UnsupNelDetailLifter.kt
         tests/fixtures/java/spec/UnsupNelDetail.asm tests/fixtures/kotlin/spec/UnsupNelDetail.kt)
scanned=("${judged[@]}")   # scan9.py's lifter derivation has no object instructions; names9.py derives the class-name files
names=(tests/fixtures/java/spec/UnsupClassNameGrammar.asm tests/fixtures/kotlin/spec/UnsupClassNameGrammar.kt)
judged+=("${names[@]}")
missing=()
for f in "${judged[@]}"; do
  [ -f "$root/$f" ] || { fail "$f is gone (update the list of this set)"; continue; }
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  case "$f" in
    *.kt) cs=kotlinc ;;
    *.asm) cs=assembler ;;
    *) cs="javac ecj" ;;
  esac
  for c in $cs; do [ -d "$root/build/fixtures/$c/$stem" ] || { missing+=("$root/$f"); break; }; done
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

echo "== 1. the manifest, evidence and Lean goldens against the headers, and the plants"
( cd "$root" && python3 "$here/tools/headers9.py" "$root" --built "$root/build/fixtures" --plant "${judged[@]}" ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL \|Traceback\|Error' "$tmp/headers.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 28 builds against their headers: 153 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/headers.txt")" = 43 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 43 plants caught"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

echo "== 2. every method record of the 26 documents derived from the class files, the texts and the JVM"
( cd "$root" && python3 "$here/tools/scan9.py" "$root" --built "$root/build/fixtures" --stdlib "$stdlib" --checker "$here/expected/checker.tsv" \
  --records "$here/expected/records.tsv" --plant "${scanned[@]}" ) > "$tmp/scan.txt" 2>&1; rc=$?
grep '^FAIL \|Traceback\|Error' "$tmp/scan.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q "^ok   26 builds: 147 method records derived from the class files and the texts equal the manifests' and the IR's (57 accepted records pinned, 20 checker pins)$" "$tmp/scan.txt" \
   && grep -q '^ok   264 plants caught$' "$tmp/scan.txt"; then ok "$(grep '^ok   26 builds' "$tmp/scan.txt" | sed 's/^ok   //'), 264 plants caught"
else fail "the records derived from the class files (exit $rc)"; fi

echo "== 3. the JDK calls and static reads of the IR goldens in 7.2's and 2.7's forms; the javac/ECJ twins"
( cd "$root" && python3 "$here/tools/ir9.py" "$root" --plant "${judged[@]}" ) > "$tmp/ir.txt" 2>&1; rc=$?
grep '^FAIL \|Traceback\|Error' "$tmp/ir.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   28 IR documents: 90 JDK calls in the form of 7.2 and every static read in the form of 2.7; 7 javac/ECJ twins equal$' "$tmp/ir.txt" \
   && grep -q '^ok   102 plants caught$' "$tmp/ir.txt"; then ok "$(grep '^ok   28 IR' "$tmp/ir.txt" | sed 's/^ok   //'), 102 plants caught"
else fail "the IR forms (exit $rc)"; fi

echo "== 4. the Lean goldens written again from the IR and manifest goldens"
( cd "$root" && python3 "$here/tools/lean9.py" "$root" --plant "${judged[@]}" ) > "$tmp/lean.txt" 2>&1; rc=$?
grep '^FAIL \|Traceback\|Error' "$tmp/lean.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   28 packages: 144 Lean modules equal the text derived from the IR and manifest goldens by docs/naming.md (Funs.lean up to its bodies)$' "$tmp/lean.txt" \
   && grep -q '^ok   238 plants caught$' "$tmp/lean.txt"; then ok "$(grep '^ok   28 packages' "$tmp/lean.txt" | sed 's/^ok   //'), 238 plants caught"
else fail "the Lean goldens against naming.md (exit $rc)"; fi

echo "== 4a. the class-name files derived by section 3's guard from the class files"
( cd "$root" && python3 "$here/tools/names9.py" "$root" --built "$root/build/fixtures" --plant "${names[@]}" ) > "$tmp/names.txt" 2>&1; rc=$?
grep '^FAIL \|Traceback\|Error' "$tmp/names.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   2 builds: 12 records derived by the class-name guard of ownership.md section 3 equal the manifests and the IR$' "$tmp/names.txt" \
   && grep -q '^10 plants caught$' "$tmp/names.txt"; then ok "$(grep '^ok   2 builds' "$tmp/names.txt" | sed 's/^ok   //'), 10 plants caught"
else fail "the class-name files against section 3 (exit $rc)"; fi

echo "== 5. the catalog rows, the waiting lines and which files have goldens"
python3 "$here/tools/catalog9.py" "$root" --plant --routes > "$tmp/catalog.txt" 2>&1; rc=$?
grep '^FAIL \|Traceback\|Error' "$tmp/catalog.txt" | cut -c1-400
if [ "$rc" = 0 ] && grep -q '^ok   21 files: ' "$tmp/catalog.txt" && [ "$(grep -c '^ok   plant caught' "$tmp/catalog.txt")" = 18 ] \
   && [ "$(grep -c '^ok   route [ab] (group [Nnoe]*): F3 repaired this way, the judge finds nothing; 2 of 2 plants caught$' "$tmp/catalog.txt")" = 2 ]; then
  ok "$(grep '^ok   21 files' "$tmp/catalog.txt" | sed 's/^ok   //'), 18 plants caught, F3's two repair routes clean"
else fail "the catalog rows, the waiting lines and the goldens (exit $rc)"; fi

echo "== 6. the probes through the CLI in a scratch root"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/java/ownership" "$sr/tests/fixtures/kotlin/ownership" "$sr/tests/fixtures/java/spec" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$sr/STATUS.md"
hdr() { printf '// achates-fixture\n// source: %s\n// feature: %s\n// compilers: %s\n// milestone: M6\n// verdict: REJECT\n// reason: UNSUPPORTED_TYPE\n// evidence: none\n%s\n\n' "$1" "$2" "$3" "$4"; }
{ hdr ownership-rule Probes9 'javac, ecj' '// covers: rule:statics'; cat "$here/probes/Probes9.java"; } > "$sr/tests/fixtures/java/ownership/Probes9.java"
{ hdr ownership-rule KtProbes9 kotlinc '// covers: rule:statics'; cat "$here/probes/KtProbes9.kt"; } > "$sr/tests/fixtures/kotlin/ownership/KtProbes9.kt"
{ hdr jvm-spec Probes9Asm assembler ''; cat "$here/probes/Probes9Asm.asm"; } > "$sr/tests/fixtures/java/spec/Probes9Asm.asm"
{ hdr jvm-spec Probes9Names assembler '// covers: rule:type-classes'; cat "$here/probes/Probes9Names.asm"; } > "$sr/tests/fixtures/java/spec/Probes9Names.asm"
if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/pbuild.txt" 2>&1; then tail -3 "$tmp/pbuild.txt"; fail "the probes do not build"
else
  pn=0
  for spec in "javac:java/ownership/Probes9:ownership.Probes9" "kotlinc:kotlin/ownership/KtProbes9:ownership.KtProbes9Kt" "assembler:java/spec/Probes9Asm:spec.Probes9Asm"; do
    IFS=: read -r c stem cls <<< "$spec"
    pcls="$sr/out/$c/$stem"
    entries=()
    while IFS=$'\t' read -r id rest; do
      case "$id" in ''|'#'*) continue ;; esac
      entries+=("--entry=$id")
    done < "$here/expected/probes-$c.txt"
    if ! "$achates" extract --closure --classpath "$pcls" --compiler "$c" --out "$sr/$c.doc.json" "${entries[@]}" > "$tmp/px-$c.txt" 2>&1; then
      tail -3 "$tmp/px-$c.txt"; fail "achates extract on the $c probe"; continue
    fi
    if ! "$achates" check --out "$sr/$c.man.json" "$sr/$c.doc.json" > "$tmp/pc-$c.txt" 2>&1; then
      tail -3 "$tmp/pc-$c.txt"; fail "achates check on the $c probe"; continue
    fi
    python3 "$here/tools/scan9.py" "$root" --stdlib "$stdlib" --probe "$sr/$c.man.json" "$pcls" "$here/expected/probes-$c.txt" > "$tmp/probe-$c.txt" 2>&1; rc=$?
    grep '^FAIL \|Traceback' "$tmp/probe-$c.txt" | cut -c1-400
    n="$(sed -n 's/^ok   \([0-9]*\) probe methods as pinned$/\1/p' "$tmp/probe-$c.txt")"
    if [ "$rc" = 0 ] && [ -n "$n" ]; then pn=$((pn + n)); else fail "the $c probe against expected/probes-$c.txt (exit $rc)"; fi
  done
  if [ "$pn" = 25 ]; then ok "the probes' 25 records as pinned (18 javac, 3 kotlinc, 4 assembler), 18 of them derived again by scan9.py"
  else fail "the probes: $pn of 25 records as pinned"; fi
  pcls="$sr/out/assembler/java/spec/Probes9Names"
  entries=()
  while IFS=$'\t' read -r id rest; do
    case "$id" in ''|'#'*) continue ;; esac
    entries+=("--entry=$id")
  done < "$here/expected/probes-names.txt"
  if ! "$achates" extract --closure --classpath "$pcls" --compiler assembler --out "$sr/names.doc.json" "${entries[@]}" > "$tmp/px-names.txt" 2>&1; then
    tail -3 "$tmp/px-names.txt"; fail "achates extract on the class-name probe"
  elif ! "$achates" check --out "$sr/names.man.json" "$sr/names.doc.json" > "$tmp/pc-names.txt" 2>&1; then
    tail -3 "$tmp/pc-names.txt"; fail "achates check on the class-name probe"
  else
    python3 "$here/tools/names9.py" "$root" --probe "$sr/names.man.json" "$sr/names.doc.json" "$pcls" "$here/expected/probes-names.txt" --plant > "$tmp/probe-names.txt" 2>&1; rc=$?
    grep '^FAIL \|Traceback' "$tmp/probe-names.txt" | cut -c1-400
    if [ "$rc" = 0 ] && grep -q '^ok   21 probe records: the class-name guard derived from the class files$' "$tmp/probe-names.txt" \
       && grep -q '^4 plants caught$' "$tmp/probe-names.txt"; then ok "the class-name probe's 21 records as pinned and derived again by names9.py, 4 plants caught"
    else fail "the class-name probe against expected/probes-names.txt (exit $rc)"; fi
  fi
fi

if [ "$deep" = 1 ]; then
  echo "== 7. (--deep) the goldens of the 21 files regenerated with no cache"
  ( cd "$root" && "$achates" fixtures golden --no-cache "${judged[@]}" ) > "$tmp/golden.txt" 2>&1; rc=$?
  tail -3 "$tmp/golden.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^golden IR: 28 document(s), 28 equal' "$tmp/golden.txt" && grep -q '^golden manifests: 28 manifest(s), 28 equal' "$tmp/golden.txt" \
     && grep -q '^golden Lean: 200 module(s) in 28 package(s), 200 equal' "$tmp/golden.txt" && ! grep -q ' differ' "$tmp/golden.txt"; then ok "28 IR documents, 28 manifests and 200 Lean files equal with no cache (seven modules a package since M12-T4, four templates)"
  else fail "fixtures golden --no-cache (exit $rc)"; fi
  echo "== 8. (--deep) achates evidence on the 21 files, an empty cache, the deep profile, seed 7"
  mkdir -p "$tmp/cache"
  ( cd "$root" && ACHATES_CACHE="$tmp/cache" "$achates" evidence --cache "$tmp/cache" --profile deep --seed 7 "${judged[@]}" ) > "$tmp/evidence.txt" 2>&1; rc=$?
  grep -v '^Build completed' "$tmp/evidence.txt" | tail -2 | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 153 method(s) judged, 153 pass, 0 pending, 0 fail' "$tmp/evidence.txt" \
     && grep -q '^evidence results: 28 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/evidence.txt"; then ok "153 methods pass, 28 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
  echo "== 9. (--deep) the differential of a caller of a static method of a refused class (probes/Probes9Names.asm, callTwice)"
  er="$tmp/eroot"
  mkdir -p "$er/tests/fixtures/java/spec" "$tmp/ecache"
  cp "$root/versions.toml" "$er/" && ln -s "$root/lean" "$er/lean"
  printf '# STATUS\n\n**Milestone:** M6\n' > "$er/STATUS.md"
  { printf '// achates-fixture\n// source: jvm-spec\n// feature: Probes9Names\n// compilers: assembler\n// milestone: M6\n// covers: rule:type-classes\n'
    printf '// verdict: ACCEPT\n// evidence: diff+monitor\n// method: callTwice(I)I\n\n'; cat "$here/probes/Probes9Names.asm"; } > "$er/tests/fixtures/java/spec/Probes9Names.asm"
  if ! "$achates" fixtures build --root "$er" --out "$er/build/fixtures" > "$tmp/ebuild.txt" 2>&1; then tail -3 "$tmp/ebuild.txt"; fail "the callTwice probe does not build"
  else
    ACHATES_CACHE="$tmp/ecache" "$achates" evidence --root "$er" --cache "$tmp/ecache" "$er/tests/fixtures/java/spec/Probes9Names.asm" > "$tmp/eprobe.txt" 2>&1; rc=$?
    grep -v '^Build completed' "$tmp/eprobe.txt" | grep '^evidence:' | sed 's/^/     /'
    if [ "$rc" = 0 ] && grep -q '^evidence: 1 method(s) judged, 1 pass, 0 pending, 0 fail' "$tmp/eprobe.txt"; then ok "callTwice's differential passes: the static method of spec.Hy-phen9 runs, no codec reads the class name"
    else fail "the callTwice differential (exit $rc)"; fi
  fi
fi

if [ "$fails" = 0 ]; then echo "M6-F5 review fixtures: all ok"; exit 0; fi
echo "M6-F5 review fixtures: $fails FAILED"; exit 1
