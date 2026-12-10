#!/usr/bin/env bash
# Reviewer fixtures for M5-T1d-d3 (the evidence kind `static-read`: docs/fixture-format.md 3, 6.1, 6.2 and 12.1; plan/M5-tasks.md,
# "M5-T1d-d3"; decision "M5-T1d-d3"). Usage, from anywhere:
#   tests/fixtures/review/M5-T1d-d3/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when all pass; --update rewrites expected/probes.txt (read its diff). The gate runs this script (scripts/gate.sh,
# review_runs). Needs java, javac and bin/achates (fixtures build, fixtures list, evidence); tools/ReadForm.java and tools/Statics5.java
# are compiled against the CLI's install (frontend/cli/build/install/achates/lib).
#
# The property: `static-read` passes for a judged method exactly when SR1 and SR2 hold on the class files of the fixture's build
# output under the compiler under test (SR2: the method holds no putstatic; SR1: it holds a getstatic that names a class D of the
# build output, D itself declares a field of that name and descriptor, and the field lacks ACC_STATIC or ACC_FINAL (a), or a method
# of D not named <clinit> holds a putstatic of that name and descriptor, whatever class it names (b); every instruction, reachable
# or not). Its detail names the read SR1 took (the first in code order; for one read (a) before (b)) by its byte offset and triple, or
# what failed, and nothing of the machine. So no writer passes, and every method that L38 refuses with MUTABLE_STATIC from a read
# alone passes (step 0, docs/reviews/M5-T1d-d3.md).
#
#   0. The choice rule of 6.1 and the witness rules of 3 and 6.2: each line of tools/headers.txt (a header the reviewer read from the
#      text, and its outcome) as a header-only listing of a scratch root, through `achates fixtures lint --with-waiting`.
#   1. The probes (probes/: the step-0 probes with headers, step 2's Offsets, Offsets49 and Writers, and Fat.java, written here: a
#      method javac and ECJ compile with goto_w) as fixtures of a scratch root of milestone M5 whose STATUS.md holds them back with a
#      waiting line on M5-T1d (fixture-format 3.1). Without --with-waiting nothing of them is built or judged; with it, `achates
#      evidence --all --verbose` judges every part, and each static-read line (the check's line alone: the verdict and the reasons
#      are the lifter's, M5-T1d's) is read by tools/ReadForm.java against the form, the text (tools/Statics5.java, L38) and the JVM
#      (expected/probes.txt). Two classes no compiler writes (a ConstantValue on a non-final static, an interface field that is not
#      final) go to the product's class directly.
#   2. The sweep: every method with code of every fixture build of the tree (`fixtures build --with-waiting`), the product's check
#      called directly beside the form and the text: no difference, no writer passes, every reader L38 refuses with MUTABLE_STATIC
#      passes, so do the 20 readers on record of tools/readers.txt (step 0's sweep on branch M5-T1d's manifests: the decision's four
#      judged readers, the four beside STATIC_ARRAY_WRITE, javac and ECJ, and SNode#swap of the two ExSymExeGetStatic files), and where
#      the tree has manifests, a MUTABLE_STATIC at getstatic offsets alone passes and one at a putstatic fails. Since M6-G3 the sweep
#      skips a stop fixture (the listing's `stop` field: no judged method); 2b plants one in a scratch root (a four-byte method name).
#   --deep: (3) eight plants of the product's class (copies compiled ahead of the install, never the tree), each of which step 1's
#      comparison must report on some probe.
# About 15 CPU s in the gate part, 35 with --deep (alone, at a 1-minute load of 3 to 10). No check has a wall-clock limit.
set -u
deep=0; update=0; root=.
for a in "$@"; do
  case "$a" in
    --deep) deep=1 ;;
    --update) update=1 ;;
    *) root=$a ;;
  esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$root" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M5-T1d-d3 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M5-T1d-d3 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M5-T1d-d3 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -f "$lib/cli-0.1.0.jar" ] || { echo "M5-T1d-d3 review: FAIL the CLI's install has no cli jar under $lib" >&2; exit 1; }
mkdir -p "$tmp/tools"
javac -J-XX:ActiveProcessorCount=1 -proc:none -nowarn -cp "$lib/*" -d "$tmp/tools" "$here/tools/Statics5.java" "$here/tools/ReadForm.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M5-T1d-d3 review: FAIL tools/ReadForm.java does not compile against $lib" >&2; exit 1; }
readform() { java "${jvm[@]}" -Xss8m -cp "$1:$lib/*" ReadForm "${@:2}"; }

# The probes as fixtures of a scratch root: versions.toml, lean/lean-toolchain, a STATUS.md of milestone M5 with a waiting line on
# M5-T1d for the probes' directory (M5-T1d has no Done line there), each probe with the marker on its first line, and Fat.java.
R="$tmp/root"
mkdir -p "$R/tests/fixtures/review/probe" "$R/lean"
cp "$root/versions.toml" "$R/"; cp "$root/lean/lean-toolchain" "$R/lean/"
printf '# STATUS\n\n**Milestone:** M5\n\n## Done this milestone\n\n## Waiting fixtures\n- `tests/fixtures/review/probe/` · M5-T1d · review/M5-T1d-d3, run.sh\n\n## Needs a human\n' > "$R/STATUS.md"
for p in "$here"/probes/*; do { echo "// achates-fixture"; tail -n +2 "$p"; } > "$R/tests/fixtures/review/probe/$(basename "$p")"; done
{
  printf '// achates-fixture\n// source: promoted:review-M5-T1d-d3\n// feature: Fat\n// compilers: javac, ecj\n// milestone: M5\n// verdict: REJECT\n'
  printf '// reason: MUTABLE_STATIC\n// evidence: static-read\n// method: Fat#fat(I)I\n\n'
  printf '// Written by run.sh: a method of more than 32 KiB of code, so that the jump over the array is a goto_w and the read after it\n'
  printf '// is at an offset above 32767.\npackage review;\n\npublic class Fat {\n    static int counter;\n\n    static int fat(int x) {\n'
  printf '        if (x > 0) {\n            int[] a = {'
  for _ in $(seq 4200); do printf '1000, '; done
  printf '};\n            x = a[x %% a.length];\n        }\n        return counter + x;\n    }\n}\n'
} > "$R/tests/fixtures/review/probe/Fat.java"
nprobes=$(ls "$R/tests/fixtures/review/probe" | wc -l)

echo "== 0. the choice rule and the witness rules: tools/headers.txt through achates fixtures lint --with-waiting"
H="$tmp/hroot"
mkdir -p "$H/tests/fixtures/review/probe" "$H/lean"
cp "$root/versions.toml" "$H/"; cp "$root/lean/lean-toolchain" "$H/lean/"
cp "$R/STATUS.md" "$H/"
ncases=0; nvalid=0
trim() { sed 's/^ *//; s/ *$//' <<< "$1"; }
while IFS='|' read -r name verdict reason evidence witness want; do
  name="$(trim "$name")"; reason="$(trim "$reason")"; witness="$(trim "$witness")"; want="$(trim "$want")"
  ncases=$((ncases + 1)); [ "$want" = ok ] && nvalid=$((nvalid + 1))
  {
    printf '// achates-fixture\n// source: promoted:review-M5-T1d-d3\n// feature: Header\n// compilers: assembler\n// milestone: M5\n'
    printf '// verdict: %s\n' "$(trim "$verdict")"
    [ "$reason" = - ] || printf '// reason: %s\n' "$reason"
    printf '// evidence: %s\n' "$(trim "$evidence")"
    [ "$witness" = - ] || printf '// witness: %s\n' "${witness//H#/H$name#}"
    printf '\n; tools/headers.txt, case %s (lint only: never built)\n.class review/H%s 52\n.method public static f ()I\n  iconst_0\n  ireturn\n.end\n' "$name" "$name"
  } > "$H/tests/fixtures/review/probe/H$name.asm"
  printf '%s %s\n' "H$name" "$want" >> "$tmp/hwant.txt"
done < <(grep -v '^#' "$here/tools/headers.txt" | grep -v '^ *$')
"$achates" fixtures lint --root "$H" --with-waiting > "$tmp/hlint.txt" 2>&1
while read -r file want; do
  got="$(grep -m1 "^tests/fixtures/review/probe/$file\.asm:" "$tmp/hlint.txt" | awk -F': ' '{print $2}')"
  printf '%s %s\n' "$file" "${got:-ok}"
done < "$tmp/hwant.txt" > "$tmp/hgot.txt"
if diff "$tmp/hwant.txt" "$tmp/hgot.txt" > "$tmp/hdiff.txt" && grep -q "^$ncases fixture file(s), $nvalid valid, $((ncases - nvalid)) error(s)" "$tmp/hlint.txt"; then
  ok "the $ncases header cases: $nvalid valid, the others refused with the code tools/headers.txt names"
else cat "$tmp/hdiff.txt"; grep 'fixture file(s)' "$tmp/hlint.txt"; fail "the header cases (want < > lint)"; fi

echo "== 1. the probes through achates evidence --with-waiting (javac, ECJ, kotlinc, the assembler), against the form: expected/probes.txt"
"$achates" fixtures build --root "$R" --out "$R/build/nowait" > "$tmp/nowait.txt" 2>&1
waiting="$(grep -c '^waiting review/probe/' "$tmp/nowait.txt")"
if [ "$waiting" -ge "$nprobes" ] && [ ! -d "$R/build/nowait/javac/review" ]; then ok "without --with-waiting the $nprobes probes wait for M5-T1d ($waiting waiting parts) and nothing of them is built"
else tail -3 "$tmp/nowait.txt"; fail "without --with-waiting: $waiting waiting parts listed for $nprobes probes"; fi
if "$achates" fixtures build --root "$R" --with-waiting --out "$R/build/fixtures" > "$tmp/build.txt" 2>&1 && grep -q ' 0 error(s)' "$tmp/build.txt"; then
  ok "fixtures build --with-waiting: $(grep -o '[0-9]* built' "$tmp/build.txt" | head -1)"
  "$achates" evidence --root "$R" --built "$R/build/fixtures" --show 0 --all --verbose > "$tmp/ev-nowait.txt" 2>&1
  if grep -q '^evidence: 0 method(s) judged' "$tmp/ev-nowait.txt"; then ok "evidence without --with-waiting judges none of them"
  else grep '^evidence: ' "$tmp/ev-nowait.txt"; fail "evidence without --with-waiting judged some probe"; fi
  "$achates" evidence --root "$R" --built "$R/build/fixtures" --with-waiting --show 0 --all --verbose > "$tmp/ev.txt" 2>&1; rc=$?
  summary="$(grep '^evidence: ' "$tmp/ev.txt" | tail -1)"
  lines="$(grep -c ': static-read \(pass\|fail\): ' "$tmp/ev.txt")"
  # Exit 1 is expected while the lifter refuses every read with UNSUPPORTED_INSN:getstatic (the parts say MUTABLE_STATIC); 0 or 1 after.
  if { [ "$rc" = 0 ] || [ "$rc" = 1 ]; } && [ -n "$summary" ]; then ok "achates evidence --with-waiting ran (exit $rc: $summary; $lines static-read lines)"
  else tail -5 "$tmp/ev.txt"; fail "achates evidence --with-waiting: exit $rc"; fi
  readform "$tmp/tools" probes "$R" "$tmp/ev.txt" > "$tmp/probes.txt" 2>&1; rc=$?
  if [ "$update" = 1 ]; then cp "$tmp/probes.txt" "$here/expected/probes.txt"; echo "updated expected/probes.txt"; fi
  if [ "$rc" = 0 ]; then ok "every static-read line is the form's, and no probe is a FINDING ($(grep -c '^  product: the form' "$tmp/probes.txt") methods; $(grep -c '^  verdict: GAP' "$tmp/probes.txt") GAP)"
  else grep -B7 'PRODUCT DIFFERS\|FINDING\|EXTRA CLI\|no static-read line\|not built\|no such method\|Exception' "$tmp/probes.txt" | head -40; fail "the probes: exit $rc, $(grep '^problems: ' "$tmp/probes.txt")"; fi
  if diff -u "$here/expected/probes.txt" "$tmp/probes.txt" > "$tmp/probes.diff"; then ok "expected/probes.txt (text, form, JVM, the CLI's line)"
  else head -40 "$tmp/probes.diff"; fail "the probes differ from expected/probes.txt (diff above)"; fi
else
  tail -5 "$tmp/build.txt"; fail "fixtures build --with-waiting in the scratch root"
fi

echo "== 2. the sweep: every method of every fixture build of the tree, the product beside the form, the text and the manifests"
if "$achates" fixtures build --root "$root" --with-waiting --out "$tmp/fx" > "$tmp/fx.txt" 2>&1 \
   && "$achates" fixtures list --root "$root" --json --with-waiting --built "$tmp/fx" > "$tmp/list.json" 2> "$tmp/list.err"; then
  readform "$tmp/tools" sweep "$tmp/fx" "$tmp/list.json" "$root/tests/fixtures/expected/manifest" "$here/tools/readers.txt" > "$tmp/sweep.txt" 2>&1; rc=$?
  s="$(grep '^methods: \|^product: \|^form passes: \|^named readers: \|^problems: ' "$tmp/sweep.txt" | tr '\n' ' ')"
  if [ "$rc" = 0 ]; then ok "the sweep: $s"
  else grep 'PROBLEM\|MISSING\|TOO FEW\|Exception' "$tmp/sweep.txt" | head -20; fail "the sweep: exit $rc, $s"; fi
else
  tail -3 "$tmp/fx.txt" "$tmp/list.err"; fail "fixtures build or list --with-waiting on the tree"
fi
# 2b (M6-G3, reviewer's step on the sets): the sweep skips a stop fixture by the listing's `stop` field (docs/fixture-format.md 14: no
# judged method), whose stop class may hold names that DataInputStream.readUTF refuses (Statics5.Raw reads them outside the sweep's try).
# A scratch root holds one stop fixture whose unrelated raw class has a method named by a four-byte form (f0 9f 98 80, CF1); the sweep
# over it (the seam: --min 0, no named reader) must skip it, list it and pass. Without the skip it ends on that name.
S="$tmp/stoproot"
mkdir -p "$S/tests/fixtures/review/probe" "$S/lean"
cp "$root/versions.toml" "$S/"; cp "$root/lean/lean-toolchain" "$S/lean/"
printf '# STATUS\n\n**Milestone:** M6\n\n## Waiting fixtures\n\n## Needs a human\n' > "$S/STATUS.md"
{
  printf '// achates-fixture\n// source: promoted:review-M5-T1d-d3\n// feature: StopFour\n// compilers: assembler\n// milestone: M6\n'
  printf '// stop: probe.Bad CF1\n// entry: probe.StopFour#f()I\n\n; Written by run.sh (2b): probe.Bad, which nothing names, has a method whose name is f0 9f 98 80.\n'
  printf '.class probe/StopFour 52\n.method public static f ()I\n  iconst_1\n  ireturn\n.end\n\n'
  printf '.rawclass probe/Bad\n  version 0 52\n  pool\n    n utf8 "probe/Bad"\n    self class n\n    o utf8 "java/lang/Object"\n    sup class o\n'
  printf '    mx utf8 bytes f09f9880\n    md utf8 "()I"\n    code utf8 "Code"\n  access 0x0021\n  this self\n  super sup\n  method 0x0009 mx md\n'
  printf '    attribute code {\n      u2 1\n      u2 0\n      u4 2\n      bytes 03ac\n      u2 0\n      attributes {\n      }\n    }\n  attributes {\n  }\n.endclass\n'
} > "$S/tests/fixtures/review/probe/StopFour.asm"
: > "$tmp/no-readers.txt"
if "$achates" fixtures build --root "$S" --out "$S/fx" > "$tmp/stopfx.txt" 2>&1 && [ -f "$S/fx/assembler/review/probe/StopFour/probe/Bad.class" ] \
   && "$achates" fixtures list --root "$S" --json --built "$S/fx" > "$S/list.json" 2> "$tmp/stoplist.err"; then
  readform "$tmp/tools" sweep "$S/fx" "$S/list.json" "$S/none" "$tmp/no-readers.txt" --min 0 > "$tmp/stopsweep.txt" 2>&1; rc=$?
  if [ "$rc" = 0 ] && grep -qx 'stop fixtures skipped: 1' "$tmp/stopsweep.txt" && ! grep -q '^methods: ' "$tmp/stopsweep.txt"; then
    ok "2b: the sweep skips the stop fixture with a four-byte method name (stop fixtures skipped: 1, no method read)"
  else head -8 "$tmp/stopsweep.txt"; fail "2b: the sweep over a stop fixture with a four-byte method name: exit $rc"; fi
else tail -3 "$tmp/stopfx.txt" "$tmp/stoplist.err"; fail "2b: fixtures build or list of the stop fixture in a scratch root"; fi

if [ "$deep" = 1 ] && [ -d "$R/build/fixtures" ]; then
  echo "== deep 3. plants of the product's StaticReadEvidence (copies compiled ahead of the install): step 1's comparison reports each"
  src="$root/frontend/cli/src/main/java/achates/cli/StaticReadEvidence.java"
  readform "$tmp/tools" probes "$R" - --form-only > "$tmp/plant-none.txt" 2>&1 && ok "unplanted, the product called directly: every probe is the form's" \
    || { grep -B3 'PRODUCT DIFFERS' "$tmp/plant-none.txt" | head; fail "the unplanted product called directly differs from the form"; }
  plant() {   # plant <name> <perl substitution>: the copy must compile and the comparison must report it
    local name="$1" sub="$2" d="$tmp/plant-$1"
    mkdir -p "$d/src" "$d/classes"
    perl -0pe "$sub" "$src" > "$d/src/StaticReadEvidence.java"
    if cmp -s "$src" "$d/src/StaticReadEvidence.java"; then fail "plant $name: the substitution changed nothing"; return; fi
    javac -J-XX:ActiveProcessorCount=1 -proc:none -nowarn -cp "$lib/*" -d "$d/classes" "$d/src/StaticReadEvidence.java" > "$d/javac.txt" 2>&1 \
      || { head -3 "$d/javac.txt"; fail "plant $name does not compile"; return; }
    readform "$d/classes:$tmp/tools" probes "$R" - --form-only > "$d/out.txt" 2>&1
    local n; n="$(grep -c 'PRODUCT DIFFERS' "$d/out.txt")"
    if [ "$n" -gt 0 ]; then ok "plant $name: reported on $n probe methods"; else fail "plant $name: not reported"; fi
  }
  plant no-sr2 's/return result\(false, "SR2 failed: putstatic " \+ instruction\.describe\(\)\);/continue;/'
  plant no-b 's/for \(var method : declaring\.methods\(\)\.entrySet\(\)\)/for (var method : java.util.Map.<Method, List<Instruction>>of().entrySet())/'
  plant clinit-writes 's/if \(method\.getKey\(\)\.name\(\)\.equals\("<clinit>"\)\) continue;//'
  plant same-owner 's/writer\.field\(\)\.equals\(instruction\.field\(\)\)/writer.field().equals(instruction.field()) \&\& writer.owner().equals(instruction.owner())/'
  plant name-only 's/Integer access = declaring\.fields\(\)\.get\(instruction\.field\(\)\);/Integer access = declaring.fields().entrySet().stream().filter(x -> x.getKey().name().equals(instruction.field().name())).map(Map.Entry::getValue).findFirst().orElse(null);/'
  plant last-read 's/for \(Instruction instruction : code\) \{\n            Declared declaring/for (Instruction instruction : code.reversed()) {\n            Declared declaring/'
  plant index-offset 's/instructions\.add\(new Instruction\(opcode, reader\.offset,/instructions.add(new Instruction(opcode, instructions.size(),/'
  plant supers 's/Integer access = declaring\.fields\(\)\.get\(instruction\.field\(\)\);/Integer access = declaring.fields().get(instruction.field()); for (Declared up = declaring; access == null \&\& up != null; ) { up = classes.values().stream().filter(x -> x != declaring \&\& x.fields().containsKey(instruction.field())).findFirst().orElse(null); if (up != null) access = up.fields().get(instruction.field()); }/'
fi

[ "$fails" = 0 ] && echo "M5-T1d-d3 review: all pass" || echo "M5-T1d-d3 review: $fails failed"
[ "$fails" = 0 ]
