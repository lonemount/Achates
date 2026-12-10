#!/usr/bin/env bash
# Reviewer set for M6-G3 (docs/reviews/M6-G3.md): the stop fixture (docs/fixture-format.md 7.1, 12, 12.1, 14; docs/notes/m6-g3.md
# SF0 to SF6, MD1, RW1 to RW4) and UD1, the reader's one trusted change (docs/ir-spec.md 2.6 CF1). Usage, from anywhere:
#   tests/fixtures/review/M6-G3/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property. (1) UD1: the reader stops with CF1 exactly when the entry's bytes are not the standard encoding of the string the
# pinned ASM decodes from them; an entry cut inside a character is such an entry and now names CF1; every other entry reads as before,
# byte for byte. (2) The stop fixture: a stop unit passes only when the extraction throws the lifter's decided stop on the header's
# class by the header's rule (SF3); a document, an entry failure, a stop on another class, rule or message is `stop-mismatch` (SF4 (3));
# an internal failure stays `internal-failure` and an Error still ends the command (SF4 (1), (2)); L12's decided failure over the JVM's
# LinkageError is the lifter's answer and nothing else of the machine-failure test moves (SF0); no golden, evidence result, memo,
# coverage part or evidence run exists for a stop unit, and a file at its golden or evidence path fails (SF5, SF6); the header's rules
# are lint errors (SF1); a unit holding a module-descriptor candidate is refused at the build (MD1).
#
#   1. tools/Ud1.java: a class written by hand around one CONSTANT_Utf8 entry E, for every E of length 0 to 2 (four tails), a sweep of
#      length 3 and random strings to length 9 (665,572 cases): the product's reader against the pinned ASM's own decoding re-encoded
#      (CF1 by its definition) and against tools/ClassFilesPre.java, main's reader before UD1: CF1 iff the re-encoding differs; cut
#      entries moved from the structure failure to CF1 and nothing else moved (expected/ud1.txt). Two planted readers (the bound off by
#      one, the break removed) fail it.
#   2. tools/Sf0.java: PipelineFailures.root on 19 synthetic chains written from SF0's sentence (pass or end the command).
#   3. A scratch root of nine stop fixtures and two controls of the tree (reads): build (every stop unit 0 judged methods), golden
#      --update writes the controls' 14 files and nothing for a stop (expected/goldens.txt), golden clean, evidence judges the nine stops
#      (its summary line), `list --json` carries stop and entry and no judged method, --mutation-rows gives nine `stop|` units.
#   4. Six planted readers (sed copies of ClassFiles.java, first on the class path of achates.cli.Main) judged on that root through
#      evidence: CF1 off (a document for an unused class; L12's ClassFormatError for the entry's and a called class, SF0), CF1 spelled
#      CF-1, CF1 thrown as a RuntimeException (internal-failure), CF1 thrown as an OutOfMemoryError (the command ends), CF2 spelled CF1,
#      the subject's name changed: every outcome equals expected/plants.txt.
#   5. Stale artifacts: the controls' goldens copied to a stop fixture's IR, manifest, Lean and evidence paths: golden, golden --update
#      and evidence each report every file as stale-stop-artifact, and --update leaves them.
#   6. SF0 in an ordinary unit (probes/Sf0FinalSuper.asm: the entry calls a class whose superclass is final): golden gives the unit
#      ir-extract-failed with L12's line, exit 1 and no trace; `achates extract` exits 2 with that line and writes no document.
#   7. Lint: probes/lint, 23 listings that sections 7.1 and 14 make errors, in a scratch root: the lines equal expected/lint.txt;
#      probes/lint/M01, M03 (a raw and an ordinary block named module-info) pass lint and the build refuses both (MD1).
#   --deep adds 8. the six plants through `fixtures golden` too (the one judgment in every reader, SF5), and 9. Ud1 over every
#      three-byte entry (16.7 million).
# About 30 CPU s alone (one javac of the tools, eight of a planted reader, two probe JVMs, fourteen CLI runs); --deep about 90 more.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
tmp="$(cd "$tmp" && pwd -P)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-G3 review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$achates" --version > /dev/null 2>&1 || { echo "M6-G3 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in cli lift fixture asm; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-G3 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
export JAVA_OPTS="${JAVA_OPTS:-${jvm[*]}}"
javacj=(-J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC)
reader="$root/frontend/lift/src/main/java/achates/lift/ClassFiles.java"
[ -f "$reader" ] || { echo "M6-G3 review: FAIL no $reader" >&2; exit 1; }
# The probes under probes/ carry no fixture marker (the gate's lint would read them as fixtures of the tree): mark <probe> <dir> copies
# one with the marker line first.
mark() { { printf '// achates-fixture\n'; cat "$1"; } > "$2/$(basename "$1")"; }
# Every message's JVM version and the scratch root's own path are not the set's to pin.
norm() { sed -e "s|$1/||g" -e 's/(21[^;]*; linked/(JVM; linked/g'; }
cli() { java "${jvm[@]}" -cp "$1:$lib/*" achates.cli.Main "${@:2}"; }

echo "== 0. the tools compile against the install's jars"
mkdir -p "$tmp/cls"
if javac "${javacj[@]}" -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1; then ok "tools/Ud1.java, tools/Sf0.java, tools/ClassFilesPre.java compile"
else sed 's/^/     /' "$tmp/javac.txt"; echo "M6-G3 review: FAIL the tools do not compile"; exit 1; fi

# plant <name> <sed expression>: a copy of the reader with one line changed, compiled to $tmp/plant/<name>.
plant() {
  local n="$1" d="$tmp/plant/$1"
  mkdir -p "$d/src/achates/lift" "$d/cls"
  sed -e "$2" "$reader" > "$d/src/achates/lift/ClassFiles.java"
  local changed; changed="$(diff "$reader" "$d/src/achates/lift/ClassFiles.java" | grep -c '^>')"
  [ "$changed" = 1 ] || { fail "plant $n changes $changed line(s) of ClassFiles.java, not one (its anchor moved)"; return 1; }
  javac "${javacj[@]}" -nowarn -proc:none -cp "$lib/*" -d "$d/cls" "$d/src/achates/lift/ClassFiles.java" > "$d/javac.txt" 2>&1 \
    || { sed 's/^/     /' "$d/javac.txt"; fail "plant $n does not compile"; return 1; }
}

echo "== 1. UD1 by construction (tools/Ud1.java): the product against ASM's decoding re-encoded and against the reader before UD1"
java "${jvm[@]}" -Xss16m -cp "$tmp/cls:$lib/*" achates.lift.Ud1 > "$tmp/ud1.txt" 2>&1
status=$?
grep -v '^sum ' "$tmp/ud1.txt" | head -5 | sed 's/^/     /'
if [ "$status" = 0 ] && grep -q '^ok   UD1' "$tmp/ud1.txt"; then
  if ! diff -u "$here/expected/ud1.txt" <(grep '^sum ' "$tmp/ud1.txt") > "$tmp/ud1.diff"; then sed 's/^/     /' "$tmp/ud1.diff"; fail "Ud1's counts are not expected/ud1.txt"
  else ok "Ud1: $(grep '^sum cases' "$tmp/ud1.txt")"; fi
else fail "Ud1 (exit $status): $(grep -c '^FAIL' "$tmp/ud1.txt") failing case(s), see above"; fi
for p in ud1-ge:'s/if (width > payload.limit - payload.at) {/if (width >= payload.limit - payload.at) {/' \
         ud1-off:'s/if (width > payload.limit - payload.at) {/if (false) {/'; do
  n="${p%%:*}"; e="${p#*:}"
  plant "$n" "$e" || continue
  if java "${jvm[@]}" -Xss16m -cp "$tmp/plant/$n/cls:$tmp/cls:$lib/*" achates.lift.Ud1 --first > "$tmp/$n.txt" 2>&1; then fail "the planted reader $n passes Ud1"
  else ok "plant $n caught: $(grep -m1 '^FAIL E=' "$tmp/$n.txt" | cut -c1-150)"; fi
done

echo "== 2. SF0 on synthetic chains (tools/Sf0.java)"
if java "${jvm[@]}" -cp "$tmp/cls:$lib/*" achates.cli.Sf0 > "$tmp/sf0.txt" 2>&1 && [ "$(grep -c '^ok ' "$tmp/sf0.txt")" = 20 ]; then ok "SF0: $(tail -1 "$tmp/sf0.txt")"
else sed 's/^/     /' "$tmp/sf0.txt"; fail "SF0's chains (see above)"; fi

echo "== 3. the stop fixtures and the controls in a scratch root"
stops=(StopCf1PlaceUnused StopCf1CalledClass StopCf1EntryClass StopCf1CutTwoByteLeadAlone StopCf2FieldTwice StopCf2FieldTwiceNewline StopCf2RawMethodTwice StopCf4StackMapTableCode49 StopCf4EntryClass)
controls=(ReaderCf1StandardEntries47 ReaderCf2SameNameDifferentDescriptor)
mkroot() { mkdir -p "$1/tests/fixtures/java/spec" "$1/lean"; cp "$root/versions.toml" "$1/"; cp "$root/lean/lean-toolchain" "$1/lean/"; printf '# STATUS\n\n**Milestone:** M6\n' > "$1/STATUS.md"; }
A="$tmp/a"; mkroot "$A"
for f in "${stops[@]}" "${controls[@]}"; do
  [ -f "$root/tests/fixtures/java/spec/$f.asm" ] || { echo "M6-G3 review: FAIL no tests/fixtures/java/spec/$f.asm" >&2; exit 1; }
  cp "$root/tests/fixtures/java/spec/$f.asm" "$A/tests/fixtures/java/spec/"
done
spec=("$A"/tests/fixtures/java/spec/Stop*.asm)
"$achates" fixtures build --root "$A" --out "$A/out" > "$tmp/build.txt" 2>&1
if grep -q '^11 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M6$' "$tmp/build.txt" \
   && [ "$(grep -c ': [0-9]* class file(s), 0 judged method(s)$' "$tmp/build.txt")" = 9 ]; then ok "build: 11 built, the nine stop units with 0 judged method(s)"
else sed 's/^/     /' "$tmp/build.txt"; fail "fixtures build of the scratch root"; fi
"$achates" fixtures golden --root "$A" --built "$A/out" --no-cache --update > "$tmp/update.txt" 2>&1
(cd "$A" && find tests/fixtures/expected -type f | sort) > "$tmp/goldens.txt"
if diff -u "$here/expected/goldens.txt" "$tmp/goldens.txt" > "$tmp/goldens.diff" && grep -q '18 changed, milestone M6$' "$tmp/update.txt"; then ok "golden --update: the controls' 18 files (seven modules a package since M12-T4), none for a stop fixture (expected/goldens.txt)"
else sed 's/^/     /' "$tmp/goldens.diff"; tail -2 "$tmp/update.txt" | sed 's/^/     /'; fail "golden --update wrote something else"; fi
"$achates" fixtures golden --root "$A" --built "$A/out" --no-cache > "$tmp/golden.txt" 2>&1
if [ $? = 0 ] && grep -q '^golden IR: 2 document(s), 2 equal, 0 missing (listed), 0 failure(s)' "$tmp/golden.txt"; then ok "golden: 2 documents equal, the nine stop units pass (no line)"
else sed 's/^/     /' "$tmp/golden.txt"; fail "golden on the scratch root"; fi
"$achates" evidence --root "$A" --built "$A/out" --cache "$A/cache" "${spec[@]}" > "$tmp/ev.txt" 2>&1
want='evidence: 0 method(s) judged, 0 pass, 0 pending, 0 fail, 9 stop(s), milestone M6, 0 differential result(s) read'
if [ $? = 0 ] && grep -qxF "$want" "$tmp/ev.txt" && [ ! -e "$A/tests/fixtures/expected/evidence" ]; then ok "evidence: $want"
else sed 's/^/     /' "$tmp/ev.txt"; fail "evidence on the nine stop fixtures"; fi
"$achates" evidence --root "$A" --built "$A/out" --cache "$A/cache" --update "${spec[@]}" > "$tmp/evu.txt" 2>&1
if [ $? = 0 ] && [ ! -e "$A/tests/fixtures/expected/evidence" ]; then ok "evidence --update writes no result for a stop fixture"
else sed 's/^/     /' "$tmp/evu.txt"; fail "evidence --update on the stop fixtures"; fi
"$achates" fixtures list --root "$A" --built "$A/out" --json > "$tmp/list.json" 2> /dev/null
python3 - "$tmp/list.json" > "$tmp/list.txt" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
for f in (d["fixtures"] if isinstance(d, dict) else d):
    for p in f["parts"]:
        print(f["key"], "stop=" + str(p.get("stop")), "entry=" + ",".join(p.get("entry", [])), "verdict=" + str(p.get("verdict")),
              "judged=" + str(sum(len(v) for v in p.get("entries", {}).values())))
PY
if diff -u "$here/expected/list.txt" "$tmp/list.txt" > "$tmp/list.diff"; then ok "list --json: stop and entry on each stop part, no judged method (expected/list.txt)"
else sed 's/^/     /' "$tmp/list.diff"; fail "list --json of the scratch root"; fi
cli "$tmp/cls" evidence --mutation-rows --root "$A" --built "$A/out" --cache "$A/cache" "${spec[@]}" > "$tmp/rows.out" 2> "$tmp/rows.err"
if grep -a '^mutation-' "$tmp/rows.err" "$tmp/rows.out" | sed 's/^[^:]*://' | diff -u "$here/expected/rows.txt" - > "$tmp/rows.diff"; then ok "--mutation-rows: nine stop| units pass and the close record (expected/rows.txt)"
else sed 's/^/     /' "$tmp/rows.diff"; fail "the mutation rows of the stop units"; fi

echo "== 4. six planted readers judged on the scratch root"
plants=(cf1-off:'s/throw malformed("CF1: CONSTANT_Utf8 #" + index + " is not standard modified UTF-8");/{ }/'
        cf1-rule:'s/"CF1: CONSTANT_Utf8 #"/"CF-1: CONSTANT_Utf8 #"/'
        cf1-internal:'s/throw malformed("CF1: CONSTANT_Utf8 #" + index + " is not standard modified UTF-8");/throw new IllegalStateException("CF1 planted: #" + index);/'
        cf1-oom:'s/throw malformed("CF1: CONSTANT_Utf8 #" + index + " is not standard modified UTF-8");/throw new OutOfMemoryError("CF1 planted");/'
        cf2-as-cf1:'s/throw malformed("CF2: duplicate "/throw malformed("CF1: duplicate "/'
        wrong-class:'s/throw new LiftFailure(what, "the class file cannot be read: " + e.getMessage(), e);/throw new LiftFailure(what + "X", "the class file cannot be read: " + e.getMessage(), e);/')
: > "$tmp/plants.txt"
for p in "${plants[@]}"; do
  n="${p%%:*}"; e="${p#*:}"
  plant "$n" "$e" || continue
  cli "$tmp/plant/$n/cls" evidence --mutation-rows --root "$A" --built "$A/out" --cache "$A/cache" "${spec[@]}" > "$tmp/$n.out" 2> "$tmp/$n.err"
  x=$?
  { echo "== plant $n: evidence exit $x"; grep -a -v '^mutation-' "$tmp/$n.err" | grep -a -v '^	at \|^Caused by\|^	\.\.\. ' | norm "$A" | cut -c1-220
    grep -a '^mutation-close' "$tmp/$n.err" "$tmp/$n.out" | sed 's/^[^:]*://'; } >> "$tmp/plants.txt"
done
if diff -u "$here/expected/plants.txt" "$tmp/plants.txt" > "$tmp/plants.diff"; then ok "the six plants: every outcome is expected/plants.txt"
else sed 's/^/     /' "$tmp/plants.diff"; fail "the plants' outcomes (above)"; fi

echo "== 5. a file at a stop fixture's golden or evidence path is stale"
S="$tmp/s"; mkdir -p "$S"; cp -r "$A/tests" "$A/lean" "$A/versions.toml" "$A/STATUS.md" "$A/out" "$S/"
e="$S/tests/fixtures/expected"; mkdir -p "$e/lean/assembler/java/spec/StopCf1PlaceUnused" "$e/evidence/assembler/java/spec"
cp "$e/ir/assembler/java/spec/ReaderCf1StandardEntries47.ir.json" "$e/ir/assembler/java/spec/StopCf1PlaceUnused.ir.json"
cp "$e/manifest/assembler/java/spec/ReaderCf1StandardEntries47.manifest.json" "$e/manifest/assembler/java/spec/StopCf1PlaceUnused.manifest.json"
cp "$e/lean/assembler/java/spec/ReaderCf1StandardEntries47/Main.lean" "$e/lean/assembler/java/spec/StopCf1PlaceUnused/Main.lean"
printf '{}\n' > "$e/evidence/assembler/java/spec/StopCf1PlaceUnused.evidence.json"
printf '{}\n' > "$e/evidence/assembler/java/spec/StopCf2FieldTwice.evidence.json"
(cd "$S" && find tests/fixtures/expected -path '*Stop*' -type f | sort) > "$tmp/stale-before.txt"
for c in "golden --no-cache" "golden --no-cache --update"; do
  # shellcheck disable=SC2086
  "$achates" fixtures $c --root "$S" --built "$S/out" > "$tmp/stale.txt" 2>&1
  x=$?
  if [ "$x" != 0 ] && [ "$(grep -c ': stale-stop-artifact: a stop fixture has no golden or evidence result: ' "$tmp/stale.txt")" = 5 ] \
     && grep -q 'StopCf1PlaceUnused.ir.json$' "$tmp/stale.txt" && grep -q 'StopCf1PlaceUnused.manifest.json$' "$tmp/stale.txt" \
     && grep -q 'lean/assembler/java/spec/StopCf1PlaceUnused$' "$tmp/stale.txt" && grep -q 'StopCf2FieldTwice.evidence.json$' "$tmp/stale.txt"; then ok "fixtures $c: the five stale files reported, exit $x"
  else sed 's/^/     /' "$tmp/stale.txt"; fail "fixtures $c on the stale root (exit $x)"; fi
done
(cd "$S" && find tests/fixtures/expected -path '*Stop*' -type f | sort) > "$tmp/stale-after.txt"
if cmp -s "$tmp/stale-before.txt" "$tmp/stale-after.txt"; then ok "golden --update left the five stale files"; else fail "golden --update moved a stale file"; fi
"$achates" evidence --root "$S" --built "$S/out" --cache "$S/cache" "$S"/tests/fixtures/java/spec/Stop*.asm > "$tmp/stale-ev.txt" 2>&1
if [ $? != 0 ] && [ "$(grep -c ': stale-stop-artifact: ' "$tmp/stale-ev.txt")" = 5 ] && grep -q '^achates evidence: 5 error(s) before any run' "$tmp/stale-ev.txt"; then ok "evidence: the five stale files, 5 error(s) before any run"
else sed 's/^/     /' "$tmp/stale-ev.txt"; fail "evidence on the stale root"; fi

echo "== 6. SF0 in an ordinary unit (probes/Sf0FinalSuper.asm)"
B="$tmp/b"; mkroot "$B"; mark "$here/probes/Sf0FinalSuper.asm" "$B/tests/fixtures/java/spec"
"$achates" fixtures build --root "$B" --out "$B/out" > "$tmp/b-build.txt" 2>&1 || { sed 's/^/     /' "$tmp/b-build.txt"; fail "build of Sf0FinalSuper"; }
"$achates" fixtures golden --root "$B" --built "$B/out" --no-cache > "$tmp/b-golden.txt" 2>&1
x=$?
line="$(norm "$B" < "$tmp/b-golden.txt" | grep '^tests/fixtures/java/spec/Sf0FinalSuper.asm:1: ir-extract-failed: assembler: spec.Sf0Bad#f()I: the class spec.Sf0Bad cannot be linked on this JVM (JVM; linked in a scratch class loader, not initialized): java.lang.IncompatibleClassChangeError: class spec.Sf0Bad cannot inherit from final class java.lang.String$')"
if [ "$x" = 1 ] && [ -n "$line" ] && ! grep -q 'pipeline aborted\|^	at ' "$tmp/b-golden.txt"; then ok "golden: the unit is ir-extract-failed with L12's line, exit 1, no trace"
else sed 's/^/     /' "$tmp/b-golden.txt" | head -8; fail "golden on Sf0FinalSuper (exit $x)"; fi
"$achates" extract --classpath "$B/out/assembler/java/spec/Sf0FinalSuper" --compiler assembler --closure --entry 'spec.Sf0FinalSuper#f()I' --out "$tmp/sf0.json" > "$tmp/x.out" 2> "$tmp/x.err"
x=$?
if [ "$x" = 2 ] && [ ! -e "$tmp/sf0.json" ] && grep -q '^achates extract: spec.Sf0Bad#f()I: the class spec.Sf0Bad cannot be linked on this JVM' "$tmp/x.err" && ! grep -q '^	at ' "$tmp/x.err"; then ok "extract: exit 2, L12's line, no document"
else head -3 "$tmp/x.err" | sed 's/^/     /'; fail "extract on Sf0FinalSuper (exit $x, document $([ -e "$tmp/sf0.json" ] && echo written || echo none))"; fi

echo "== 7. the header's rules are lint errors; a module-descriptor name is refused at the build (MD1)"
L="$tmp/l"; mkroot "$L"; for f in "$here"/probes/lint/L*.asm "$here"/probes/lint/L*.java "$here"/probes/lint/M02*.asm; do mark "$f" "$L/tests/fixtures/java/spec"; done
"$achates" fixtures lint --root "$L" > "$tmp/lint.txt" 2>&1
if norm "$L" < "$tmp/lint.txt" | diff -u "$here/expected/lint.txt" - > "$tmp/lint.diff"; then ok "lint: the 23 listings give expected/lint.txt"
else sed 's/^/     /' "$tmp/lint.diff"; fail "lint of probes/lint"; fi
M="$tmp/m"; mkroot "$M"; for f in "$here"/probes/lint/M01*.asm "$here"/probes/lint/M03*.asm; do mark "$f" "$M/tests/fixtures/java/spec"; done
"$achates" fixtures lint --root "$M" > "$tmp/mlint.txt" 2>&1
"$achates" fixtures build --root "$M" --out "$M/out" > "$tmp/mbuild.txt" 2>&1
x=$?
if grep -q '^2 fixture file(s), 2 valid, 0 error(s)' "$tmp/mlint.txt" && [ "$x" != 0 ] \
   && grep -q '^tests/fixtures/java/spec/M01RawModuleInfo.asm:0: module-descriptor: unit contains a module-descriptor candidate: spec/module-info.class$' "$tmp/mbuild.txt" \
   && grep -q '^tests/fixtures/java/spec/M03ClassModuleInfo.asm:0: module-descriptor: unit contains a module-descriptor candidate: spec/module-info.class$' "$tmp/mbuild.txt" \
   && grep -q '^0 built, .* 2 error(s), milestone M6$' "$tmp/mbuild.txt"; then ok "MD1: both listings pass lint, the build refuses both units (module-descriptor), 0 built"
else sed 's/^/     /' "$tmp/mlint.txt" "$tmp/mbuild.txt"; fail "MD1 on probes/lint/M01, M03 (build exit $x)"; fi

if [ "$deep" = 1 ]; then
  echo "== 8. the six plants through fixtures golden (SF5: one judgment in every reader)"
  : > "$tmp/plants-golden.txt"
  for p in "${plants[@]}"; do
    n="${p%%:*}"
    [ -d "$tmp/plant/$n/cls" ] || continue
    cli "$tmp/plant/$n/cls" fixtures golden --root "$A" --built "$A/out" --no-cache > "$tmp/$n.g.out" 2> "$tmp/$n.g.err"
    x=$?
    { echo "== plant $n: golden exit $x"; grep -a -v '^	at \|^Caused by\|^	\.\.\. ' "$tmp/$n.g.err" | norm "$A" | cut -c1-220; } >> "$tmp/plants-golden.txt"
  done
  if diff -u "$here/expected/plants-golden.txt" "$tmp/plants-golden.txt" > "$tmp/pg.diff"; then ok "golden under the six plants: expected/plants-golden.txt"
  else sed 's/^/     /' "$tmp/pg.diff"; fail "golden under the plants (above)"; fi
  echo "== 9. Ud1 over every three-byte entry"
  if java "${jvm[@]}" -Xss16m -cp "$tmp/cls:$lib/*" achates.lift.Ud1 --full3 > "$tmp/ud1-full.txt" 2>&1; then ok "Ud1 --full3: $(grep '^sum cases' "$tmp/ud1-full.txt")"
  else grep '^FAIL' "$tmp/ud1-full.txt" | head -5 | sed 's/^/     /'; fail "Ud1 --full3"; fi
fi

echo "M6-G3 review: $fails failure(s)"
[ "$fails" = 0 ]
