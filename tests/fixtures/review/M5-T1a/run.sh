#!/usr/bin/env bash
# Reviewer probes for M5-T1a, step 0, rounds 1 to 6: "Task 1: the design" of plan/M5-tasks.md (D1 to D5, the closed form of the
# CLINIT_SIDE_EFFECT guard) and, from round 4, M5-T1-f2's reader rules (CF1 to CF3; CF4 from round 5), before any text or code
# (docs/reviews/M5-T1a.md, "Step 0", "Step 0, round 2" to "Step 0, round 6"); and the builder-trusted text that writes the form,
# its rounds 1 and 2 (docs/reviews/M5-T1a.md, "The text, round 1" and "The text, round 2": tools/Text1.java, AliasPair.java,
# NullShare.java, Floats.java and the Lean check, near the end).
# Usage, from anywhere:
#   tests/fixtures/review/M5-T1a/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the output equals expected/probes.txt and each check below holds; --update rewrites the pin (read its diff).
#
# The property (plan/M5.md, "Reviewer scope"; docs/promise/assumptions.md, extracted_constants): an initializer that passes D2 to
# D5 has a constant that is a function of D's bytes alone, and its extraction neither fails, hangs nor differs between runs or hosts.
# The probes (the .asm listings and .java files here; those the assembler cannot write are made by tools/Probe5.java) go through a
# second reading of D1 to D5 as redesigned a fifth time (decision "M5-T1a, the operator's sixth round and the fifth redesign"),
# written from the text (tools/Probe5.java): the reader's rules first (CF1: every CONSTANT_Utf8 entry the standard encoding of what
# ASM decodes; CF2: no field or method twice; CF4: no attribute of JVMS Table 4.7-B below its first version; CF3: else the run
# stops); JVMS 5.4.3.2 resolution and 5.4.4 access with nestmates as the contrast (round 5: a nest host that is a third class, and
# its load), and D1's link since round 6 (the reference names D; L19's (b) and (c), no nestmate; "Loaded before the read"); D2's clauses (no superinterface) and the scan for writes outside the initializer; D3 on every
# method named <clinit>, wide, the counts and the elements they create, exactly; D4 on a fresh thread of 8 MiB in a loader that
# holds D alone (its parent the platform loader; the names it is asked for printed; since round 6 a D of major version 50 refused), F read by findStaticGetter, a
# VirtualMachineError a failure of the tool, a read that throws a refusal, twice, and once over the probe's classes for contrast;
# D5's walk from the value, by identity, a scalar, and the names the IR can write; and the JVM's own read (f() in a fresh loader
# over the probe's classes; since round 6, once more in a loader that records the classes the read itself makes the JVM load).
# More runs in child JVMs: the frame probe (F3: BigFrame and the format's largest frame, interpreted and
# compiled, the caller at two depths); the chain probe (round 2's F6: D's supertypes in a chain of 1420 interfaces, or a chain of
# 1560 superclasses that the verifier loads for another method of D: D alone, then over the class path, interpreted, under -Xbatch
# first and after ten extractions over the class path); and the env probe (rounds 3 and 4: the lifter's JVM options against D4's
# check before first use, from round 4 every input argument on a closed list: an agent loaded by -Xrun, -Xbootclasspath/a,
# --add-modules, options from JAVA_TOOL_OPTIONS and from an options file, and a system class loader). README.md has the tables.
#
# None of the files carries the fixture marker: the reason codes are M5-T1a's text's to name, and the set waits for the constants
# tasks (STATUS.md, "Waiting fixtures"). M5-T1d's step 1 turns the probes into module tests. No golden, no product code: the CLI's
# install gives the test assembler (achates.fixture.Assembler) and ASM. About 11 CPU s; --deep adds MultiTall's JVM read (2^60
# arrays: OutOfMemoryError at -Xmx128m) and the L32 run.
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
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in java javac jar; do command -v "$t" > /dev/null || { echo "M5-T1a review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T1a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm asm-tree asm-util; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T1a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData)

javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Probe5.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T1a review: FAIL tools/Probe5.java does not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
out="$tmp/probes.txt"
java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx128m -cp "$tmp/cls:$cp" review.Probe5 "$here" $([ "$deep" = 1 ] && echo --deep) > "$out" 2>&1 \
  || { cat "$out"; fail "tools/Probe5.java exits with an error"; }
echo "== (F3: BigFrame and MaxFrame in two JVMs)" >> "$out"
java "${jvm[@]}" -Xint -cp "$tmp/cls:$cp" review.Probe5 --frame >> "$out" 2>&1 || fail "the interpreted frame probe exits with an error"
java "${jvm[@]}" -Xcomp -XX:TieredStopAtLevel=1 -cp "$tmp/cls:$cp" review.Probe5 --frame >> "$out" 2>&1 || fail "the compiled frame probe exits with an error"
# F6 (round 2). The lengths sit between the interpreted and the compiled limits of an 8 MiB thread on pinned JVM with round 2's
# loader over the class path: interfaces 1365 (-Xint) and 1480 (-Xcomp), superclasses 1495 and 1635 (docs/reviews/M5-T1a.md).
# -Xbatch makes each compilation finish before the thread goes on, so the run after the warm-up is the same in every run. Each JVM
# extracts D alone (the second redesign) first, then over the class path (the contrast that shows F6).
echo "== (F6: D's supertypes from the class path, on the fresh thread, in six JVMs)" >> "$out"
for k in "iface 1420" "super 1560"; do
  java "${jvm[@]}" -Xint -cp "$tmp/cls:$cp" review.Probe5 --chain $k >> "$out" 2>&1 || fail "the chain probe ($k, -Xint) exits with an error"
  java "${jvm[@]}" -Xbatch -cp "$tmp/cls:$cp" review.Probe5 --chain $k >> "$out" 2>&1 || fail "the chain probe ($k, -Xbatch) exits with an error"
  java "${jvm[@]}" -Xbatch -cp "$tmp/cls:$cp" review.Probe5 --chain $k 10 600 >> "$out" 2>&1 || fail "the chain probe ($k, -Xbatch, warm) exits with an error"
done
# Round 3: D4's check before first use against the lifter's JVM options. tools/Agent5.java is a Java agent that rewrites
# review/AgentD; -Xruninstrument loads it with no -javaagent, -agentlib or -agentpath argument. The first JVM writes the two classes
# for -Xbootclasspath/a; the second runs with the agent, those classes on the boot class path, an incubator module added, and the
# pinned ASM as a named module (the tool's own library, as a modular launch of the CLI would have it).
echo "== (round 3: the lifter's JVM options and D4's check before first use, in two JVMs)" >> "$out"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -d "$tmp/agent" "$here/tools/Agent5.java" > "$tmp/javac-agent.txt" 2>&1 \
  || { echo "M5-T1a review: FAIL tools/Agent5.java does not compile:" >&2; cat "$tmp/javac-agent.txt" >&2; exit 1; }
printf 'Premain-Class: review.Agent5\n' > "$tmp/agent-manifest.txt"
jar --create --file "$tmp/agent5.jar" --manifest "$tmp/agent-manifest.txt" -C "$tmp/agent" review || { echo "M5-T1a review: FAIL jar" >&2; exit 1; }
java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Probe5 --env "$tmp/bcp" >> "$out" 2>&1 || fail "the env probe (plain) exits with an error"
asm=$(ls "$lib"/asm-[0-9]*.jar | head -1)
java "${jvm[@]}" -Xruninstrument:"$tmp/agent5.jar" -Xbootclasspath/a:"$tmp/bcp" --module-path "$asm" --add-modules jdk.incubator.vector,org.objectweb.asm \
  -cp "$tmp/cls:$cp" review.Probe5 --env "$tmp/bcp" >> "$out" 2>&1 || fail "the env probe (-Xrun, -Xbootclasspath/a, --module-path, --add-modules) exits with an error"
# Round 4 (R3-N1's closed list): a third JVM whose boot class path comes from JAVA_TOOL_OPTIONS and whose options file
# (-XX:VMOptionsFile, which getInputArguments does not list, though it lists what the file holds) names a system class loader.
# (An agent cannot be added here: a Java agent appends its jar to the system class loader, which a custom one does not take.)
# The JVM's "Picked up" line goes to stderr (dropped: it holds the path) and CDS's warning to stdout ("[...]": dropped).
echo "== (round 4: -Xbootclasspath/a from JAVA_TOOL_OPTIONS, and -Djava.system.class.loader from an options file)" >> "$out"
printf -- '-Djava.system.class.loader=review.Probe5$Sys5\n' > "$tmp/vmoptions.txt"
JAVA_TOOL_OPTIONS="-Xbootclasspath/a:$tmp/bcp" java "${jvm[@]}" -XX:VMOptionsFile="$tmp/vmoptions.txt" -cp "$tmp/cls:$cp" review.Probe5 --env "$tmp/bcp" \
  2> "$tmp/env3.err" | grep -v '^\[' >> "$out"; st=("${PIPESTATUS[@]}")
# C2-T1t: the probe's own exit, from the pipe's first place. With no pipefail the `|| fail` this line ended in read grep's status alone
# (0 whenever the probe printed a line outside "[...]"), so the probe's exit never reached the set; grep's status stays a failure as it was.
[ "${st[0]}" = 0 ] && [ "${st[1]}" = 0 ] || fail "the env probe (JAVA_TOOL_OPTIONS, -XX:VMOptionsFile) exits with an error (exit ${st[0]}; grep ${st[1]})"

# --deep, outside the round (a follow-up for the architect): M4's L32 has F7's second road today. The product lifter lifts a
# version-47 reader whose getfield names Fp.x in an overlong form with a field place Fp.x; the JVM throws NoSuchFieldError.
if [ "$deep" = 1 ]; then
  echo "== (--deep, outside the round: L32's getfield through an overlong name, the product lifter and the JVM)" >> "$out"
  java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Probe5 --l32 "$tmp/l32" >> "$out" 2>&1 || fail "the l32 probe exits with an error"
  if ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/l32" --entry='review.Rd#g(Lreview/Fp;)I' \
      --out="$tmp/l32.json" > "$tmp/l32.txt" 2>&1; then
    if grep -qF '"place":{"k":"field","base":{"k":"local","name":"p0"},"class":"review.Fp","name":"x"}' "$tmp/l32.json"; then
      echo "L32 (outside the round): the product lifter lifts review.Rd#g(Lreview/Fp;)I with the field place review.Fp.x" >> "$out"
    else
      echo "L32 (outside the round): the product lifter writes review.Rd#g(Lreview/Fp;)I without the field place review.Fp.x" >> "$out"
    fi
  else
    echo "L32 (outside the round): achates extract exits with an error: $(head -1 "$tmp/l32.txt")" >> "$out"
  fi
fi

pin="$here/expected/probes.txt"
if [ "$update" = 1 ]; then
  [ "$deep" = 0 ] || { echo "M5-T1a review: --update writes the gate part's pin: run it without --deep" >&2; exit 1; }
  mkdir -p "$here/expected"; cp "$out" "$pin"; echo "wrote $pin ($(wc -l < "$pin") lines)"
fi
# The gate part's output equals the pin. --deep replaces MultiTall's "not run" JVM line with its read.
if [ "$deep" = 1 ]; then
  grep -v '^MultiTall: JVM\|^L32 (outside the round)\|^== (--deep' "$out" > "$tmp/cmp.txt"; grep -v '^MultiTall: JVM' "$pin" > "$tmp/pin.txt"
else
  cp "$out" "$tmp/cmp.txt"; cp "$pin" "$tmp/pin.txt"
fi
if diff "$tmp/pin.txt" "$tmp/cmp.txt" > "$tmp/diff.txt"; then ok "the probes' output equals expected/probes.txt ($(wc -l < "$pin") lines)"
else head -40 "$tmp/diff.txt"; fail "the probes' output differs from expected/probes.txt (above: < pin, > now)"; fi

# Each finding, as the line of the output that shows it (README.md says why each is one). Rounds 1 and 2's findings must now be
# refused or handled by the second redesign; round 3's F7 must still show.
has() { grep -qxF -- "$2" "$out" && ok "$1" || fail "$1: no line '$2'"; }
has "F1 handled: MultiWide's count is the 1001000 elements it creates, not the sum 2000" \
  "MultiWide: D3 in the form: 1 method(s) named <clinit>, 5 instructions, 1 allocation(s), elements created 1001000 (the first form's sum of counts 2000), max_locals 0, max_stack 2"
has "F1 handled: MultiTall's count is 2^61 - 2, not 120" \
  "MultiTall: D3 in the form: 1 method(s) named <clinit>, 63 instructions, 1 allocation(s), elements created 2305843009213693950 (the first form's sum of counts 120), max_locals 0, max_stack 60"
has "F1, round 2: Wrap64's count is 2^64 + 2 exactly (2 in 64-bit arithmetic)" \
  "Wrap64: D3 in the form: 1 method(s) named <clinit>, 6 instructions, 1 allocation(s), elements created 18446744073709551618 (the first form's sum of counts 239884870), max_locals 0, max_stack 3"
has "F2 handled: ClockInit is outside" "ClockInit: form: OUTSIDE at D3 (invokestatic)"
has "F2 handled: ClockInit2 is outside" "ClockInit2: form: OUTSIDE at D3 (invokestatic)"
has "F2 handled: ClockInit3 is outside" "ClockInit3: form: OUTSIDE at D3 (invokestatic)"
has "F3 handled: the format's largest frame, interpreted, the caller 1000 deep, extracts on the fresh thread" \
  "MaxFrame: D4 (interpreted mode), the caller on a thread of a 1 MiB stack, 1000 frames deep, on a fresh thread of 8 MiB (the redesign): [I{0}"
has "F3 handled: the format's largest frame, compiled, the caller 1000 deep, extracts on the fresh thread" \
  "MaxFrame: D4 (compiled mode), the caller on a thread of a 1 MiB stack, 1000 frames deep, on a fresh thread of 8 MiB (the redesign): [I{0}"
has "F3 still shows on the caller's thread (the first form)" \
  "BigFrame: D4 (interpreted mode), on a thread of a 1 MiB stack, 1000 frames deep (the first form): initialization throws java.lang.StackOverflowError"
has "F4 handled: DupNames reads the [J field, 22" "DupNames: D4 D alone, on a fresh thread of 8 MiB, by findStaticGetter: [J{22}; the same in a second fresh loader"
has "F4 still shows by name alone" "DupNames: D4 contrast: core reflection by name alone (getDeclaredField) gives [I{11}"
has "F5 handled: NullTop is refused" "NullTop: form: REFUSED at D5 (the value itself is null)"
has "F5 handled: NullCopy is refused" "NullCopy: form: REFUSED at D5 (the value itself is null)"
has "N1 handled: Reset52 is outside" "Reset52: form: OUTSIDE at D2 (method reset()V writes T:[I (putstatic review/Reset52))"
iface="DeepIface (1420 superinterfaces in a chain, none with a <clinit>): D2 refuses: D declares a superinterface: review/di/I0; D3 in the form"
super="DeepSuper (a method g whose verification loads a chain of 1560 superclasses): D2 holds; D3 in the form"
alone="a loader that holds D alone, on a fresh thread of 8 MiB: refused: initialization throws java.lang.NoClassDefFoundError"
for mode in "interpreted mode, first extraction" "mixed mode -Xbatch, first extraction" "mixed mode -Xbatch, after 10 extractions of chains of 600 over the class path"; do
  has "F6 handled: DeepIface, outside at D2, is refused at D4 D alone ($mode)" "$iface; D4 ($mode), $alone (review/di/I0); the loader was asked for review.di.I0"
  has "F6 handled: DeepSuper, in at D2 and D3, is refused at D4 D alone ($mode)" "$super; D4 ($mode), $alone (review/ds/C1559); the loader was asked for java.lang.Object, review.ds.C1559"
done
for k in "DeepIface (1420)" "DeepSuper (1560)"; do
  has "F6 still shows over the class path: ${k%% *} overflows on the first extraction under -Xbatch" \
    "$k: contrast (mixed mode -Xbatch, next in the same JVM), the first redesign's loader over the class path (round 2's F6), on a fresh thread of 8 MiB: a failure of the tool: initialization throws java.lang.StackOverflowError"
  has "F6 still shows over the class path: ${k%% *} extracts after ten extractions under -Xbatch" \
    "$k: contrast (mixed mode -Xbatch, next in the same JVM), the first redesign's loader over the class path (round 2's F6), on a fresh thread of 8 MiB: extracted [I{0}"
done
has "R2-N2 handled: a field named <clinit> is refused at D4 (the read throws)" \
  "NameClinit: form: REFUSED at D4 (the read throws java.lang.NoSuchFieldException (no such field: review.NameClinit.<clinit>/[I/getStatic))"
has "R2-N3 handled: ScalarConst is a scalar constant, 5" "ScalarConst: form: IN for N >= 0, extracted Integer 5"
# Round 4: F7 handled by the reader's rule (CF1 to CF3): each overlong probe stops the run before D1; the JVM lines keep the power.
stops='the run STOPS before D1 (CF3: review/'
has "F7 handled: OvlTwin stops the run (CF1 and CF2)" "OvlTwin: form: ${stops}OvlTwin's class file CF1: c1 81 reads \"A\", CF2: the field A:[I twice)"
has "F7 handled: OvlCtl stops the run (CF1 and CF2)" "OvlCtl: form: ${stops}OvlCtl's class file CF1: c1 81 reads \"A\", CF2: the field A:[I twice)"
has "F7 handled: OvlOnly stops the run (CF1)" "OvlOnly: form: ${stops}OvlOnly's class file CF1: c1 81 reads \"A\")"
has "F7 handled: OvlRef stops the run (CF1)" "OvlRef: form: ${stops}OvlRef's class file CF1: c1 81 reads \"A\")"
has "F7 handled: Ovl48 stops the run (CF1 and CF2)" "Ovl48: form: ${stops}Ovl48's class file CF1: c1 81 reads \"A\", CF2: the field A:[I twice)"
has "F7 still shows to the JVM: OvlTwin's getstatic reads the overlong field A, 2" "OvlTwin: JVM f() returns 2"
has "F7 still shows to the JVM: OvlRef's getstatic throws NoSuchFieldError" "OvlRef: JVM f() throws java.lang.NoSuchFieldError"
has "CF1 to CF3 refuse no earlier probe: the reader's rules name the five overlong classes and no other in round 3's group" \
  "CF (the reader's rule, M5-T1-f2): a run whose class path holds any of these stops: review/OvlTwin (CF1: c1 81 reads \"A\", CF2: the field A:[I twice); review/OvlCtl (CF1: c1 81 reads \"A\", CF2: the field A:[I twice); review/OvlOnly (CF1: c1 81 reads \"A\"); review/OvlRef (CF1: c1 81 reads \"A\"); review/Ovl48 (CF1: c1 81 reads \"A\", CF2: the field A:[I twice)"
has "CF4 (round 5) refuses round 4's four class files that hold a nest attribute below 55, and no other in round 4's group" \
  "CF (the reader's rule, M5-T1-f2): a run whose class path holds any of these stops: review/NoD (CF4: NestMembers on the class at 52.0 (Table 4.7-B: 55.0)); review/NestOld (CF4: NestHost on the class at 52.0 (Table 4.7-B: 55.0)); review/NaD (CF4: NestMembers on the class at 54.0 (Table 4.7-B: 55.0)); review/NestOldB (CF4: NestHost on the class at 54.0 (Table 4.7-B: 55.0))"
[ "$(grep -c '^CF (the reader' "$out")" = 2 ] && ok "CF1 to CF4: two groups only (rounds 3 and 4) hold a class file that the reader's rules refuse" \
  || fail "CF1 to CF4: another group holds a refused class file"
# R3-N2 handled (D5's names).
for n in "NameNul:F's name a\\u0000b holds U+0000" "NameSurr:F's name a\\ud800b holds an unpaired surrogate" "NameInit:F's name <init> holds U+003C" \
    "NameQuote:F's name a b\"c holds U+0020" "NameLine:F's name a\\nb»« holds U+000A"; do
  has "R3-N2 handled: ${n%%:*} is refused at D5" "${n%%:*}: form: REFUSED at D5 (${n#*:})"
done
has "R3-N2 handled: NamePair (a supplementary character) is read" "NamePair: form: IN for N >= 1, extracted [I{1}"
# R3-N3's sentence, and version 50 (R4-N2): HotSpot verifies a version-50 class again with the inference verifier when the type
# checker fails, which loads both classes of a merge.
has "R3-N3: OldMerge (49) is refused at D4" "OldMerge: form: REFUSED at D4 (initialization throws java.lang.NoClassDefFoundError (review/MgP))"
has "R3-N3: NewMerge (52) is in, {6}" "NewMerge: form: IN for N >= 1, extracted [I{6}"
has "R4-N2: Fm50 (50, no StackMapTable): the inference verifier loads FmP (the pinned JVM's D4, the contrast)" \
  "Fm50: D4 D alone, on a fresh thread of 8 MiB, by findStaticGetter: initialization throws java.lang.NoClassDefFoundError (review/FmP); the same in a second fresh loader"
has "R5-N2 handled: Fm50 is refused at D4 for its version" "Fm50: form: REFUSED at D4 (D's class-file version is 50.0)"
has "R5-N2 handled: Fm50F (50, with its StackMapTable) is refused at D4 for its version" "Fm50F: form: REFUSED at D4 (D's class-file version is 50.0)"
has "R3-N1: D4's check finds no agent under -Xruninstrument" \
  "env: D4's check before first use (an input argument that starts -javaagent, -agentlib or -agentpath) finds no agent; other options of this JVM that load an agent or change what the platform loader gives: -Xruninstrument -Xbootclasspath/a --module-path --add-modules"
has "R3-N1: the agent that -Xruninstrument loads changes AgentD's constant to {5}" \
  "AgentD: D4 D alone, on a fresh thread of 8 MiB: extracted [I{5}; the loader was asked for java.lang.Object"
has "R3-N1: with the pinned ASM a named module of the boot layer, D links alone against the tool's own ASM" \
  "LinkAsm: D4 D alone, on a fresh thread of 8 MiB: extracted [I{1}; the loader was asked for java.lang.Object, org.objectweb.asm.ClassVisitor, org.objectweb.asm.ClassWriter"
# R3-N1 handled (D4's closed list): the plain JVMs pass, every JVM with an option off the list fails, whatever the option's source.
has "R3-N1 handled: Probe5's own JVM passes D4's check" \
  "D4's check before first use (round 4: every input argument on a closed list), in this JVM: passes (-XX:ActiveProcessorCount -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel -Xmx)"
has "R3-N1 handled: the plain env JVM passes D4's check" \
  "env: D4's check before first use (round 4: every input argument on a closed list) passes (-XX:ActiveProcessorCount -XX:+UseSerialGC -XX:-UsePerfData)"
has "R3-N1 handled: LinkAsm in a plain run is refused at D4" \
  "LinkAsm: env form (round 4): REFUSED at D4 (initialization throws java.lang.NoClassDefFoundError (org/objectweb/asm/ClassVisitor))"
has "R3-N1 handled: -Xruninstrument, -Xbootclasspath/a, --module-path and --add-modules fail D4's check" \
  "env: D4's check before first use (round 4: every input argument on a closed list) FAILS on -Xruninstrument -Xbootclasspath/a --module-path --add-modules: every method that reads a constant is a failure of the tool"
[ "$(grep -c '^AgentD: env form (round 4): a FAILURE OF THE TOOL' "$out")" = 2 ] && ok "R3-N1 handled: AgentD is a failure of the tool in both JVMs with options off the list" \
  || fail "R3-N1: AgentD is not a failure of the tool in both JVMs with options off the list"
has "R4-N3: JAVA_TOOL_OPTIONS's -Xbootclasspath/a and the options file's -Djava.system.class.loader are input arguments; -XX:VMOptionsFile is not" \
  "env: the input arguments, without values: -Xbootclasspath/a -XX:ActiveProcessorCount -XX:+UseSerialGC -XX:-UsePerfData -Djava.system.class.loader"
has "R4-N3: they fail D4's check" \
  "env: D4's check before first use (round 4: every input argument on a closed list) FAILS on -Xbootclasspath/a -Djava.system.class.loader: every method that reads a constant is a failure of the tool"
has "R4-N3: -Djava.system.class.loader runs a class of the class path before main" \
  "env: the property review.sys5 is \"ran before main\": the class that -Djava.system.class.loader names ran before main"
# F8 (round 4): D1 reads the nest attributes at every version; the pinned JVM reads them only from 55. Round 5: CF4 stops the
# three runs; the D1 and JVM lines keep the probes' power.
for p in "NestOld:NoD:52:52:NestOld:NestHost" "NestOldA:NaD:55:54:NaD:NestMembers" "NestOldB:NbD:54:55:NestOldB:NestHost"; do
  IFS=: read -r r d vr vd stop attr <<< "$p"
  v=$vr; [ "$stop" = "$d" ] && v=$vd
  has "F8: $r (the reader at $vr, D at $vd) is accessible to a nestmate by D1's words" \
    "$r: D1 getstatic review/$d.T:[I resolves to review/$d.T:[I (a class, analysed; private, accessible to a nestmate (nest host review/$d; the reader's class-file version $vr and D's $vd, and the pinned JVM reads NestHost and NestMembers only from 55))"
  has "F8 handled: $r stops the run (CF4: $attr in $stop at $v.0)" \
    "$r: form: the run STOPS before D1 (CF3: review/$stop's class file CF4: $attr on the class at $v.0 (Table 4.7-B: 55.0))"
  grep -q "^$r: JVM f() throws java.lang.IllegalAccessError" "$out" && ok "F8: $r's getstatic throws IllegalAccessError" || fail "F8: $r's getstatic does not throw IllegalAccessError"
done
# Round 6: the fifth redesign's D1 links no nestmate, so Nest55 (CF4 lets it in) is refused at D1: a cost, the JVM reads 1.
has "F8's control, round 6: Nest55 (both at 55) passes CF4 and is refused at D1 (a nestmate)" "Nest55: form: REFUSED at D1 (not linked: F is private and the reader is not D)"
has "F8's control: Nest55's getstatic returns 1" "Nest55: JVM f() returns 1"
# F9 (round 5): D1 reads the nest through a third class, the nest host, which neither L12 (the reader) nor D4 (D alone) loads; the
# pinned JVM loads it at the getstatic's access check, and when it cannot, each class is its own nest host (JVMS 5.4.4).
# Round 6: each is refused at D1 (the fifth redesign: a private field of another class); the host and JVM lines keep the power.
for k in dup both len src fin; do
  has "F9 handled: H5${k}R is refused at D1" "H5${k}R: form: REFUSED at D1 (not linked: F is private and the reader is not D)"
  grep -q "^H5${k}R: D1's nest host review/H5$k in the JVM, over the probe's classes: fails to load: " "$out" && ok "F9: the nest host H5$k does not load in the JVM" \
    || fail "F9: the nest host H5$k loads in the JVM"
  grep -q "^H5${k}R: JVM f() throws java.lang.IllegalAccessError" "$out" && ok "F9: H5${k}R's getstatic throws IllegalAccessError" || fail "F9: H5${k}R's getstatic does not throw IllegalAccessError"
done
has 'F9 handled without a malformed class file: javac'"'"'s HfOuter$A is refused at D1' 'HfOuter$A: form: REFUSED at D1 (not linked: F is private and the reader is not D)'
has 'F9 without a malformed class file: HfOuter does not load once HfBase is final' \
  'HfOuter$A: D1'"'"'s nest host review/HfOuter in the JVM, over the probe'"'"'s classes: fails to load: java.lang.IncompatibleClassChangeError (class review.HfOuter cannot inherit from final class review.HfBase)'
grep -q '^HfOuter\$A: JVM f() throws java.lang.IllegalAccessError' "$out" && ok 'F9 without a malformed class file: HfOuter$A'"'"'s getstatic throws IllegalAccessError' \
  || fail 'F9: HfOuter$A'"'"'s getstatic does not throw IllegalAccessError'
has "F9's control: H5ok loads in the JVM" "H5okR: D1's nest host review/H5ok in the JVM, over the probe's classes: loads"
has "F9's control: H5okR's getstatic returns 1" "H5okR: JVM f() returns 1"
has "F9's contrast: H5miss's superclass is on no class path (outside A, standing condition 1)" \
  "H5missR: D1's nest host review/H5miss in the JVM, over the probe's classes: fails to load: java.lang.NoClassDefFoundError (review/Gone5)"
has "(iii) holds for D: H5ddupD (the host, NestMembers twice) does not define at D4" \
  "H5ddupR: D4 D alone, on a fresh thread of 8 MiB, by findStaticGetter: initialization throws java.lang.ClassFormatError (Multiple NestMembers attributes in class file review/H5ddupD); the same in a second fresh loader"
has "(iii), round 6: H5ddupR is refused at D1 first" "H5ddupR: form: REFUSED at D1 (not linked: F is private and the reader is not D)"
has "(iii) holds for the reader: H5rdupR (NestHost twice) does not load, and L12 links it before the lift" \
  "H5rdupR: JVM f() throws java.lang.ClassFormatError (Multiple NestHost attributes in class file review/H5rdupR)"
has "CF4 by major and minor: Nest551 (55.1) passes CF4 (refused at D1 since round 6, a nestmate)" "Nest551: form: REFUSED at D1 (not linked: F is private and the reader is not D)"
has "CF4 by major and minor: Nest551's getstatic returns 1" "Nest551: JVM f() returns 1"
has "R5-N2 handled: Fm50W (50, a frame that does not type-check, nothing to load) is refused at D4 for its version" "Fm50W: form: REFUSED at D4 (D's class-file version is 50.0)"
has "R4-N2's words: the pinned JVM's D4 extracts Fm50W, {11} (the contrast)" "Fm50W: D4 D alone, on a fresh thread of 8 MiB, by findStaticGetter: [I{11}; the same in a second fresh loader"
has "R4-N2's words: the pinned JVM links Fm50W again by inference, f() returns 11" "Fm50W: JVM f() returns 11"
has "CF4 at 45.3: Old45 at 45.3 passes" "Old45 (45.3): the reader's rules pass; ASM reads g()I as 2 instructions; JVM g() returns 7"
has "CF4 at 45.3: Old45 at 45.0 stops the run, where the pinned JVM reads its Code as ASM does (cost only)" \
  "Old45 (45.0): the run stops (CF4: Code on method g()I at 45.0 (Table 4.7-B: 45.3)); ASM reads g()I as 2 instructions; JVM g() returns 7"
# Round 6 (the fifth redesign, "Loaded before the read"): D1 links the getstatic as L19 links a call. Reads that it links with a
# nest whose host the JVM cannot load: the JVM makes no nest test, and reads 1 as the form extracts.
for p in "H6self:private, the reader D itself" "H6pkgR:package-private, D in the reader's package" "H6protR:protected, D in the reader's package" "H6pubR:public"; do
  r=${p%%:*}
  has "round 6: $r is linked at D1 (F ${p#*:})" "$r: D1 link (the fifth redesign, L19's strict form): linked (F ${p#*:})"
  has "round 6: $r is in, {1}" "$r: form: IN for N >= 1, extracted [I{1}"
  has "round 6: $r's getstatic returns 1, with a nest host that does not load" "$r: JVM f() returns 1"
done
# The class that the reference names: round 5's D1 resolved through it; the fifth redesign's does not link it.
has "round 6: javac's S6R reads S6Sub.T, which JVMS 5.4.3.2 finds in S6D (round 5's D1 would let it in)" \
  "S6R: D1 getstatic review/S6Sub.T:[I resolves to review/S6D.T:[I (a class, analysed; package, accessible)"
has "round 6: S6R is refused at D1 (the reference names S6Sub)" \
  "S6R: form: REFUSED at D1 (not linked: the reference names review/S6Sub, which declares no T:[I (JVMS 5.4.3.2 finds it in review/S6D))"
has "round 6: S6R's getstatic throws IncompatibleClassChangeError (S6Sub does not load once S6D is final)" "S6R: JVM f() throws java.lang.IncompatibleClassChangeError"
# Costs (the JVMS lets them in): a reference to a subclass, and a protected field of a superclass in another package.
has "round 6 (cost): S6okR is refused at D1" \
  "S6okR: form: REFUSED at D1 (not linked: the reference names review/S6okSub, which declares no T:[I (JVMS 5.4.3.2 finds it in review/S6okD))"
has "round 6 (cost): S6okR's getstatic returns 1" "S6okR: JVM f() returns 1"
has "round 6 (cost): P6R is refused at D1" "P6R: form: REFUSED at D1 (not linked: F is protected and D is not in the reader's package)"
has "round 6 (cost): P6R's getstatic returns 1" "P6R: JVM f() returns 1"
# R5-N2 by major version: JVMS 4.10 lets a JVM fail over at 50.0 only; the pinned JVM fails over at 50.1 too.
has "round 6: Fm50W1 (50.1) is refused at D4 for its major version" "Fm50W1: form: REFUSED at D4 (D's class-file version is 50.1)"
has "round 6: the pinned JVM fails over at 50.1 as at 50.0 (f() returns 11)" "Fm50W1: JVM f() returns 11"
# The classes that the read itself makes the JVM load: for every read that D1 links, D and Object only. The recorder sees the
# third host of each F9 probe (its power).
groups=$(grep -c '^(round 6) the reads of this group' "$out")
clean=$(grep -c '^(round 6) the reads of this group that D1 links: [0-9]*; at each the JVM' "$out")
reads=$(grep '^(round 6) the reads of this group' "$out" | sed 's/.*links: \([0-9]*\);.*/\1/' | awk '{s += $1} END {print s + 0}')
if [ "$groups" -gt 0 ] && [ "$groups" = "$clean" ] && ! grep -q 'which D1 links, makes the JVM ask for' "$out"; then
  ok "round 6: at each of the $reads reads that D1 links, the JVM loads no class but D and Object"
else
  fail "round 6: a read that D1 links makes the JVM load another class"
fi
for k in ok dup both len src; do
  has "round 6 (power): H5${k}R's read asks for its host" "H5${k}R: JVM the read, which D1 does not link (the contrast), makes the JVM ask for review.H5$k"
done
has 'round 6 (power): HfOuter$A'"'"'s read asks for HfOuter and HfBase' 'HfOuter$A: JVM the read, which D1 does not link (the contrast), makes the JVM ask for review.HfOuter, review.HfBase'
# Every probe in the form whose D4 ran: the JVM's read returns where the form extracts.
bad=$(awk '/: form: IN for N >= [0-9]+, extracted /{split($0, a, ": "); inn[a[1]] = 1} /: JVM f\(\) /{split($0, a, ": "); j[a[1]] = $0}
  END {for (p in inn) if (j[p] !~ /: JVM f\(\) returns/) print p}' "$out")
[ -z "$bad" ] && ok "round 6: every probe in the form whose D4 ran has a JVM read that returns" || fail "round 6: a probe in the form whose JVM read does not return: $bad"
if [ "$deep" = 1 ]; then
  has "F1 (deep): MultiTall's JVM read runs out of memory" "MultiTall: JVM f() throws java.lang.OutOfMemoryError"
  has "L32 (deep, outside the round): the JVM throws NoSuchFieldError for Rd.g's overlong getfield" \
    "L32 (outside the round): Rd (47) holds 1 name(s) in non-canonical modified UTF-8: c1 b8 (read as \"x\"); JVM h() = g(new Fp()) throws java.lang.NoSuchFieldError"
  # main's lifter today links it (round 3); after M5-T1-f2 the run stops at Rd (CF1). Either line passes here: M5-T1-f2's tests own it.
  if grep -qxF "L32 (outside the round): the product lifter lifts review.Rd#g(Lreview/Fp;)I with the field place review.Fp.x" "$out"; then
    ok "L32 (deep, outside the round): the product lifter links it to Fp.x (main before M5-T1-f2)"
  elif grep -q '^L32 (outside the round): achates extract exits with an error: .*review[./]Rd' "$out"; then
    ok "L32 (deep, outside the round): the run stops at Rd (M5-T1-f2's CF1)"
  else
    fail "L32 (deep, outside the round): neither the field place review.Fp.x nor a stop at Rd"
  fi
fi

# The text, rounds 1 and 2 (docs/reviews/M5-T1a.md, "The text, round 1" and "The text, round 2"). tools/Text1.java is a second
# reading of the builder-trusted text (round 2: 3e5cad66), not of the design: docs/ir-spec.md L38.1 to L38.5 and 2.7 on
# AliasPair.java, Baseline.java, SharedRows.java, NullShare.java, Floats.java and generated classes (six scalars; round 2's batch
# probes), each with chosen entry sets; L38.3's list against the reading's opcodes; the codes the M5 text writes, against
# fixture-format.md 6.1 and the header parser; and naming.md's Consts.lean forms with its read names, which lake elaborates here
# against lean/'s AchatesExec (Consts1ctl.lean, the same file with the field-read table's conversions, is the control). Its own
# pin: expected/text1.txt. A finding is a "check FAIL" line, or Consts1.lean that does not elaborate.
command -v lake > /dev/null || { echo "M5-T1a review: FAIL lake is not on PATH" >&2; exit 1; }
text="$tmp/text1.txt"; mkdir -p "$tmp/lean1"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls1" "$here/tools/Text1.java" > "$tmp/javac1.txt" 2>&1 \
  || { echo "M5-T1a review: FAIL tools/Text1.java does not compile:" >&2; cat "$tmp/javac1.txt" >&2; exit 1; }
java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx256m -cp "$tmp/cls1:$cp" review.Text1 "$here" "$root" "$tmp/lean1" > "$text" 2>&1 \
  || { cat "$text"; fail "tools/Text1.java exits with an error"; }
while IFS= read -r line; do
  case "$line" in
    "check ok   "*) ok "the text: ${line#check ok   }" ;;
    "check FAIL "*) fail "the text: ${line#check FAIL }" ;;
  esac
done < "$text"
( cd "$root/lean" && lake build AchatesExec ) > "$tmp/lake1.txt" 2>&1 || { cat "$tmp/lake1.txt" >&2; fail "lake build AchatesExec"; }
for k in Consts1ctl Consts1; do
  if [ -f "$tmp/lean1/$k.lean" ] && ( cd "$root/lean" && lake env lean -M 3500 "$tmp/lean1/$k.lean" ) > "$tmp/$k.out" 2>&1; then
    echo "lean: $k.lean elaborates" >> "$text"
  else
    echo "lean: $k.lean does not elaborate: $(sed "s|$tmp/lean1/||" "$tmp/$k.out" 2>/dev/null | grep -o 'error.*' | sort -u | tr '\n' ' ')" >> "$text"
  fi
done
has1() { grep -qxF -- "$2" "$text" && ok "$1" || fail "$1: $(grep -F "lean: ${3}.lean" "$text")"; }
has1 "the text (T3 power): naming.md's Consts.lean forms elaborate with the field-read table's conversions (Java.ofByte, ofShort, ofChar)" \
  "lean: Consts1ctl.lean elaborates" Consts1ctl
has1 "the text (T3): naming.md's Consts.lean forms elaborate with its own read names" "lean: Consts1.lean elaborates" Consts1
pin1="$here/expected/text1.txt"
if [ "$update" = 1 ]; then cp "$text" "$pin1"; echo "wrote $pin1 ($(wc -l < "$pin1") lines)"; fi
if diff "$pin1" "$text" > "$tmp/diff1.txt"; then ok "the text: tools/Text1.java's output equals expected/text1.txt ($(wc -l < "$pin1") lines)"
else head -40 "$tmp/diff1.txt"; fail "the text: tools/Text1.java's output differs from expected/text1.txt (above: < pin, > now)"; fi

want=165; [ "$deep" = 1 ] && want=168
if [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M5-T1a review: ok ($oks checks)"; exit 0; fi
echo "M5-T1a review: FAILED ($fails FAIL, $oks ok of $want)"; exit 1
