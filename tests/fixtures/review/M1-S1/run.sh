#!/usr/bin/env bash
# Reviewer fixtures for M1-S1 (the first goldens: tests/fixtures/expected/{ir,lean}/javac/**). Usage, from anywhere:
#   tests/fixtures/review/M1-S1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script (scripts/gate.sh,
# review_fixtures). Needs java and javac (the pinned JDK 21) and the pinned ASM jars (gradle/libs.versions.toml) in a Gradle
# dependency cache or in the CLI's install (frontend/cli/build/install/achates/lib). About 20 CPU s in the gate.
#
# The gate part and --deep (M4-T2a finding A16: the set read 62.5 CPU s in the gate of the activation, over the cap of 60, and its
# cost grows with the active fixtures). The checks are the same in both. In the gate the JVMs run on the gate's short flags (one
# processor, C1, the serial collector: the judge read 36 CPU s on the default JVM's threads, 27 on these) and the JVM run
# of check 2 samples at most 4,096 tuples of a method's edge product (`-Dcanon.cap=4096`, ../M1-T1a/tools/Canon.java), with the least
# step whose tuples still give each parameter all its edge values; with --deep (`make deep`) the JVMs keep their
# defaults and check 2 runs Canon's 120,000. Check 2 runs the class files the judge's Relift compiled (in both: the same source,
# compiled a second time by Canon before). The plant after the judge keeps the gate's sample honest: a fault the JVM shows at one
# edge value of the last parameter alone must be caught.
#
# The gate's rule (M5-t0cost-f2): the judge's list grows with every fixture (about 600 javac fixtures at M5's end). In the gate it judges
# a list whose size does not grow with the corpus: of the active javac fixtures the walk lists (headers only), the GATE_FIXTURES that
# Goldens.pick chooses (-Dpick: the smallest SHA-256 of "M1-S1:javac:" and the path under tests/fixtures). --deep judges every one.
#
# tools/Goldens.java judges every active fixture under tests/fixtures/{java,review} that has a golden (in the gate, the picked ones), in one JVM:
#   1. tools/Relift.java, the reviewer's lifter written from docs/ir-spec.md sections 2, 6 and 7 alone, must give the golden
#      IR byte for byte (through the M1-T1a reviewer's canonical writer, section 9) on the fixture compiled alone with javac -g;
#   2. the M1-T1a reviewer's Canon: the golden is canonical (section 9), valid (section 10), and its interpreter (section 4)
#      agrees with the JVM on the edge values of every parameter type, method by method;
#   3. tools/Reemit.java, the reviewer's emitter written from docs/naming.md ("Generated code") alone, must give the five
#      golden Lean modules byte for byte from the golden IR.
# M6-T4e's reviewer step after the triage dry run: an instanceof is read by docs/ir-spec.md 3.2.4 and 7.3 (Goldens.closedTreeTest): of an
# accessible class of a closed tree of 2.6.1 (read on the fixture's class files) it is M6's test, its method a later lifter's; any other stays
# step 1's UNSUPPORTED_INSN:instanceof, an M1 reason. A plant (SlotJoin with its node not sealed) is caught by it.
# M4-T4b reviewer step: Reemit writes the object forms a reader of M1 records meets (Types, the formats of Bridge, the names of M4; a
# record of M4 outside it), and tools/m4/ObjectsBlocks.java runs it against the product on documents of M4 before the goldens hold any.
# A fixture of the current milestone without a golden is listed and not judged: its golden is triage's (PLAN §11.6), and the
# gate's own golden step fails on it from the next milestone on. Since M2-T2c the judge reads each record of a golden by what
# the M1 subset can say about it (Goldens.java, "Scope"); a method of the M2 lifter is a `skip`, and a golden with no record
# of the M1 kind (most M2 fixtures, since M2-T6a wrote their goldens) is skipped and counted, with only the heads of its Lean
# modules judged (M2-R2). This script prints the failures and the summary; the `skip` lines (one a method or fixture) are
# counted here and listed by `java ... Goldens` itself.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M1-S1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
canon="$here/../M1-T1a/tools/Canon.java"
[ -f "$canon" ] || { echo "M1-S1 review: FAIL the M1-T1a reviewer's Canon.java is missing ($canon)" >&2; exit 1; }
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M1-S1 review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }

# The pinned ASM jars: a Gradle dependency cache (modules-2/files-2.1; the gate's private home reads GRADLE_RO_DEP_CACHE,
# scripts/gradle-env.sh), else the CLI's install.
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M1-S1 review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$root/frontend/cli/build/install/achates/lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp=""
for m in asm asm-tree asm-util; do
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M1-S1 review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done

# The JVM flags of the gate part (with --deep only the stack: javac's own recursion over review/M1-T2/Deep.java needs more than
# the default under C1): for java and for javac (-J).
GATE_FIXTURES=200   # the fixtures the gate's judge reads (the header, "The gate's rule"); the plants name theirs, so the rule does not touch them
jvm=(-Xss64m); jc=()
if [ "$deep" = 0 ]; then
  short=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  jvm+=("${short[@]}" -Dcanon.cap=4096 "-Dpick=$GATE_FIXTURES")
  for o in "${short[@]}"; do jc+=("-J$o"); done
fi

javac "${jc[@]}" -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java "$canon" > "$tmp/javac.txt" 2>&1 \
  || { echo "M1-S1 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$root" "$tmp/work" "$reserved" > "$tmp/out.txt" 2>&1
rc=$?
grep -v '^ok   \|^skip ' "$tmp/out.txt"
echo "M1-S1 review: $(grep -c '^ok   ' "$tmp/out.txt") checks ok, $(grep -c '^skip ' "$tmp/out.txt") skips (methods and fixtures of the M2 lifter), $(grep -c '^FAIL ' "$tmp/out.txt") failed"
if [ "$deep" = 0 ]; then   # the gate's rule picked its fixed count (every fixture when the walk lists no more)
  listed="$(sed -n 's/^fixtures listed \([0-9]*\), picked \([0-9]*\) by the gate.s rule$/\1 \2/p' "$tmp/out.txt")"
  if [ -n "$listed" ] && [ "${listed#* }" = "$(( ${listed% *} < GATE_FIXTURES ? ${listed% *} : GATE_FIXTURES ))" ]; then :
  else echo "M1-S1 review: FAIL the gate's rule: wanted 'fixtures listed N, picked min(N, $GATE_FIXTURES)'; got '$(grep '^fixtures listed ' "$tmp/out.txt")'"; rc=1; fi
fi

# The power of check 2's sample (M4-T2a A16): in a copy, DivKept#twoDead(III)I returns a + 1 where c = 7 and a elsewhere (a straight-line
# term: (c ^ 7) | -(c ^ 7) has its sign bit clear at c = 7 alone), beside its committed golden. The JVM differs from the golden's record
# at the runs with c = 7 alone, index 7 of the 28 edge values of the last parameter: a stride of 4,096 runs over the 21,952 (step 6) tries
# the even indices only, the gate's step (9) and --deep's (1) try it. Check 1 fails too (Relift reads the copy); check 2's line is the one.
pl="$tmp/plant"; f=tests/fixtures/review/M1-S1/DivKept.java; g=review/M1-S1/DivKept
mkdir -p "$pl/tests/fixtures/review/M1-S1" "$pl/tests/fixtures/expected/ir/javac/review/M1-S1" "$pl/tests/fixtures/expected/lean/javac/review/M1-S1" "$pl/tests/fixtures/expected/manifest/javac/review/M1-S1"
cp "$root/tests/fixtures/expected/ir/javac/$g.ir.json" "$pl/tests/fixtures/expected/ir/javac/$g.ir.json"
cp -r "$root/tests/fixtures/expected/lean/javac/$g" "$pl/tests/fixtures/expected/lean/javac/review/M1-S1/"
[ -f "$root/tests/fixtures/expected/manifest/javac/$g.manifest.json" ] && cp "$root/tests/fixtures/expected/manifest/javac/$g.manifest.json" "$pl/tests/fixtures/expected/manifest/javac/$g.manifest.json"
sed 's/int u = a % c; return a; }/int u = a % c; return a + ((((c ^ 7) | -(c ^ 7)) >>> 31) ^ 1); }/' "$root/$f" > "$pl/$f"
if cmp -s "$root/$f" "$pl/$f"; then echo "M1-S1 review: FAIL the plant in DivKept#twoDead did not apply"; rc=1
else
  java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$pl" "$tmp/plantwork" "$reserved" "$pl/$f" > "$tmp/plant.txt" 2>&1
  caught="$(grep -E '^FAIL review/M1-S1/DivKept\.java: review\.DivKept#twoDead\(III\)I: [0-9]+ of [0-9]+ runs disagree$' "$tmp/plant.txt")"
  if [ -n "$caught" ] && grep -q '^FAIL review/M1-S1/DivKept\.java: review\.DivKept#twoDead(III)I\[-*[0-9]*, -*[0-9]*, 7\]: JVM ok ' "$tmp/plant.txt"; then
    echo "M1-S1 review: the planted fault at c = 7 is caught by check 2 (${caught#FAIL review/M1-S1/DivKept.java: })"
  else grep '^FAIL' "$tmp/plant.txt" | head -5; echo "M1-S1 review: FAIL check 2 does not catch the planted fault at c = 7 in DivKept#twoDead"; rc=1; fi
fi

# M5-T1d reviewer step: the power of the reading of L38 (tools/Statics5.java, Goldens.staticRows). In a copy beside their committed goldens:
# review/M4-T1c/FieldRules#viaStatic reads a non-final static, MUTABLE_STATIC by L38.2, and the copy's golden says CLINIT_SIDE_EFFECT at the
# read; java/spec/UnsupAssert#check reads $assertionsDisabled, whose initializer calls Class.desiredAssertionStatus (outside L38.3's list:
# CLINIT_SIDE_EFFECT), and the copy's golden has no row at the read. Each must be a FAIL of staticRows (the record, M1-reason and Funs-head checks fail beside).
pl2="$tmp/plant5"
for g in review/M4-T1c/FieldRules java/spec/UnsupAssert; do
  d="$(dirname "$g")"
  mkdir -p "$pl2/tests/fixtures/$d" "$pl2/tests/fixtures/expected/ir/javac/$d" "$pl2/tests/fixtures/expected/lean/javac/$d" "$pl2/tests/fixtures/expected/manifest/javac/$d"
  cp "$root/tests/fixtures/$g.java" "$pl2/tests/fixtures/$g.java"
  cp -r "$root/tests/fixtures/expected/lean/javac/$g" "$pl2/tests/fixtures/expected/lean/javac/$d/"
  cp "$root/tests/fixtures/expected/manifest/javac/$g.manifest.json" "$pl2/tests/fixtures/expected/manifest/javac/$g.manifest.json"
done
sed 's/{"code":"MUTABLE_STATIC","at":0,"line":57}/{"code":"CLINIT_SIDE_EFFECT","at":0,"line":57}/' "$root/tests/fixtures/expected/ir/javac/review/M4-T1c/FieldRules.ir.json" > "$pl2/tests/fixtures/expected/ir/javac/review/M4-T1c/FieldRules.ir.json"
grep -v '{"code":"CLINIT_SIDE_EFFECT","at":0,"line":19},' "$root/tests/fixtures/expected/ir/javac/java/spec/UnsupAssert.ir.json" > "$pl2/tests/fixtures/expected/ir/javac/java/spec/UnsupAssert.ir.json"
if cmp -s "$root/tests/fixtures/expected/ir/javac/review/M4-T1c/FieldRules.ir.json" "$pl2/tests/fixtures/expected/ir/javac/review/M4-T1c/FieldRules.ir.json" \
   || cmp -s "$root/tests/fixtures/expected/ir/javac/java/spec/UnsupAssert.ir.json" "$pl2/tests/fixtures/expected/ir/javac/java/spec/UnsupAssert.ir.json"; then
  echo "M1-S1 review: FAIL a plant of the L38 reading did not apply"; rc=1
else
  java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$pl2" "$tmp/plant5work" "$reserved" "$pl2/tests/fixtures/review/M4-T1c/FieldRules.java" "$pl2/tests/fixtures/java/spec/UnsupAssert.java" > "$tmp/plant5.txt" 2>&1
  f1="$(grep -c '^FAIL review/M4-T1c/FieldRules\.java: review\.FieldRules#viaStatic()I: static read(s) not what L38 gives: at 0 L38 gives MUTABLE_STATIC, the golden has CLINIT_SIDE_EFFECT$' "$tmp/plant5.txt")"
  f2="$(grep -c '^FAIL java/spec/UnsupAssert\.java: spec\.UnsupAssert#check(I)I: static read(s) not what L38 gives: at 0 L38 gives CLINIT_SIDE_EFFECT, the golden has no row$' "$tmp/plant5.txt")"
  # beside them the record check (FieldRules's record is not Relift's), the M1 reasons (UnsupAssert's) and the Funs head (its comment lists the rows) fail too
  if [ "$f1" = 1 ] && [ "$f2" = 1 ] && grep -q '^2 fixtures judged, .*, 0 without goldens, .*, [0-9]* failures$' "$tmp/plant5.txt" \
     && grep -q '^FAIL review/M4-T1c/FieldRules\.java: review\.FieldRules#viaStatic()I: the golden.s record differs' "$tmp/plant5.txt"; then
    echo "M1-S1 review: the two planted rows at static reads are caught by the reading of L38 ($(grep -c '^FAIL' "$tmp/plant5.txt") FAIL lines; FieldRules's record differs from Relift's too)"
  else grep '^FAIL' "$tmp/plant5.txt" | head -5; echo "M1-S1 review: FAIL the reading of L38 does not catch the planted rows at static reads"; rc=1; fi
fi

# M5-T1d dry run: java/spec/UnsupEnum#first reads an enum constant (L38.2's descriptor clause: UNSUPPORTED_TYPE:Lspec/Dir; at the read; Dir is an
# object class, so the result type has no row), and a copy's golden says MUTABLE_STATIC there: staticRows and the M1 reasons must both fail it
# (the stage's row is an M1 reason, Goldens.laterReason). UnsupEnum's golden is written by M5-T1d's activation; before it the plant waits.
ue=java/spec/UnsupEnum
if [ -f "$root/tests/fixtures/expected/ir/javac/$ue.ir.json" ]; then
  pl3="$tmp/plant5e"
  mkdir -p "$pl3/tests/fixtures/java/spec" "$pl3/tests/fixtures/expected/ir/javac/java/spec" "$pl3/tests/fixtures/expected/lean/javac/java/spec" "$pl3/tests/fixtures/expected/manifest/javac/java/spec"
  cp "$root/tests/fixtures/$ue.java" "$pl3/tests/fixtures/$ue.java"
  cp -r "$root/tests/fixtures/expected/lean/javac/$ue" "$pl3/tests/fixtures/expected/lean/javac/java/spec/"
  cp "$root/tests/fixtures/expected/manifest/javac/$ue.manifest.json" "$pl3/tests/fixtures/expected/manifest/javac/$ue.manifest.json"
  sed 's/{"code":"UNSUPPORTED_TYPE","detail":"Lspec\/Dir;","at":0,"line":18}/{"code":"MUTABLE_STATIC","at":0,"line":18}/' "$root/tests/fixtures/expected/ir/javac/$ue.ir.json" > "$pl3/tests/fixtures/expected/ir/javac/$ue.ir.json"
  if cmp -s "$root/tests/fixtures/expected/ir/javac/$ue.ir.json" "$pl3/tests/fixtures/expected/ir/javac/$ue.ir.json"; then
    echo "M1-S1 review: FAIL the plant in UnsupEnum#first did not apply"; rc=1
  else
    java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$pl3" "$tmp/plant5ework" "$reserved" "$pl3/tests/fixtures/$ue.java" > "$tmp/plant5e.txt" 2>&1
    f3="$(grep -c '^FAIL java/spec/UnsupEnum\.java: spec\.UnsupEnum#first()Lspec/Dir;: static read(s) not what L38 gives: at 0 L38 gives UNSUPPORTED_TYPE:Lspec/Dir;, the golden has MUTABLE_STATIC$' "$tmp/plant5e.txt")"
    f4="$(grep -c '^FAIL java/spec/UnsupEnum\.java: spec\.UnsupEnum#first()Lspec/Dir;: refused, but the golden.s M1 reasons \[{"code":"MUTABLE_STATIC","at":0,"line":18}\] are not the spec.s \[{"code":"UNSUPPORTED_TYPE","detail":"Lspec/Dir;","at":0,"line":18}\]$' "$tmp/plant5e.txt")"
    if [ "$f3" = 1 ] && [ "$f4" = 1 ] && grep -q '^1 fixtures judged, .*, 0 without goldens, .*, [0-9]* failures$' "$tmp/plant5e.txt" \
       && ! grep -q '^FAIL java/spec/UnsupEnum\.java: spec\.UnsupEnum#second' "$tmp/plant5e.txt"; then
      echo "M1-S1 review: the planted row at UnsupEnum#first's enum read is caught by the reading of L38 and by its M1 reasons; second() beside it passes"
    else grep '^FAIL' "$tmp/plant5e.txt" | head -5; echo "M1-S1 review: FAIL the reading of L38 does not catch the planted row at UnsupEnum#first"; rc=1; fi
  fi
else echo "M1-S1 review: (the UnsupEnum plant waits for its golden: M5-T1d's activation)"; fi

# M6-T4e's reviewer step after the triage dry run: a closed-tree test (Goldens.closedTreeTest: docs/ir-spec.md 3.2.4 and 7.3, an instanceof of an
# accessible class of a closed tree of 2.6.1 is M6's test, any other stays step 1's UNSUPPORTED_INSN:instanceof, an M1 reason). A copy of
# review/M6-T4c/SlotJoin.java whose node N is no longer sealed (no PermittedSubclasses: no candidate, no tree), beside its committed golden, which
# reads `x instanceof V1` as a test: each of the four methods with a body is a FAIL ("the golden has a body, the spec refuses it for" the
# instanceof). The reading that takes every instanceof as M6's (-Dgoldens.alt=anyInstanceof, ruled out by the text) does not see it.
sj=review/M6-T4c/SlotJoin; pl4="$tmp/plant6"
mkdir -p "$pl4/tests/fixtures/review/M6-T4c" "$pl4/tests/fixtures/expected/ir/javac/review/M6-T4c" "$pl4/tests/fixtures/expected/lean/javac/review/M6-T4c"
cp "$root/tests/fixtures/expected/ir/javac/$sj.ir.json" "$pl4/tests/fixtures/expected/ir/javac/$sj.ir.json"
cp -r "$root/tests/fixtures/expected/lean/javac/$sj" "$pl4/tests/fixtures/expected/lean/javac/review/M6-T4c/"
sed 's/public abstract static sealed class N permits V1, V2 {}/public abstract static class N {}/' "$root/tests/fixtures/$sj.java" > "$pl4/tests/fixtures/$sj.java"
if cmp -s "$root/tests/fixtures/$sj.java" "$pl4/tests/fixtures/$sj.java"; then echo "M1-S1 review: FAIL the plant in SlotJoin (N not sealed) did not apply"; rc=1
else
  java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$pl4" "$tmp/plant6work" "$reserved" "$pl4/tests/fixtures/$sj.java" > "$tmp/plant6.txt" 2>&1
  java "${jvm[@]}" -Dgoldens.alt=anyInstanceof -cp "$cp:$tmp/tools" Goldens "$pl4" "$tmp/plant6alt" "$reserved" "$pl4/tests/fixtures/$sj.java" > "$tmp/plant6alt.txt" 2>&1; arc=$?
  n6=0
  for mm in 'ifElse(I)I' 'varThenIf(I)I' 'loopBack(I)I' 'loopFirst(I)I'; do
    grep -qF "FAIL $sj.java: review.SlotJoin#$mm: the golden has a body, the spec refuses it for [{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"instanceof\"," "$tmp/plant6.txt" && n6=$((n6 + 1))
  done
  if [ "$n6" = 4 ] && [ "$(grep -c '^FAIL' "$tmp/plant6.txt")" = 4 ] && [ "$arc" = 0 ] && ! grep -q '^FAIL' "$tmp/plant6alt.txt"; then
    echo "M1-S1 review: the planted SlotJoin with N not sealed is caught by the closed-tree reading (4 FAIL lines, each method's instanceof a step 1 reason); every instanceof read as M6's does not see it"
  else grep '^FAIL' "$tmp/plant6.txt" "$tmp/plant6alt.txt" | head -6; echo "M1-S1 review: FAIL the closed-tree reading does not catch the planted SlotJoin (N not sealed), or the reading that takes every instanceof as M6's does"; rc=1; fi
fi

# M4-T4b reviewer step: Reemit learns the object forms of docs/naming.md (the structures of Types by its own reading of docs/ownership.md
# section 3, the formats of Bridge, the overload suffix of M4 and `new`, a record of M3 or M4 outside it) and is run on documents of M4 before
# the goldens hold any (they do from M4-T2b's activation, where Goldens judges them as it judges the others: Types whole, the heads, the M1
# records): tools/ObjectsBlocks.java against the product emitter, block by block, on the spec's six M4 examples, review/M4-T4a's 17
# documents and the M4-T2b probes (review/M3-T4a/tools/objdocs.py). It links the product (the CLI's install), the judge above does not.
lib="$root/frontend/cli/build/install/achates/lib"
if [ ! -d "$lib" ] || ! command -v python3 > /dev/null; then echo "M1-S1 review: FAIL the object forms need the CLI's install ($lib) and python3" >&2; rc=1
else
  ocp=""; for j in "$lib"/*.jar; do ocp="$ocp${ocp:+:}$j"; done
  od="$tmp/objdocs"
  if ! javac "${jc[@]}" -nowarn -proc:none -cp "$ocp" -d "$tmp/otools" "$canon" "$here/tools/Reemit.java" "$here/tools/m4/ObjectsBlocks.java" > "$tmp/ojavac.txt" 2>&1; then cat "$tmp/ojavac.txt" >&2; echo "M1-S1 review: FAIL ObjectsBlocks does not compile" >&2; rc=1
  elif ! PYTHONDONTWRITEBYTECODE=1 python3 "$here/../M3-T4a/tools/objdocs.py" "$od" spec probes > "$tmp/objdocs.txt" 2>&1; then cat "$tmp/objdocs.txt" >&2; echo "M1-S1 review: FAIL objdocs.py" >&2; rc=1
  else
    java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$ocp:$tmp/otools" ObjectsBlocks "$reserved" "$od/spec" "$here/../M4-T4a/documents" "$od/probes" > "$tmp/objects.txt" 2>&1
    grep '^DIFF ' "$tmp/objects.txt" | head -10
    summary="$(grep '^objects judged ' "$tmp/objects.txt")"
    # at least the documents of this branch's base (141: the probes grow with main's M4-T2b set), every one the same
    if [[ "$summary" =~ ^objects\ judged\ ([0-9]+),\ same\ ([0-9]+),\ differ\ 0,\ product\ refused\ 2,\ until\ M4-T16d\ ([0-9]+),\ records\ written\ ([0-9]+),\ formats\ ([0-9]+)$ ]] \
       && [ "${BASH_REMATCH[1]}" -ge 141 ] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] && [ "${BASH_REMATCH[4]}" -ge 10 ] && [ "${BASH_REMATCH[5]}" -ge 104 ] \
       && grep -qx 'product refused: j02_two_rounds_over_the_limit_noproto n03_value_constructor_on_a_parameter_rests_on_L33_nomodel' "$tmp/objects.txt"; then echo "M1-S1 review: the object forms: $summary"
    else echo "M1-S1 review: FAIL the object forms: wanted at least 141 judged, all the same, 2 refused (M4-T2b's j02 and n03), at least 10 records of M1 and 104 formats; got '$summary'"; rc=1; fi
  fi
fi
# M12-S4: the stack-entry type row of step 3 (Goldens.stackEntryRow; docs/ir-spec.md section 7, "The type rows (step 3)"). The golden of
# java/spec/JdkArraycopyObjectOperand (C1-S4) refuses fromMerge and intoMerge with UNSUPPORTED_INSN:iconst_0 at the join where a [I and a
# [J meet as an Object under the stack (offsets 9 and 11); the judge reads the row from the class file's frame there. The control: the
# committed golden, both methods judged as the M2 lifter's refusals, no failure. The plant: a copy whose golden names the other iconst_0
# of each method (11 and 1: the same mnemonic, an instruction M1 translates, no frame and no reference under it), beside the same
# source: each must be a FAIL of the M2 reading (a row that is no type row and that step 1 cannot give), so the judge does not take a
# row on its mnemonic alone.
ao=java/spec/JdkArraycopyObjectOperand; pl7="$tmp/plant12"
if [ -f "$root/tests/fixtures/expected/ir/javac/$ao.ir.json" ]; then
  mkdir -p "$pl7/tests/fixtures/java/spec" "$pl7/tests/fixtures/expected/ir/javac/java/spec" "$pl7/tests/fixtures/expected/lean/javac/java/spec" "$pl7/tests/fixtures/expected/manifest/javac/java/spec"
  cp "$root/tests/fixtures/$ao.java" "$pl7/tests/fixtures/$ao.java"
  cp -r "$root/tests/fixtures/expected/lean/javac/$ao" "$pl7/tests/fixtures/expected/lean/javac/java/spec/"
  cp "$root/tests/fixtures/expected/manifest/javac/$ao.manifest.json" "$pl7/tests/fixtures/expected/manifest/javac/$ao.manifest.json"
  sed -e 's/{"code":"UNSUPPORTED_INSN","detail":"iconst_0","at":9,"line":25}/{"code":"UNSUPPORTED_INSN","detail":"iconst_0","at":11,"line":25}/' \
      -e 's/{"code":"UNSUPPORTED_INSN","detail":"iconst_0","at":11,"line":29}/{"code":"UNSUPPORTED_INSN","detail":"iconst_0","at":1,"line":29}/' \
      "$root/tests/fixtures/expected/ir/javac/$ao.ir.json" > "$pl7/tests/fixtures/expected/ir/javac/$ao.ir.json"
  java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$root" "$tmp/control12work" "$reserved" "$root/tests/fixtures/$ao.java" > "$tmp/control12.txt" 2>&1
  java "${jvm[@]}" -cp "$cp:$tmp/tools" Goldens "$pl7" "$tmp/plant12work" "$reserved" "$pl7/tests/fixtures/$ao.java" > "$tmp/plant12.txt" 2>&1
  c1="$(grep -c '^skip java/spec/JdkArraycopyObjectOperand\.java: spec\.JdkArraycopyObjectOperand#\(fromMerge(Z\[I\[J\[II)V\|intoMerge(Z\[I\[I\[JI)V\): a refusal of the M2 lifter ' "$tmp/control12.txt")"
  p1="$(grep -c '^FAIL java/spec/JdkArraycopyObjectOperand\.java: spec\.JdkArraycopyObjectOperand#fromMerge(Z\[I\[J\[II)V: M1 refuses it for .*step 1 can give only UNSUPPORTED_INSN:invokestatic at a call .*; not \[{"code":"UNSUPPORTED_INSN","detail":"iconst_0","at":11,"line":25}\]' "$tmp/plant12.txt")"
  p2="$(grep -c '^FAIL java/spec/JdkArraycopyObjectOperand\.java: spec\.JdkArraycopyObjectOperand#intoMerge(Z\[I\[I\[JI)V: M1 refuses it for .*step 1 can give only UNSUPPORTED_INSN:invokestatic at a call .*; not \[{"code":"UNSUPPORTED_INSN","detail":"iconst_0","at":1,"line":29}\]' "$tmp/plant12.txt")"
  if cmp -s "$root/tests/fixtures/expected/ir/javac/$ao.ir.json" "$pl7/tests/fixtures/expected/ir/javac/$ao.ir.json"; then
    echo "M1-S1 review: FAIL the plant in JdkArraycopyObjectOperand's golden did not apply"; rc=1
  elif [ "$c1" = 2 ] && grep -q '^1 fixtures judged, .*, 0 failures$' "$tmp/control12.txt" && [ "$p1" = 1 ] && [ "$p2" = 1 ]; then
    echo "M1-S1 review: the stack-entry type rows of JdkArraycopyObjectOperand#fromMerge and #intoMerge are read from the frames at their joins; the same row planted at the other iconst_0 of each method is a FAIL"
  else grep '^FAIL' "$tmp/control12.txt" "$tmp/plant12.txt" | cut -c1-400 | head -6
    echo "M1-S1 review: FAIL the stack-entry type row: the control's two methods ($c1 of 2 judged as refusals of the M2 lifter) or the planted rows at 11 and 1 ($p1 and $p2 of 1 each)"; rc=1; fi
else echo "M1-S1 review: FAIL tests/fixtures/expected/ir/javac/$ao.ir.json is gone (the stack-entry type row's control and plant)"; rc=1; fi
if [ "$rc" = 0 ]; then echo "M1-S1 review fixtures: all ok"; else echo "M1-S1 review fixtures: FAILED" >&2; fi
exit "$rc"
