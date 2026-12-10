#!/usr/bin/env bash
# Reviewer fixtures for M5-F4 (the goldens of the 20 fixture files of M4's open coverage asks, 26 builds, under
# tests/fixtures/expected/{ir,lean,manifest,evidence}). Usage, from anywhere:
#   tests/fixtures/review/M5-F4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M5-F4.md): each golden is what the text says for its fixture's class files (docs/ir-spec.md 2.2, 2.6,
# sections 7 and 7.1, L19 and 3.2.3, L29, L31 to L35; docs/naming.md; docs/ownership.md section 3; docs/fixture-format.md), and each
# header part's verdict and reasons are the ones that text gives. The text is the one of decision "M5-F4, review round 1: F1 and F2"
# (3c619422): L34 step 2 and 2.6 count every superclass and superinterface of a class whose selection is computed, whether or not the
# selection reads it (F1, option (b)); a comment spells a character that rule 3 does not write as `\u{<hex>}` (F2, option (b)), in
# the lists of the methods refused by the lifter and rejected by the checker alike (G1's phrase, 2c4ee3f0).
# Checked here, with the text read again and not the tool:
#   1. tools/Refusals5.java, a second reading of section 7 (steps 1 to 4), 7.1 (R, S0, M*), L19 (d) by 3.2.3, L29's Kotlin calls and
#      2.6 (a class that cannot be written, closed up the superclasses; every supertype of a class whose selection L34 step 2 computes;
#      the class set and its records), on the class files of every build: the IR golden holds exactly its records, reasons (code,
#      detail with U+FFFD for a control character, at, line, order) and class records; and every header part agrees with the reading
#      (an ACCEPT part is lifted, a REJECT part refused with the part's codes and details).
#   2. power of 1: errors planted in memory in the goldens (12 kinds), each reported; five other readings of one sentence each must
#      disagree with the goldens (noTaint, downTaint, noFffd, ldcModeledOnly, and selectReads, the L34 clause before the decision:
#      it must disagree exactly on F1's three lines of NamesUnwritableOverrider#viaSuperIface).
#   3. tools/headers5.py: the manifest, evidence and Lean goldens of the 26 builds against their headers (fixture-format 3.2, 6.1,
#      6.2, 8; Main's registry), and six planted errors.
#   4. tools/leancomments.py: docs/naming.md "Names" rules 1 and 3 on every comment line of every Lean golden (a `\u{<hex>}` only in
#      a comment the text gives that spelling, canonical, of a character not written as it is; no other character), and the comment
#      block of every Funs.lean regenerated from its IR and manifest goldens byte for byte; seven plants, two controls (the second
#      G1's: an escape in the checker's list), the spelling's vectors. Then probes/Comments.asm through the CLI (extract, check, lean):
#      its Funs.lean against the same reading, the checker's list among it (G1's line, `aliasDot\u{b7}`), and a method whose name
#      rule 3 does not write refused by `achates check`.
#   5. L34 step 2 at the lifter: probes/SelectReads.asm in the same scratch root, extracted with the CLI, against Refusals5 --probe:
#      every record the text's (21); with -Dalt=selectReads exactly the 14 pinned records differ (the probe tells the two readings
#      apart: seven callers whose candidate has a supertype that cannot be written and that its selection does not read, and their
#      targets).
#   --deep adds 6. the 26 builds' goldens regenerated with no cache (fixtures golden --no-cache), and 7. achates evidence on the 20
#      files with an empty cache, the deep profile and seed 7: 154 methods, every result equal to the committed one.
# Needs java and javac (the pinned JDK 21), python3, bin/achates and the CLI's install (the pinned ASM, Jackson and Kotlin standard
# library jars), and the class files of `achates fixtures build --out build/fixtures` (the gate's build; the script builds the files
# it judges when they are missing). One JVM at a time, -XX:ActiveProcessorCount=1.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
# The gate's rule (M5-t0cost-f2): check 4 reads every Lean golden package, and the packages grow with every fixture (1,869 at M5's end, 5 CPU s).
# In the gate it reads GATE_PACKAGES of them, picked by tools/leancomments.py's rule (--pick: the smallest SHA-256 of "M5-F4:" and the path
# under tests/fixtures/expected/lean), and counts the modules and blocks of every package by their names (the guard of 8,000 and 1,600).
# --deep reads every package. The plants and the probe name their files.
GATE_PACKAGES=400
pick=(); [ "$deep" = 1 ] || pick=(--pick "$GATE_PACKAGES")
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "M5-F4 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M5-F4 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M5-F4 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"   # the caller's after: the gate's trace option (M5-T10b R3)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M5-F4 review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
cp=""
for j in "$lib"/asm-*.jar "$lib"/jackson-*.jar "$lib"/kotlin-stdlib-[0-9]*.jar; do [ -f "$j" ] && cp="$cp${cp:+:}$j"; done
[ -n "$cp" ] || { echo "M5-F4 review: FAIL no ASM or Jackson jar in $lib" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$cp" -d "$tmp/cls" "$here/tools/Refusals5.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-F4 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

# The 20 files of M5-F4 (plan/M5-tasks.md, M5-F4; tests/fixtures/CATALOG.md, "Notes on the M5-F4 files").
fixtures=(
  tests/fixtures/java/spec/CallNarrowConstRange.asm
  tests/fixtures/java/spec/CallNarrowExnCtorDrop.java
  tests/fixtures/java/spec/CallNarrowExnCtorRaw.asm
  tests/fixtures/java/spec/CtorWritesTwoParams.java
  tests/fixtures/java/spec/DispatchUnreferencedImpl.java
  tests/fixtures/java/spec/FieldNarrowRaw65535.asm
  tests/fixtures/java/spec/FieldNarrowTogether.java
  tests/fixtures/java/spec/FieldSameNameTypes.asm
  tests/fixtures/java/spec/NamesDetailControl.asm
  tests/fixtures/java/spec/NamesUnwritableOverrider.asm
  tests/fixtures/java/spec/NamesUnwritableSubclass.asm
  tests/fixtures/java/spec/ObjSiblingRowsWrite.java
  tests/fixtures/java/spec/ThrowNameGrammar.java
  tests/fixtures/java/spec/ThrowNameGrammarRaw.asm
  tests/fixtures/kotlin/spec/CallNarrowExnCtorDrop.kt
  tests/fixtures/kotlin/spec/CtorWritesTwoParams.kt
  tests/fixtures/kotlin/spec/DispatchUnreferencedImpl.kt
  tests/fixtures/kotlin/spec/FieldNarrowTogether.kt
  tests/fixtures/kotlin/spec/ObjSiblingRowsWrite.kt
  tests/fixtures/kotlin/spec/ThrowNameGrammar.kt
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

echo "== 1 and 2. the IR goldens and the header parts against the second reading of sections 7, 7.1, 3.2.3 and 2.6, and the plants"
( cd "$root" && java "${jvm[@]}" -Dplant=1 -cp "$cp:$tmp/cls" Refusals5 "$root" "${fixtures[@]}" ) > "$tmp/out.txt" 2>&1; rc=$?
summary="$(grep ' documents judged, ' "$tmp/out.txt" | tail -1)"
plants="$(grep ' planted goldens reported$' "$tmp/out.txt" | tail -1)"
grep '^rows that fired: ' "$tmp/out.txt" | sed 's/^/     /'
grep '^FAIL \|^undecided ' "$tmp/out.txt"
if [ "$rc" = 0 ] && [[ "$summary" =~ ^26\ documents\ judged,\ ([0-9]+)\ records\ \(([0-9]+)\ refused,\ ([0-9]+)\ lifted\),\ 154\ header\ parts,\ 0\ undecided,\ 0\ failures$ ]] \
   && [ "${BASH_REMATCH[1]}" -ge 171 ]; then ok "the second reading gives every golden's records, reasons and class records, and every header part ($summary)"
else fail "the second reading of sections 7, 7.1, 3.2.3 and 2.6 against the goldens and the headers: exit $rc, '$summary' (wanted 26 documents, at least 171 records, 154 header parts, 0 undecided, 0 failures)"; fi
if [[ "$plants" =~ ^([0-9]+)\ of\ ([0-9]+)\ planted ]] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] && [ "${BASH_REMATCH[2]}" -ge 170 ]; then ok "power: $plants"
else fail "power: '$plants' (wanted every plant reported, at least 170)"; fi
f1='NamesUnwritableOverrider.asm (assembler): \(the records are not the run set of 7.1: golden only \[\], reading only \[spec.UoSq3#area()I\]\|spec.NamesUnwritableOverrider#viaSuperIface(I)I: refused\|the header: spec.NamesUnwritableOverrider#viaSuperIface(I)I: REJECT\)'
for alt in noTaint downTaint noFffd ldcModeledOnly selectReads; do
  ( cd "$root" && java "${jvm[@]}" -Dalt="$alt" -cp "$cp:$tmp/cls" Refusals5 "$root" "${fixtures[@]}" ) > "$tmp/alt-$alt.txt" 2>&1; rc=$?
  n="$(grep -c '^FAIL ' "$tmp/alt-$alt.txt")"
  m="$(grep '^FAIL ' "$tmp/alt-$alt.txt" | grep -vc "$f1")"   # the FAIL lines beside the three of F1's method
  if [ "$alt" = selectReads ]; then
    # the clause before the decision: it lifts viaSuperIface (cha to UoSq3.area), and differs from the goldens there and nowhere else
    if [ "$rc" = 1 ] && [ "$n" = 3 ] && [ "$m" = 0 ]; then ok "the reading 'selectReads' (L34 before the decision) differs from the goldens on exactly F1's three lines"
    else fail "the reading 'selectReads' (exit $rc, $n FAIL line(s), $m beside F1's; wanted exactly F1's three)"; fi
  elif [ "$rc" = 1 ] && [ "$m" -ge 1 ]; then ok "the reading '$alt' differs from the goldens ($m FAIL line(s))"
  else fail "the reading '$alt' does not differ from the goldens (exit $rc, $n FAIL line(s), $m beside F1's)"; fi
done

echo "== 3. the manifest, evidence and Lean goldens against the headers"
( cd "$root" && python3 "$here/tools/headers5.py" "$root" "${fixtures[@]}" --plant ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/headers.txt"
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 26 builds against their headers: 154 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant ' "$tmp/headers.txt")" = 6 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 6 plants reported"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

# The scratch root of checks 4 and 5: the two probe listings with a header each, built with the CLI.
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/java/spec"
cp "$root/versions.toml" "$sr/"
printf '# STATUS\n\n**Milestone:** M5\n' > "$sr/STATUS.md"
for probe in SelectReads:UNRESOLVED_DISPATCH Comments:FLOAT; do
  { printf '// achates-fixture\n// source: jvm-spec\n// feature: %s\n// compilers: assembler\n// milestone: M5\n// verdict: REJECT\n// reason: %s\n// evidence: none\n\n' "${probe%%:*}" "${probe#*:}"
    cat "$here/probes/${probe%%:*}.asm"; } > "$sr/tests/fixtures/java/spec/${probe%%:*}.asm"
done
built=1
"$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/probe-build.txt" 2>&1 || { tail -3 "$tmp/probe-build.txt"; fail "the probe listings do not build"; built=0; }

echo "== 4. naming.md rules 1 and 3 on the comment lines of every Lean golden, and on the probe's"
python3 "$here/tools/leancomments.py" "$root/tests/fixtures/expected" --plant "${pick[@]}" > "$tmp/comments.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/comments.txt"
if [ "$deep" = 0 ]; then   # the gate's rule picked its fixed count (every package when the listing holds no more)
  pl="$(sed -n "s/^packages listed \([0-9]*\), picked \([0-9]*\) by the gate's rule$/\1 \2/p" "$tmp/comments.txt")"
  [ -n "$pl" ] && [ "${pl#* }" = "$(( ${pl% *} < GATE_PACKAGES ? ${pl% *} : GATE_PACKAGES ))" ] \
    || fail "the gate's rule of check 4: wanted 'packages listed N, picked min(N, $GATE_PACKAGES)'; got '$(grep '^packages listed ' "$tmp/comments.txt")'"
fi
if [ "$rc" = 0 ] && grep -q '^ok   rules 1 and 3 on every comment line' "$tmp/comments.txt" && [ "$(grep -c '^ok   plant ' "$tmp/comments.txt")" = 8 ] \
   && [ "$(grep -c '^ok   control: ' "$tmp/comments.txt")" = 3 ] && grep -q '^ok   the spelling of 23 vectors' "$tmp/comments.txt"; then
  ok "$(grep '^ok   rules 1 and 3' "$tmp/comments.txt" | sed 's/^ok   //'), 8 plants reported, 3 controls not, 23 vectors"
else fail "rules 1 and 3 of 'Names' on the comment lines of the Lean goldens (exit $rc)"; fi
cm="$sr/out/assembler/java/spec/Comments"
if [ "$built" = 1 ]; then
  entries=()
  for m in "$(printf 'refusedMark\314\201()F')" 'refusedFoldſorry()F' 'refusedWordUnSafe·()F' 'callDigits()I' 'callOthers()I' 'aliasDot·([[I[I)V' 'ok(I)I'; do entries+=("--entry=spec.Comments#$m"); done
  if "$achates" extract --classpath "$cm" --compiler assembler --out "$sr/cdoc.json" "${entries[@]}" > "$tmp/cextract.txt" 2>&1 \
     && "$achates" check --out "$sr/cman.json" "$sr/cdoc.json" > "$tmp/ccheck.txt" 2>&1 \
     && "$achates" lean --manifest "$sr/cman.json" --out "$sr/cpkg" "$sr/cdoc.json" > "$tmp/clean.txt" 2>&1; then
    python3 "$here/tools/leancomments.py" --probe "$sr/cpkg" "$sr/cdoc.json" "$sr/cman.json" > "$tmp/cprobe.txt" 2>&1; rc=$?
    grep '^FAIL ' "$tmp/cprobe.txt" | cut -c1-300
    if [ "$rc" = 0 ] && grep -q '^ok   the probe package' "$tmp/cprobe.txt" && grep -qF -- '--   spec.Comments#callDigits()I: UNKNOWN_EXTERNAL:spec.Gone#m\u{b2}٣\u{2160}()I at 0;' "$sr/cpkg/Funs.lean" \
       && grep -qF -- '--   spec.Comments#aliasDot\u{b7}([[I[I)V: ALIAS_STORE;' "$sr/cpkg/Funs.lean"; then
      ok "the probe's comments: five refused methods spelled as rule 3 says (No and Nl escaped, Nd as it is), and the checker's list (G1's line)"
    else fail "the probe's comments against rules 1 and 3 (exit $rc; the checker's list is spelled as the lifter's since G1's phrase)"; fi
  else tail -3 "$tmp/cextract.txt" "$tmp/ccheck.txt" "$tmp/clean.txt"; fail "extract, check and lean on the comment probe"; fi
  "$achates" extract --classpath "$cm" --compiler assembler --out "$sr/cdoc2.json" '--entry=spec.Comments#acceptedDot·(I)I' > "$tmp/cextract2.txt" 2>&1
  "$achates" check --out "$sr/cman2.json" "$sr/cdoc2.json" > "$tmp/ccheck2.txt" 2>&1; rc=$?
  if [ "$rc" = 2 ] && grep -qF 'spec.Comments#acceptedDot·(I)I' "$tmp/ccheck2.txt"; then ok "rule 3 on a name: an accepted method whose name holds U+00B7 gives no manifest (exit 2, the id named)"
  else cat "$tmp/ccheck2.txt"; fail "rule 3 on a name: achates check on acceptedDot· exited $rc"; fi
fi

echo "== 5. L34 step 2 at the lifter: probes/SelectReads.asm"
ids=()
for m in declBadIface declOkIface declBadSuperIface declBadAbsSuper declBadMid inheritedDefaultBad abstractBadImpl inheritedFromBadBase; do ids+=("spec.SelectReads#$m(I)I"); done
ids+=("spec.SelectReads#taintedAbsSuper(Lspec/S9Sq;)I" "spec.SelectReads#dupFieldsAbsSuper(Lspec/S10Sq;)I" "spec.SelectReads#virtualBadIface(Lspec/S11Sq;)I")
entries=()
for i in "${ids[@]}"; do entries+=("--entry=$i"); done
probe="$sr/out/assembler/java/spec/SelectReads"
if [ "$built" = 0 ]; then :
elif ! "$achates" extract --classpath "$probe" --closure --compiler assembler --out "$sr/doc.json" "${entries[@]}" > "$tmp/probe-extract.txt" 2>&1; then
  tail -3 "$tmp/probe-extract.txt"; fail "achates extract on the probe"
else
  java "${jvm[@]}" -cp "$cp:$tmp/cls" Refusals5 --probe "$probe" assembler "$sr/doc.json" "${ids[@]}" > "$tmp/probe.txt" 2>&1
  same="$(grep -c '^same ' "$tmp/probe.txt")"
  if ! grep -q '^differ ' "$tmp/probe.txt" && [ "$same" = 21 ]; then ok "every record of the probe is the text's ($same the same): the lifter counts every supertype of a candidate"
  else grep '^differ ' "$tmp/probe.txt" | cut -c1-240; fail "the probe: the lifter against L34 step 2 ($same the same, wanted 21 and no difference)"; fi
  java "${jvm[@]}" -Dalt=selectReads -cp "$cp:$tmp/cls" Refusals5 --probe "$probe" assembler "$sr/doc.json" "${ids[@]}" > "$tmp/probe-old.txt" 2>&1
  differ="$(grep '^differ ' "$tmp/probe-old.txt" | sed 's/^differ \([^:]*\):.*/\1/' | LC_ALL=C sort | tr '\n' ' ')"
  pinned='spec.S10Sq#area()I spec.S11A#m()I spec.S1Sq#area()I spec.S3Sq#area()I spec.S4Sq#area()I spec.S5Sq#area()I spec.S9Sq#area()I spec.SelectReads#declBadAbsSuper(I)I spec.SelectReads#declBadIface(I)I spec.SelectReads#declBadMid(I)I spec.SelectReads#declBadSuperIface(I)I spec.SelectReads#dupFieldsAbsSuper(Lspec/S10Sq;)I spec.SelectReads#taintedAbsSuper(Lspec/S9Sq;)I spec.SelectReads#virtualBadIface(Lspec/S11Sq;)I '
  if [ "$differ" = "$pinned" ]; then ok "power: the clause before the decision (selectReads) differs on exactly the 14 pinned records"
  else fail "power: selectReads differs on '$differ' (wanted the 14 pinned)"; fi
fi

if [ "$deep" = 1 ]; then
  echo "== 6. (--deep) the goldens of the 26 builds regenerated with no cache"
  # 191 = the seven modules of each of the 26 packages (182: Types, Consts, Funs, Bridge, Main, and Ir.lean and Tv.lean since M12-T4, 1c894e1e0,
  # "activate seven-module packages"; the pin read 139 = 130 + 9 before, and the 52 more are those two files of each package, counted from
  # tests/fixtures/expected/lean at M12-S4) and the JdkExternal_Template.lean of nine of them since M5-T2c (8617a7ff), which
  # `fixtures golden` counts among the Lean files: CallNarrowExnCtorDrop (javac, ecj, kotlinc), ThrowNameGrammar (javac, ecj, kotlinc),
  # CallNarrowExnCtorRaw, NamesDetailControl and ThrowNameGrammarRaw (assembler). Counted by hand from the tree (M5-t0cost-f2: the pin read 130).
  ( cd "$root" && "$achates" fixtures golden --no-cache "${fixtures[@]}" ) > "$tmp/golden.txt" 2>&1; rc=$?
  tail -3 "$tmp/golden.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^golden IR: 26 document(s), 26 equal' "$tmp/golden.txt" && grep -q '^golden manifests: 26 manifest(s), 26 equal' "$tmp/golden.txt" \
     && grep -q '^golden Lean: 191 module(s) in 26 package(s), 191 equal' "$tmp/golden.txt"; then ok "26 IR documents, 26 manifests and 191 Lean files equal with no cache"
  else fail "fixtures golden --no-cache (exit $rc)"; fi
  echo "== 7. (--deep) achates evidence on the 20 files, an empty cache, the deep profile, seed 7"
  mkdir -p "$tmp/cache"
  ( cd "$root" && "$achates" evidence --cache "$tmp/cache" --profile deep --seed 7 "${fixtures[@]}" ) > "$tmp/evidence.txt" 2>&1; rc=$?
  tail -2 "$tmp/evidence.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 154 method(s) judged, 154 pass, 0 pending, 0 fail' "$tmp/evidence.txt" \
     && grep -q '^evidence results: 26 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/evidence.txt"; then ok "154 methods pass, 26 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
fi

if [ "$fails" = 0 ]; then echo "M5-F4 review fixtures: all ok"; exit 0; fi
echo "M5-F4 review fixtures: FAILED ($fails check(s))" >&2
exit 1
