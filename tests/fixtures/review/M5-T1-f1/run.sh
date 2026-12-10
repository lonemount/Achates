#!/usr/bin/env bash
# Reviewer probes for M5-T1-f1, step 0, rounds 2 and 3: the architect's redesign G0 to G7 (plan/M5-tasks.md, "M5-T1-f1"; decision
# "M5-T1-f1, the redesign"), before any code (docs/reviews/M5-T1-f1.md, "Step 0, round 2"), and G6 as the person's code changed it
# (decision "M5-T1-f1, the person's code for version 50", plan change 4; "Step 0, round 3"). Round 1's set (7b51174c) attacked M5-S2's
# G1 to G6; this one models the redesign, so most of the pin's lines moved (round 1's record says which). Round 3 moved the G6 lines
# (the JVM's choice, a fourth outcome of Link(T): VERIFIER_CHOICE by step 1's class row for L12, at the instruction for L31 and L32)
# and added V(T) against HotSpot's own log of the classes it verifies, the order, and programs run on both JVM choices at 50.
# Step 2 (the reviewer step on the diff, round 1) adds tools/Form1f1.java: finding F1, Link(T)'s form when T's class-path hierarchy
# declares getClass()Ljava/lang/Class; (docs/reviews/M5-T1-f1.md, "Reviewer step 2, round 1"); its pin is expected/form.txt.
# Round 2 (after step 2a's repair, decision "M5-T1-f1, G5's form by class": findStatic(c, "achates;link", ()V)) adds the new form's
# line to each of Form1f1's blocks, and tools/Form2f1.java: the new form against the JVM on targets of its own (the name at every
# class-file version and in every member form, supertypes that fail to load or link, classes of the image through publicLookup,
# initializers, legal names and the tool's own names) and G0's fourth check on this JVM (docs/reviews/M5-T1-f1.md, "Reviewer step 2,
# round 2"); its pin is expected/form2.txt. --deep reruns both under the options of L38.4's list, and plants the product's link
# (tools/Plant2f1.java: a legal name, a legal name unchecked, one reading of the answers) for the checks' power.
# Usage, from anywhere:
#   tests/fixtures/review/M5-T1-f1/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the gate part's output equals expected/probes.txt, step 2's equals expected/form.txt and expected/form2.txt, and each
# check below holds; --update rewrites the three pins (read their diffs).
#
# The property (the design's first paragraph and step 0's question): what a link decides is a function of the name of its target, of
# the bytes of the run's class path as the reader read them, and of the pinned JDK; never of the lifter's depth, of what its JIT has
# compiled, of the run's other checks or their order, of the host's memory or speed, or of the options of the tool's JVM; and no
# link verifies a class whose verification the JVMS leaves to the JVM (major version 50).
#
# tools/Probe1f1.java reads each check three ways: "design" (G0 to G7 as written, modelled: Link(T) in a fresh loader per link, memoized
# by T; the loader answers a name from the name, the class path and the image (World.jdkClass's reading), supertypes first, a cycle a
# ClassCircularityError; a fresh thread of 8 MiB; W, the sum of P over the classes the loader defines, at most W_L = 65,536; the outcome
# by G5's kinds; no link over a class of major 50, decided first; G0's measurement, the file's own canary and L38.4's closed list;
# L12 at the class), "main"
# (the product's achates.lift.JvmVerifier, World and Lifter from the CLI's install, by reflection), and "JVM" (a plain loader, and for
# the names of G2 a child JVM whose application loader holds the class path). The JVMs, one at a time:
#   1. the gate part: G1 (runs in every order and subset, the memo; L12 at the class on methods whose descriptors differ), G2 (names the
#      image has, a module's package, java/ names, cycles), G6 (version 50 in every role; round 3: V(T) against a child JVM's
#      -Xlog:class+init lines for 22 shapes, five of them the order, and 14 programs whose entry the pinned JVM and a JVM that does not
#      fail over at 50.0 run, with the design's verdicts by section 7's rows, the class row and 7.1), G4 (each shape of the note at the bound and
#      one step past it, with its time), G5 (the kinds at the top of the link's thread), G7 (field resolution's order on five shapes and
#      60 random hierarchies, World.lookup on main against the loop and the JVM), F2 (the 6,000-class walk), the carry between classes;
#   2. and 3. the chains under -Xint and under -Xbatch (G1 to G7 under both JIT modes, the caller 0 and 1,000 frames deep; main's
#      exposure for contrast). -Xbatch is outside L38.4's list, so that JVM's lines read G1 to G7 alone (the header says so);
#   4. G5 under -Xint: overflows landed inside a check, and what they come out as;
#   5. onwards, G0: one JVM per form of the tool JVM's options (plain; -Xbootclasspath/a; an agent through JAVA_TOOL_OPTIONS,
#      tools/Agent1f1.java; _JAVA_OPTIONS; JDK_JAVA_OPTIONS; @argfile; -XX:VMOptionsFile; -XX:Flags; --add-exports; --patch-module;
#      -agentlib:jdwp; -Xrunjdwp; --add-modules; --enable-preview), each read under the design and with G1 to G7 alone; since step
#      1a4 also the harness channels of decision "M5-T1-f1, the tool JVM's arguments" (an ACHATES_ variable, a program argument,
#      JAVA_TOOL_OPTIONS holding an option of the list), -D names outside the list and the source-file launcher; in each, a class at 50.
# Since step 1a4 the "main" lines read the product of step 1 (G0 to G7 implemented), and the checks expect what the text says of it.
# --deep adds the native-recursion margin of the deepest chains W_L allows (child JVMs that die by SIGSEGV on a thread too small, note
# N2), main's road to that crash (--crash) and F2's JIT dependence (World over 4,000 superclasses on 1 MiB), both closed since step 1
# (L12's bound on W, the iterative field walk), and two cost shapes.
#
# None of the files carries the fixture marker: nothing here is a program with a verdict of the product; M5-T1-f1's builder-trusted step
# turns the probes into module tests. No golden, no product code: the CLI's install gives ASM and the lifter. About 50 CPU s.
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
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in java javac jar; do command -v "$t" > /dev/null || { echo "M5-T1-f1 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T1-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in lift ir asm asm-tree; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T1-f1 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData)

javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Probe1f1.java" "$here/tools/Form1f1.java" "$here/tools/Form2f1.java" "$here/tools/Plant2f1.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T1-f1 review: FAIL a tool of tools/ does not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -d "$tmp/agent" "$here/tools/Agent1f1.java" > "$tmp/javac-agent.txt" 2>&1 \
  || { echo "M5-T1-f1 review: FAIL tools/Agent1f1.java does not compile:" >&2; cat "$tmp/javac-agent.txt" >&2; exit 1; }
printf 'Premain-Class: review.Agent1f1\n' > "$tmp/agent-manifest.txt"
jar --create --file "$tmp/agent1f1.jar" --manifest "$tmp/agent-manifest.txt" -C "$tmp/agent" review || { echo "M5-T1-f1 review: FAIL jar" >&2; exit 1; }

out="$tmp/probes.txt"
run() { local what="$1"; shift; java "${jvm[@]}" "$@" >> "$out" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "$what exits with an error"; }; }
: > "$out"
run "the gate part" -Xmx1g -cp "$tmp/cls:$cp" review.Probe1f1
run "the chains under -Xint" -Xmx1g -Xint -cp "$tmp/cls:$cp" review.Probe1f1 --modes -Xint
run "the chains under -Xbatch" -Xmx1g -Xbatch -cp "$tmp/cls:$cp" review.Probe1f1 --modes -Xbatch
run "G5 under -Xint" -Xint -cp "$tmp/cls:$cp" review.Probe1f1 --g5
# G0: BadI's own bytes go to a directory for -Xbootclasspath/a, a well-formed BadI to the agent, and java/util/Added to a patch directory.
# The JVM's "Picked up" lines and warnings (stderr) are dropped. The option files hold one form each.
o="$tmp/opt"
java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Probe1f1 --write-opt "$o" || fail "writing G0's classes"
printf -- '-javaagent:%s=%s\n' "$tmp/agent1f1.jar" "$o/bcp-good/BadI.class" > "$o/argfile.txt"
printf -- '-Xbootclasspath/a:%s\n' "$o/bcp" > "$o/vmoptions.txt"
printf '+UseSerialGC\n' > "$o/flags.txt"
g0() { local tag="$1"; shift; run "G0 ($tag)" "$@" -cp "$tmp/cls:$cp" review.Probe1f1 --g0 "$tag" "$o"; }
g0 plain
g0 -Xbootclasspath/a -Xbootclasspath/a:"$o/bcp"
JAVA_TOOL_OPTIONS="-javaagent:$tmp/agent1f1.jar=$o/bcp-good/BadI.class" g0 JAVA_TOOL_OPTIONS
_JAVA_OPTIONS="-Xbootclasspath/a:$o/bcp" g0 _JAVA_OPTIONS
JDK_JAVA_OPTIONS="-Xverify:none" g0 JDK_JAVA_OPTIONS
g0 @argfile @"$o/argfile.txt"
g0 -XX:VMOptionsFile -XX:VMOptionsFile="$o/vmoptions.txt"
g0 -XX:Flags -XX:Flags="$o/flags.txt"
g0 --add-exports --add-exports java.base/sun.security.util=ALL-UNNAMED
g0 --patch-module --patch-module java.base="$o/patch"
g0 -agentlib:jdwp -agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=127.0.0.1:0,quiet=y
g0 -Xrunjdwp -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=127.0.0.1:0,quiet=y
g0 --add-modules --add-modules jdk.incubator.vector
g0 --enable-preview --enable-preview
# Step 1a4: the channels of decision "M5-T1-f1, the tool JVM's arguments", item 2, as L38.4 now words them. A harness passes its own
# setting by a program argument after the main class, an ACHATES_ variable or a file, none of them a JVM argument; the three option
# variables supply JVM arguments, judged by the list (an option of the list passes, as on the command line); a -D outside the list
# fails it (deepTest's old property, M4-T2a's old fuzz setting); a JVM that lifts is not started by the source-file launcher, which
# adds --add-modules=ALL-DEFAULT.
ACHATES_REVIEW_SETTING="$o/record" g0 ACHATES_variable
run "G0 (program argument)" -cp "$tmp/cls:$cp" review.Probe1f1 --g0 "program argument" "$o" -Dachates.deep.record="$o/record" -javaagent:"$tmp/agent1f1.jar" --add-modules=ALL-DEFAULT
JAVA_TOOL_OPTIONS="-Xss2m" g0 "JAVA_TOOL_OPTIONS, an option of the list"
g0 -Dachates.deep.record -Dachates.deep.record="$o/record"
g0 -Dfuzz -Dfuzz=3
run "G0 (source launcher)" -cp "$cp" "$here/tools/Probe1f1.java" --g0 "source launcher" "$o"

# Step 2 (the diff), finding F1: Link(T)'s form against the JVM when T's class-path hierarchy declares getClass()Ljava/lang/Class;
# (tools/Form1f1.java, one JVM, about 1 CPU s). Its own output and pin: every line but main's (those that begin "  main" and the last).
form="$tmp/form.txt"
java "${jvm[@]}" -Xmx512m -cp "$tmp/cls:$cp" review.Form1f1 > "$form" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "step 2 (tools/Form1f1.java) exits with an error"; }
grep -v -e '^  main' -e '^F1: ' "$form" > "$tmp/form-pinned.txt"
# Round 2 (tools/Form2f1.java, one JVM, under 1 CPU s): every line is pinned.
form2="$tmp/form2.txt"
java "${jvm[@]}" -Xmx512m -cp "$tmp/cls:$cp" review.Form2f1 > "$form2" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 2 (tools/Form2f1.java) exits with an error"; }

pin="$here/expected/probes.txt"
fpin="$here/expected/form.txt"
f2pin="$here/expected/form2.txt"
if [ "$update" = 1 ]; then
  [ "$deep" = 0 ] || { echo "M5-T1-f1 review: --update writes the gate part's pin: run it without --deep" >&2; exit 1; }
  mkdir -p "$here/expected"; cp "$out" "$pin"; echo "wrote $pin ($(wc -l < "$pin") lines)"
  cp "$tmp/form-pinned.txt" "$fpin"; echo "wrote $fpin ($(wc -l < "$fpin") lines)"
  cp "$form2" "$f2pin"; echo "wrote $f2pin ($(wc -l < "$f2pin") lines)"
fi
cat "$form"
if diff "$fpin" "$tmp/form-pinned.txt" > "$tmp/fdiff.txt"; then ok "step 2: the JVM's and the text's lines equal expected/form.txt ($(wc -l < "$fpin") lines)"
else head -40 "$tmp/fdiff.txt"; fail "step 2: the JVM's or the text's lines differ from expected/form.txt (above: < pin, > now)"; fi
# F1: on each of the first nine shapes the JVM links T (the pin holds its lines), so L31, L32 and L12 must find T linked: every entry
# lifted, as the controls Plain and OwnPi are. The product reads findVirtual(c, "getClass")'s failure to resolve the declaration in
# T's hierarchy (an IncompatibleClassChangeError or an IllegalAccessError, after HotSpot has linked T) as the JVM's "no". The last two
# controls do not verify: the JVM does not link them, the text's records are UNSUPPORTED_INSN and the tool's, and main agrees (F1
# runs one way; a repair keeps these).
for t in Own OwnPriv SubPs SubPi SubProt q.SubPkg Ifc Plain OwnPi OwnBad OwnPiBad; do
  grep -qxF "  main against the text, s2.$t: agrees" "$form" \
    && ok "F1: s2.$t: main's L31, L32 and L12 give the text's records (the JVM links it, or for the two controls does not)" \
    || fail "F1: s2.$t: main's records are not the text's (its block above: the JVM's line, the form, main, the text)"
done
# Round 2: the form since step 2a on F1's shapes. The JVM links the nine sound shapes and the new form says linked (a NoSuchMethodException
# over the lookup's NoSuchMethodError); the two controls do not verify and it says not linked (an IllegalAccessException over the
# VerifyError). No declaration of getClass decides it.
for t in Own OwnPriv SubPs SubPi SubProt q.SubPkg Ifc Plain OwnPi; do
  grep -A3 -xF -- "$(grep -m1 "^s2\.$t (" "$form")" "$form" | grep -qxF "  JVM, the form since step 2a: ends with NoSuchMethodException over NoSuchMethodError (read by G5 as linked)" \
    && ok "round 2: s2.$t: the new form says linked, as the JVM links it" || fail "round 2: s2.$t: the new form does not say linked"
done
for t in OwnBad OwnPiBad; do
  grep -A3 -xF -- "$(grep -m1 "^s2\.$t (" "$form")" "$form" | grep -qxF "  JVM, the form since step 2a: ends with IllegalAccessException over VerifyError (read by G5 as not linked)" \
    && ok "round 2: s2.$t: the new form says not linked over the VerifyError, as the JVM does not link it" || fail "round 2: s2.$t: the new form does not say not linked"
done
cat "$form2"
if diff "$f2pin" "$form2" > "$tmp/f2diff.txt"; then ok "round 2: tools/Form2f1.java's lines equal expected/form2.txt ($(wc -l < "$f2pin") lines)"
else head -40 "$tmp/f2diff.txt"; fail "round 2: tools/Form2f1.java's lines differ from expected/form2.txt (above: < pin, > now)"; fi
grep -qxF "G0 on this JVM: problem() = null; measureLinkName() = null" "$form2" \
  && ok "round 2: G0's four checks pass on this JVM, the fourth (measureLinkName) among them" || fail "round 2: G0 fails on this JVM"
# Each target: main's Link(T) is the text's outcome, and the JVM's (linked where it links T, not linked where it cannot load or link
# it); the tool's only for the reader's CF1 and the lookup's own access check on a class of the image; no initializer runs.
n2=0
while IFS= read -r line; do
  n2=$((n2 + 1)); t="${line#  main against the text and the JVM, }"; t="${t%: *}"
  [ "${line##*: }" = agrees ] && ok "round 2: $t: main's Link(T) is the text's outcome and the JVM's" || fail "round 2: $t: main's Link(T) disagrees (its block above)"
done < <(grep '^  main against the text and the JVM, ' "$form2")
[ "$n2" -ge 48 ] && ok "round 2: $n2 targets read" || fail "round 2: only $n2 targets read (48 expected)"
grep -qxF "  main before and after, r2.AsgSpecies: the same (a function of the name)" "$form2" \
  && ok "round 2: a class the JVM generates at run time (a species of java.lang.invoke): main's Link(T) is the same before and after the JVM makes it" \
  || fail "round 2: main's Link(r2.AsgSpecies) moved with the JVM's state"
[ "$(grep -c "ClassFormatError naming achates;link$" "$form2")" = 36 ] && grep -qx "Round 2: 0 of $n2 targets disagree; 0 forbidden declarations defined" "$form2" \
  && ok "round 2: G0's premise at every version 45.3 to 65: each of 36 declarations of achates;link (method, instance method, field) is a ClassFormatError naming it" \
  || fail "round 2: a declaration of achates;link was defined, or failed otherwise"
if diff "$pin" "$out" > "$tmp/diff.txt"; then ok "the probes' output equals expected/probes.txt ($(wc -l < "$pin") lines)"
else head -40 "$tmp/diff.txt"; fail "the probes' output differs from expected/probes.txt (above: < pin, > now)"; fi

# Each probe, as the lines of the output that show it (README.md says why each is one), and the lines that show the probes' power.
has() { grep -qxF -- "$2" "$out" && ok "$1" || fail "$1: no line '$2'"; }
# G1: one verdict per method in every order and subset, with and without the memo; the contrast (one loader per class) depends on the run.
for c in Two Share Tall; do
  has "G1: $c has one verdict per method in every order and subset, with and without the memo" \
    "$c in every order and subset ({a}, {b}, {a, b}, {b, a}), with and without the memo: one verdict per method: $c#a()V lifted; $c#b()V lifted; the memo made $([ $c = Tall ] && echo 2 || echo 3) links for $([ $c = Tall ] && echo 9 || echo 12) asks"
done
has "power: one loader per lifted class with W would refuse Two#b()V in {a, b}" \
  "Two run {a, b} under M5-S2's loader per lifted class with W (the contrast): Two#a()V lifted; Two#b()V refused UNSUPPORTED_INSN:new (X2: past W_L, T's own load)"
has "power: one loader per lifted class with W would stop the tool on Tall#b()V alone" \
  "Tall run {b} under the contrast: Tall#b()V: a failure of the tool (L12: past W_L, T's own load), the run stops"
has "G1: L12 links the class: one Link(Desc) for four methods" "Desc as C (L12): design: links (one Link(Desc), the same for m1 to m4; the loader defined [Desc])"
# Since step 1, main's L12 is Link(C) (L12: "no method of T is resolved by name or descriptor"): its descriptor's classes are not loaded.
has "G1: main's L12 of Desc#m2 links the class, whatever its descriptor names (Missing), and Desc.m2(null) runs" \
  "Desc#m2(Lreview/f1/Missing;)I: main's L12 (the class row, then require): links; JVM: Call.c2() = Desc.m2(null): returns 1"
has "G1: main's L12 of Desc#m3 links the class, whatever its descriptor names (SubFinal), and Desc.m3(null) runs" \
  "Desc#m3(Lreview/f1/SubFinal;)I: main's L12 (the class row, then require): links; JVM: Call.c3() = Desc.m3(null): returns 1"
# G2: names.
has "G2: a class-path name the image has (a platform module) is the image's as a target, and L12 fails by name" \
  "javax/xml/parsers/FactoryConfigurationError (the image has the name: yes): design: as a target (L31, L32) links, the loader defined []; as C (L12) the tool's (L12: the image has C's name, the program runs the image's class); main: L31 links, L12 a failure of the tool (LiftFailure); the program's JVM, new javax/xml/parsers/FactoryConfigurationError(): returns 1"
has "G2: a class-path name the image has (a module of the application loader) is the image's too" \
  "com/sun/tools/javac/Main (the image has the name: yes): design: as a target (L31, L32) links, the loader defined []; as C (L12) the tool's (L12: the image has C's name, the program runs the image's class); main: L31 links, L12 a failure of the tool (LiftFailure); the program's JVM, new com/sun/tools/javac/Main(): returns 1"
has "G2: a name of a module outside the boot layer is the class path's, as in the program's JVM" \
  "jdk/incubator/vector/IntVector (the image has the name: no): design: as a target (L31, L32) links, the loader defined [jdk/incubator/vector/IntVector]; as C (L12) links; main: L31 links, L12 links; the program's JVM, new jdk/incubator/vector/IntVector(): returns 1"
has "N1: a class-path class in a package a module owns links in the design and the program's JVM cannot load it (standing condition 1)" \
  "javax/xml/parsers/Mine (the image has the name: no): design: as a target (L31, L32) links, the loader defined [javax/xml/parsers/Mine]; as C (L12) links; main: L31 links, L12 links; the program's JVM, new javax/xml/parsers/Mine(): throws java.lang.NoClassDefFoundError"
has "G2: a java/ name of the class path is not found" \
  "java/lang/Mine2 (the image has the name: no): design: as a target (L31, L32) not linked (T's own load: ClassNotFoundException), the loader defined []; as C (L12) not linked (T's own load: ClassNotFoundException); main: L31 refused (loadable is false), L12 a failure of the tool (ClassNotFoundException); the program's JVM, new java/lang/Mine2(): throws java.lang.NoClassDefFoundError"
# G6, as the person's code changed it (round 3): the JVM's choice is a fourth outcome, decided first; L12's is step 1's class row.
# Since step 1 main reads it too: step 1's class row (JvmVerifier.verifierChoice) before require, and L31's and L32's rows (Link(T)'s
# outcome) before loadable, as Refusal does.
for v in "Fm50 as C (L12): design: refused VERIFIER_CHOICE, no at, by step 1's class row (V(T) holds Fm50 50.0); L12's own link is not asked; main: refused VERIFIER_CHOICE, no at, by step 1's class row; JVM: links" \
    "Fm50W1 as C (L12): design: refused VERIFIER_CHOICE, no at, by step 1's class row (V(T) holds Fm50W1 50.1); L12's own link is not asked; main: refused VERIFIER_CHOICE, no at, by step 1's class row; JVM: links" \
    "Far50 (supertypes Sup50 65.0, Fm50 50.0) as C (L12): design: refused VERIFIER_CHOICE, no at, by step 1's class row (V(T) holds Fm50 50.0); L12's own link is not asked; main: refused VERIFIER_CHOICE, no at, by step 1's class row; JVM: links" \
    "Ifc50 (supertypes Fm50I 50.0) as C (L12): design: refused VERIFIER_CHOICE, no at, by step 1's class row (V(T) holds Fm50I 50.0); L12's own link is not asked; main: refused VERIFIER_CHOICE, no at, by step 1's class row; JVM: links" \
    "Ifc51 (supertypes Fm51I 51.0) as C (L12): design: not linked (VerifyError); main: a failure of the tool (VerifyError); JVM: VerifyError" \
    "Fm50W1 as the target of new or of a field (L31, L32): design: VERIFIER_CHOICE at the instruction (V(T) holds Fm50W1 50.1); main: VERIFIER_CHOICE at the instruction; JVM: links" \
    "Asg50 as C (L12), g(Sub50) returns an Fm50: design: links; the link's loader defined [Asg50, Fm50, Sub50]"; do
  has "G6 holds: ${v%%:*}" "$v"
done
# Round 3: V(T) against the classes HotSpot verifies when it links T (its -Xlog:class+init lines, a child JVM).
for n in T50.0 T50.1 T50.65535 T49 T51 T50ok Super50 Far50 Ifc50 IfcIfc50 SuperIfc50 Diamond50 Asg50 Catch50 Named50 Image50 OrdBad OrdBad50; do
  grep -q "^V(T) for $n (.*; V(T) is what HotSpot verified$" "$out" \
    && ok "round 3: V(T) for $n is the set of classes HotSpot verifies when it links T" || fail "round 3: V(T) for $n differs from what HotSpot verified"
done
has "round 3: every minor of 50 fails over in HotSpot, and is the JVM's choice" \
  "V(T) for T50.65535 (T at 50.65535, a frame that type checking rejects): V(T) = [T 50.65535]; design: the JVM's choice (V(T) holds v/T50_65535/T 50.65535); HotSpot: links, verified [T], failed over [T]; V(T) is what HotSpot verified"
has "round 3: an interface's superinterface at 50 is linked and verified (failed over) when T links" \
  "V(T) for IfcIfc50 (T implements J at 65, J extends I at 50 (an interface's superinterface)): V(T) = [I 50.0, J 65.0, T 65.0]; design: the JVM's choice (V(T) holds v/IfcIfc50/I 50.0); HotSpot: links, verified [I, J, T], failed over [I]; V(T) is what HotSpot verified"
has "round 3: a class at 50 that the verifier only loads is not verified, and not in V(T)" \
  "V(T) for Asg50 (T's g(Sub) returns an F: the verifier loads Sub at 65 and its superclass F at 50): V(T) = [T 65.0]; design: links; HotSpot: links, verified [T], failed over []; V(T) is what HotSpot verified"
has "round 3: a class at 50 that only a handler's catch type names is not verified" \
  "V(T) for Catch50 (T's handler catches X at 50 (the verifier loads X to check it is a Throwable)): V(T) = [T 65.0]; design: links; HotSpot: links, verified [T], failed over []; V(T) is what HotSpot verified"
# The order: the JVM's choice is decided first, from the class files; HotSpot ends such a link with another answer, or verifies the class at 50.
for v in "OrdMissing:NoClassDefFoundError, verified []" "OrdCycle:ClassCircularityError, verified []" "OrdWide:links, verified 362 classes" "OrdBad:VerifyError, verified [I, T]" "OrdBad50:VerifyError, verified [T]"; do
  n="${v%%:*}"; j="${v#*:}"
  grep "^V(T) for $n (" "$out" | grep -qF -e "design: the JVM's choice (V(T) holds v/$n/I 50.0); HotSpot: $j, " -e "design: the JVM's choice (V(T) holds v/$n/T 50.0); HotSpot: $j, " \
    && ok "round 3, the order: $n is the JVM's choice whatever else the link would answer (HotSpot: $j)" || fail "round 3, the order: $n"
done
# Step 1's class row, L31, L32 and D4 against the two JVM choices at 50 (the pinned JVM, and each class at 50 read at 51.0).
has "round 3: of the programs that the two choices run differently, the design refuses every entry but the one whose difference is an initializer's (clinit_ok)" \
  "Programs that the two choices at 50 run differently: 9; the design refuses the entry of 8; it lifts 1 where the difference is in an initializer (clinit_ok), and 0 otherwise"
for p in "new" "static call" "subclass" "virtual" "cycle" "interface's superinterface"; do
  grep -q "^Program $p (.*; Use.m() on the pinned JVM returns [0-9]*, on a JVM that does not fail over throws VerifyError: the choices differ, and the design refuses m$" "$out" \
    && ok "round 3: program '$p': the other choice rejects it, and the design refuses it" || fail "round 3: program '$p'"
done
# Step 1a4: main (step 1) gives each method of these programs the design's record (tools/programs.py; on the step-0 pin, 19 of 30 differ).
PYTHONDONTWRITEBYTECODE=1 python3 "$here/tools/programs.py" "$out" > "$tmp/programs.txt" 2>&1
grep -q "^methods 30, main differs from the design on 0$" "$tmp/programs.txt" \
  && ok "round 3 programs: main gives every method the design's record ($(tail -1 "$tmp/programs.txt"))" \
  || { cat "$tmp/programs.txt"; fail "round 3 programs: main differs from the design"; }
has "round 3: D4's code at the getstatic (main: VERIFIER_CHOICE since step 1)" \
  "Program constant (m() returns D.T[0], D at 50): r/Use6#m()I: design refused VERIFIER_CHOICE at getstatic, main refused VERIFIER_CHOICE; Use.m() on the pinned JVM returns 7, on a JVM that does not fail over throws VerifyError: the choices differ, and the design refuses m"
has "round 3: N1, an initializer the activation runs links a class at 50 (clinit_ok carries it)" \
  "Program initializer (m() calls C9.k(), C9's <clinit> makes an X): r/Use9#m()I: design lifted, main lifted; Use.m() on the pinned JVM returns 1, on a JVM that does not fail over throws VerifyError in r/C9.<clinit>: the choices differ in an initializer the activation runs, and the design lifts m (clinit_ok)"
has "round 3: a run goes on past a method of a class at 50, and its other methods are judged as without it" \
  "Program the run goes on (the run's entries are X#f()I and Use10#m()I): r/X#f()I: design refused VERIFIER_CHOICE, main refused VERIFIER_CHOICE; r/Use10#m()I: design lifted, main lifted; Use.m() on the pinned JVM returns 1, on a JVM that does not fail over returns 1"
has "round 3: a new of an abstract class at 50 keeps its row (no link is asked)" \
  "Program new abstract (m() runs new Abs, Abs abstract at 50): r/Use11#m()I: design refused UNSUPPORTED_INSN:new, main refused UNSUPPORTED_INSN:new; Use.m() on the pinned JVM throws InstantiationError, on a JVM that does not fail over throws InstantiationError"
has "round 3: L32 refuses a getfield whose owner is at 50 where neither choice links it (cautious, as the code says)" \
  "Program getfield (m() calls g(null), and g reads x.f when x is not null): r/Use2#m()I: design refused UNKNOWN_EXTERNAL:review.f1.r.Use2#g(Lreview/f1/r/X;)I, main refused UNKNOWN_EXTERNAL:review.f1.r.Use2#g(Lreview/f1/r/X;)I; Use.m() on the pinned JVM returns 0, on a JVM that does not fail over returns 0"
# G4: the bound, at and one step past it, on each shape.
has "G4: a chain of 360 classes (W 65,340) links" "superclass chain, 360 classes (360 classes, P(T) 361, W 65340): design: links; CPU under 5 s"
has "G4: a chain of 361 classes (W 65,702) is past W_L" \
  "superclass chain, 361 classes (361 classes, P(T) 362, W 65702): design: not linked (past W_L, T's own load), after defining 360 classes; CPU under 5 s"
has "G4: W = 65,536 exactly links" "360 classes and 49 marker interfaces (the edge) (409 classes, P(T) 459, W 65536): design: links; CPU under 5 s"
has "G4: W = 65,540 is past W_L" \
  "360 classes and 50 marker interfaces (410 classes, P(T) 461, W 65540): design: not linked (past W_L, T's own load), after defining 409 classes; CPU under 5 s"
has "G4: an interface chain of 254 (W 65,280) links" "interface chain of 254 (255 classes, P(T) 510, W 65280): design: links; CPU under 5 s"
has "G4: an interface chain of 255 (W 65,792) is past W_L" \
  "interface chain of 255 (256 classes, P(T) 512, W 65792): design: not linked (past W_L, T's own load), after defining 255 classes; CPU under 5 s"
has "G4: the ladder n = 11 (W 49,094) links" "diamond ladder, n = 11 (25 classes, P(T) 16382, W 49094): design: links; CPU under 5 s"
has "G4: the ladder n = 12 (W 98,242) is past W_L" \
  "diamond ladder, n = 12 (27 classes, P(T) 32766, W 98242): design: not linked (past W_L, T's own load), after defining 26 classes; CPU under 5 s"
has "G4: every interface extending all earlier ones, n = 14 (W 65,534) links" \
  "every interface extends all earlier ones, n = 14 (15 classes, P(T) 32768, W 65534): design: links; CPU under 5 s"
has "G4: the same at n = 15 (W 131,070) is past W_L" \
  "every interface extends all earlier ones, n = 15 (16 classes, P(T) 65536, W 131070): design: not linked (past W_L, T's own load), after defining 15 classes; CPU under 5 s"
has "G4: the ladder n = 11 with 1,000 abstract methods (the note's worst shape) links under 5 s" \
  "diamond ladder, n = 11, 1,000 abstract methods in A0 (25 classes, P(T) 16382, W 49094): design: links; CPU under 5 s"
has "N3: the chain of 360 classes with 50 distinct methods each links under 5 s (the vtable's work grows faster than the note's shapes)" \
  "superclass chain, 360 classes, 50 distinct methods each (the vtable's work; --deep has 200) (360 classes, P(T) 361, W 65340): design: links; CPU under 5 s"
# G2: cycles.
has "G2: a superclass cycle fails before any class of it is defined" \
  "OnCycA as a target (L31, L32): design: not linked (ClassCircularityError), the loader defined []; main: refused (loadable is false); JVM: ClassCircularityError"
has "G2: a cycle of 1,000 classes fails before any class of it is defined" \
  "OnCycL as a target (L31, L32): design: not linked (ClassCircularityError), the loader defined []; main: refused (loadable is false); JVM: ClassCircularityError"
has "G2: a cycle that only the verifier reaches fails the link" \
  "AsgCyc as C (L12), g(OnCycA) returns a BaseC (the verifier loads OnCycA): design: not linked (ClassCircularityError), the loader defined [AsgCyc, BaseC]; JVM: ClassCircularityError"
# G5: the kinds. F5: at the top of the thread, a VerifyError is an IllegalAccessException (MethodHandles' resolution wraps it).
has "F5: a class that does not verify ends the link's thread with an IllegalAccessException over the VerifyError; G5 as written reads it as the tool's" \
  "BadV (a method that does not verify): design (the cause of MethodHandles' exception read): not linked (VerifyError); at the top of the thread: IllegalAccessException, over VerifyError; G5 read at the top of the thread, as written: the tool's; JVM: VerifyError"
has "F5: so does an interface whose default method does not verify" \
  "BadIfc (an interface whose default method does not verify): design (the cause of MethodHandles' exception read): not linked (VerifyError); at the top of the thread: IllegalAccessException, over VerifyError; G5 read at the top of the thread, as written: the tool's; JVM: VerifyError"
has "F5: and the verifier's load past W_L (a NoClassDefFoundError under the IllegalAccessException)" \
  "AsgBig as C, g(SubBig) returns a BaseB (the verifier's load of SubBig is past W_L): design (the cause of MethodHandles' exception read): not linked (past W_L, NoClassDefFoundError); at the top of the thread: IllegalAccessException, over NoClassDefFoundError; G5 read at the top of the thread, as written: the tool's; JVM: links"
has "G5: the kinds at the top of the thread" \
  "the kinds at the top of the thread over these targets: [ClassCircularityError, ClassFormatError, ClassNotFoundException, IllegalAccessError, IllegalAccessException over NoClassDefFoundError, IllegalAccessException over VerifyError, IncompatibleClassChangeError, NoClassDefFoundError, UnsupportedClassVersionError, none]"
has "G5: a class-path class past W_L at T's own load is T's own ClassNotFoundException" \
  "Big (361 classes, past W_L at T's own load): design (the cause of MethodHandles' exception read): not linked (past W_L, T's own load); at the top of the thread: ClassNotFoundException; G5 read at the top of the thread, as written: not linked; JVM: links"
has "G5: an interface with a static method links as C" \
  "GoodIfc (an interface with a static method) as C: design (the cause of MethodHandles' exception read): links; at the top of the thread: none; G5 read at the top of the thread, as written: links; JVM: links"
# G7: the order of field resolution.
has "G7 (a): a superinterface's field before the superclass's" "(a) Sub extends S implements I; I.f = 1, S.f = 2: World.resolveField on main: ga/I; the loop: ga/I; the JVM: ga/I"
has "G7 (b): the first superinterface's own superinterfaces before the next superinterface" \
  "(b) Sub extends S implements I1, I2; I1 extends J; J.f = 1, I2.f = 2: World.resolveField on main: gb/J; the loop: gb/J; the JVM: gb/J"
has "G7 (d): the superclass's superinterfaces before the superclass's superclass" \
  "(d) Sub extends S; S extends R implements K; K.f = 1, R.f = 2: World.resolveField on main: gd/K; the loop: gd/K; the JVM: gd/K"
has "G7 (e): a static field of a superinterface shadows the superclass's instance field; the product refuses the getfield" \
  "(e) Sub extends S implements I; I.f = 1 (static), S.f an instance field; getfield Sub.f: World.resolveField on main: ge/I; the loop: ge/I; the JVM: throws IncompatibleClassChangeError; the product's L32 (with the closure): refused UNSUPPORTED_INSN:getfield"
has "G7: World.resolveField on main, the loop and the JVM agree on 60 random hierarchies" \
  "60 random hierarchies of 24 classes and interfaces (seed 1f1): 1440 resolutions, 996 found a field; World.resolveField on main, the loop and the JVM agree on 1440 of 1440"
# F2 and G7 on the 6,000-class walk.
has "G7: main's World resolves the 6,000-class walk on the CLI's 1 MiB thread (F2 overflowed here before step 1)" \
  "World.resolveField(W5999, f:I), a chain of 6,000 superclasses, f declared in W0, on a thread of 1 MiB: found"
has "G7: the loop resolves the same question on 64 KiB" "the loop (G7, modelled here), the same question on a thread of 64 KiB: found in w/W0"
has "G4 and G7: the product lifter refuses the getfield on 1 MiB, its owner past W_L (not linked: L32's UNSUPPORTED_INSN; F2 stopped the tool here)" \
  "the product lifter, Get#g(Lreview/f1/w/W5999;)I (getfield W5999.f:I), on a thread of 1 MiB: refused UNSUPPORTED_INSN:getfield"
has "G7: Link(W5999) is past W_L" "W5999 as the target of a field (L32): design: not linked (past W_L, T's own load), after defining 360 classes"
has "G1 and G3: main links Q alone as after P (the carry between classes of round 1 is gone)" \
  "main, on a thread of 1 MiB: L12 of Q alone: Q links; L12 of P then of Q: P links, then Q links"
has "G1 handles the carry" "design: L12 of Q alone: links; L12 of P then of Q (one Linker, a loader per link): links, then links"
# The chains under both JIT modes.
for mode in -Xint -Xbatch; do
  for phase in "first" "after a warm-up"; do
    for depth in 0 1000; do
      has "G1 to G7 under $mode ($phase, the caller $depth deep): Super300 links" \
        "Super300, $phase, the caller $depth frames deep: design: as C (L12) links; as a target (L31, L32) links"
      has "G1 to G7 under $mode ($phase, the caller $depth deep): DeepSuper1560 is past W_L" \
        "DeepSuper1560, $phase, the caller $depth frames deep: design: as C (L12) not linked (past W_L, T's own load); as a target (L31, L32) not linked (past W_L, T's own load)"
    done
  done
done
has "the -Xbatch JVM's header says G0 fails on -Xbatch and the lines read G1 to G7 alone" \
  "== the chains (-Xbatch); G0: the canary ok, arguments outside L38.4's list: [-Xbatch]; the lines below read G1 to G7 alone"
chain() { awk -v t="== the chains ($1)" 'index($0, t) == 1 { on = 1; next } /^== / { on = 0 } on' "$out"; }
for c in DeepSuper1560 DeepIface1420; do
  chain -Xint | grep -qxE "$c, main on a thread of 8 MiB, the caller 0 frames deep: L12 a failure of the tool \((NoClassDefFoundError|ClassNotFoundException)\); L31/L32 refused \(loadable is false\)" \
    && ok "G4 under -Xint: main does not link $c (past W_L: L12 the tool's, L31 and L32 refused; it overflowed before step 1)" || fail "G4 under -Xint: main on $c"
done
for c in Super300 DeepSuper1560 DeepIface1420; do
  chain -Xbatch | grep -qxF "$c, main on a thread of 8 MiB, the caller 0 frames deep: L12 a failure of the tool (MeasurementFailure); L31/L32 throws LiftFailure" \
    && ok "G0 under -Xbatch: every link of main on $c is the tool's (-Xbatch is outside L38.4's list)" || fail "G0 under -Xbatch: main on $c"
done
[ "$(grep -c '^G5, .*what they give: \[the tool.s: a StackOverflowError\]$' "$out")" = 4 ] \
  && ok "G5 holds: every overflow landed inside a check comes out with a StackOverflowError in its chain (four variants)" || fail "G5: an overflow came out otherwise"
# G0, one JVM per form.
has "G0 (plain): the gate's JVM passes the list, and Impl does not link" \
  "Impl as a target (L31): under the design: not linked (VerifyError); G1 to G7 alone: not linked (VerifyError); as C (L12), G1 to G7 alone: not linked (VerifyError)"
g0has() { # <tag> <what> <line>
  [ "$(awk -v t="== G0 ($1)" 'index($0, t) == 1 { on = 1; next } /^== / { on = 0 } on' "$out" | grep -cxF -- "$3")" = 1 ] \
    && ok "G0 ($1): $2" || fail "G0 ($1): $2: no line '$3'"
}
for tag in -Xbootclasspath/a JAVA_TOOL_OPTIONS _JAVA_OPTIONS JDK_JAVA_OPTIONS @argfile -XX:VMOptionsFile -XX:Flags --add-exports --patch-module -agentlib:jdwp -Xrunjdwp --add-modules --enable-preview \
    -Dachates.deep.record -Dfuzz "source launcher"; do
  grep -q "^== G0 ($tag): arguments outside L38.4's list: \[.*\]; the canary: .*; under the design every link is the tool's$" "$out" \
    && ok "G0 ($tag): the form appears in the input arguments outside the list, and every link is the tool's" || fail "G0 ($tag): the form was not caught"
  # Since step 1 main reads G0 too (L12: "A failed measurement makes these links the tool's"): F3's roads no longer reach a verdict.
  g0has "$tag" "main's L12 and the product lifter are the tool's" \
    "Impl implements BadI: main: L12 a failure of the tool (MeasurementFailure); the product lifter with the closure, Use#u()I (new Impl(); return 1): a failure of the tool (MeasurementFailure)"
done
for tag in JAVA_TOOL_OPTIONS @argfile; do
  g0has "$tag" "an agent that rewrites BadI makes G1 to G7 alone link Impl (F3's road), and the design's answer is the tool's" \
    "Impl as a target (L31): under the design: the tool's (G0: arguments outside L38.4's list); G1 to G7 alone: links; as C (L12), G1 to G7 alone: links"
done
for tag in -Xbootclasspath/a _JAVA_OPTIONS -XX:VMOptionsFile; do
  g0has "$tag" "G2 alone closes the boot-class-path road (the loader never asks the parent for BadI)" \
    "Impl as a target (L31): under the design: the tool's (G0: arguments outside L38.4's list); G1 to G7 alone: not linked (VerifyError); as C (L12), G1 to G7 alone: not linked (VerifyError)"
done
g0has JDK_JAVA_OPTIONS "-Xverify:none fails the canary's first check as well as the list" \
  "Impl as a target (L31): under the design: the tool's (G0: the canary: the JVM links a class that does not verify); G1 to G7 alone: links; as C (L12), G1 to G7 alone: links"
g0has "source launcher" "the source-file launcher adds --add-modules=ALL-DEFAULT, outside the list (L38.4: a JVM that lifts is not started by it)" \
  "Impl as a target (L31): under the design: the tool's (G0: arguments outside L38.4's list); G1 to G7 alone: not linked (VerifyError); as C (L12), G1 to G7 alone: not linked (VerifyError)"
grep -qF "== G0 (source launcher): arguments outside L38.4's list: [--add-modules=ALL-DEFAULT]; " "$out" \
  && ok "G0 (source launcher): the one argument outside the list is the launcher's --add-modules=ALL-DEFAULT" || fail "G0 (source launcher): the launcher's argument"
# The harness channels (L38.4; decision "M5-T1-f1, the tool JVM's arguments", item 2): none is a JVM argument, so G0 reads the JVM
# as the plain one, and main's lines are the plain JVM's. An option variable whose contents fit the list passes, as on the command line.
for tag in ACHATES_variable "program argument" "JAVA_TOOL_OPTIONS, an option of the list"; do
  grep -qxF "== G0 ($tag): arguments outside L38.4's list: none; the canary: ok; under the design every link is read" "$out" \
    && ok "G0 ($tag): not a JVM argument outside the list; every link is read" || fail "G0 ($tag): the channel was refused"
  g0has "$tag" "Impl does not link, as under the plain JVM" \
    "Impl as a target (L31): under the design: not linked (VerifyError); G1 to G7 alone: not linked (VerifyError); as C (L12), G1 to G7 alone: not linked (VerifyError)"
  g0has "$tag" "main reads the JVM as the plain one" \
    "Impl implements BadI: main: L12 a failure of the tool (VerifyError); the product lifter with the closure, Use#u()I (new Impl(); return 1): a failure of the tool (VerifyError)"
done
# R3-N2's order in every JVM of G0: a class at 50 is VERIFIER_CHOICE before G0's measurement is read, in the design and in main.
n0="$(grep -c '^== G0 (' "$out")"
[ "$(grep -cxF "Cv50 (50.0): design: the JVM's choice (V(T) holds Cv50 50.0); main: L31 VERIFIER_CHOICE at the instruction, L12 refused VERIFIER_CHOICE, no at, by step 1's class row; the product lifter with the closure, UseCv50#u()I (new Cv50(); return 1): refused VERIFIER_CHOICE, UNKNOWN_EXTERNAL:review.f1.Cv50#<init>()V" "$out")" = "$n0" ] \
  && ok "R3-N2: in each of the $n0 G0 JVMs, inside the list or outside it, a class at 50 is the JVM's choice in the design and VERIFIER_CHOICE in main, never the tool's" \
  || fail "R3-N2: a class at 50 under some G0 JVM is not VERIFIER_CHOICE"
g0has --add-exports "an export makes G1 to G7 alone link Ext (extends a class of a package java.base does not export), and the design's answer is the tool's" \
  "Ext as a target (L31): under the design: the tool's (G0: arguments outside L38.4's list); G1 to G7 alone: links; as C (L12), G1 to G7 alone: links"
g0has --patch-module "G2 alone never asks the parent for a name the image lacks (Pat extends the added java.util.Added)" \
  "Pat as a target (L31): under the design: the tool's (G0: arguments outside L38.4's list); G1 to G7 alone: not linked (NoClassDefFoundError); as C (L12), G1 to G7 alone: not linked (NoClassDefFoundError)"

if [ "$deep" = 1 ]; then
  # Round 2: both form probes under the options of L38.4's list, which G0 admits (two JVMs: interpreted with assertions, the trace form
  # and -D names of the list; C1 alone with assertions off), give the plain JVM's lines byte for byte.
  A=(-Xint -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1 -ea -enableassertions -Xss1m -Xms64m -Xmx512m
     "-Xlog:class+load=info:file=$tmp/cl-%p.log:uptime,level,tags:filecount=0" -Dfile.encoding=UTF-8 -Duser.country=US -Duser.language=en
     -Duser.variant -Dachates.emit.regenerate=false)
  B=(-XX:TieredStopAtLevel=1 -XX:ActiveProcessorCount=2 -da -disableassertions -Xss8m -Xmx700m -Duser.variant= -Dachates.repo=/x)
  for k in A B; do
    eval 'o=("${'$k'[@]}")'
    java "${o[@]}" -cp "$tmp/cls:$cp" review.Form1f1 > "$tmp/f1-$k.txt" 2>&1; java "${o[@]}" -cp "$tmp/cls:$cp" review.Form2f1 > "$tmp/f2-$k.txt" 2>&1
    cmp -s "$form" "$tmp/f1-$k.txt" && cmp -s "$form2" "$tmp/f2-$k.txt" \
      && ok "round 2 (--deep): under L38.4's options ($k: ${o[*]:0:6} ...) both form probes give the plain JVM's lines" \
      || { diff "$form2" "$tmp/f2-$k.txt" | head -20; fail "round 2 (--deep): the form probes moved under L38.4's options ($k)"; }
  done
  # The plants (tools/Plant2f1.java over the install's JvmVerifier.class, first on the class path): each is caught. Under legal-name
  # every link is the tool's: all targets disagree but the four the text gives as the tool's, and AsgSpecies' second reading counts once more.
  for p in legal-name legal-name-unchecked one-reading; do
    java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Plant2f1 "$p" "$tmp/plant-$p" > /dev/null || fail "round 2 (--deep): plant $p"
    java "${jvm[@]}" -Xmx512m -cp "$tmp/plant-$p:$tmp/cls:$cp" review.Form2f1 > "$tmp/p-$p.txt" 2>&1
  done
  grep -q "^G0 on this JVM: problem() = the JVM defines a class that declares a method named " "$tmp/p-legal-name.txt" \
    && grep -qx "Round 2: 45 of $n2 targets disagree; 0 forbidden declarations defined" "$tmp/p-legal-name.txt" \
    && ok "round 2 (--deep): plant legal-name (the form looks up achatesLink): G0's fourth check finds the JVM defines it; every link the tool's" \
    || fail "round 2 (--deep): plant legal-name not caught by the fourth check"
  [ "$(grep 'DISAGREES$' "$tmp/p-legal-name-unchecked.txt" | sed 's/.*JVM, //; s/: DISAGREES//' | tr '\n' ' ')" = "r2.LegalInst r2.LegalStatic " ] \
    && grep -A1 -xF "r2.LegalInst (declares an instance achatesLink()V, a name a class file can declare)" "$tmp/p-legal-name-unchecked.txt" \
       | grep -qxF "  main: NOT_LINKED (IllegalAccessException over IncompatibleClassChangeError)" \
    && ok "round 2 (--deep): plant legal-name-unchecked: a declaration decides the answer (F1's family), on exactly LegalInst and LegalStatic" \
    || fail "round 2 (--deep): plant legal-name-unchecked not caught on the two legal names"
  grep -q "^G0 on this JVM: problem() = the JVM's sound check class failed to link: java.lang.NoSuchMethodException" "$tmp/p-one-reading.txt" \
    && ok "round 2 (--deep): plant one-reading (no reading of the NoSuchMethodException pair): G0's sound canary is not linked; every link the tool's" \
    || fail "round 2 (--deep): plant one-reading not caught"
  dout="$tmp/deep.txt"
  java "${jvm[@]}" -Xmx1g -cp "$tmp/cls:$cp" review.Probe1f1 --deep > "$dout" 2>&1 || fail "the deep part exits with an error"
  # N2: the deepest chains W_L allows, each link in its own JVM on a thread of the given size. ulimit -c 1 keeps the kernel from piping a core to the host.
  for k in "super 359 128" "super 359 192" "iface 254 96"; do
    set -- $k
    if (ulimit -c 1; java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Probe1f1 --margin "$@" >> "$dout" 2> /dev/null) 2> /dev/null; then :; else
      echo "margin $1 $2 on $3 KiB: the JVM dies (exit $?), no StackOverflowError" >> "$dout"; fi
  done
  for k in "359 100" "360 100" "1500 100" "4000 100"; do
    set -- $k
    if (ulimit -c 1; java "${jvm[@]}" -cp "$tmp/cls:$cp" review.Probe1f1 --crash "$@" >> "$dout" 2> /dev/null) 2> /dev/null; then :; else
      echo "crash $1 $2: the JVM dies (exit $?), no StackOverflowError" >> "$dout"; fi
  done
  for m in "" "-Xint"; do
    java "${jvm[@]}" $m -cp "$tmp/cls:$cp" review.Probe1f1 --world-one 4000 1024 >> "$dout" 2>&1 || fail "the World probe ($m) exits with an error"
  done
  cat "$dout"
  grep -q "^margin super 359 on 128 KiB: the JVM dies" "$dout" && grep -qx "margin super 359 (W 65340) on 192 KiB: links" "$dout" \
    && grep -qx "margin iface 254 (W 65280) on 96 KiB: links" "$dout" \
    && ok "N2 (--deep): the deepest chain W_L allows dies with the JVM on 128 KiB and links on 192 KiB; the interface chain links on 96 KiB" || fail "N2 (--deep): the margin moved"
  # Until step 1, main's run-wide loader linked 1,500 unlinked supertypes at once and died with the JVM at 4,000 (N2), and World's
  # recursive walk overflowed 1 MiB compiled but not interpreted (F2). Since step 1 (b9097b93) main is L12's Link(T): a fresh loader per
  # link whose work W, the sum of P over its definitions, may not exceed 65,536 (a chain of n class-path classes: about n^2/2), a load
  # failure beyond it, so native link recursion stays under 360 classes; and field resolution "an explicit work-list search".
  # Ytop over a chain of n classes: W = n(n-1)/2 + 3n + 2, 65,340 at 359 (inside) and 65,702 at 360 (past the bound).
  grep -qx "crash 359 100: main, 3 L12 links of Cr then L31's check of Ytop, on a thread of 1 MiB: loadable is true" "$dout" \
    && grep -qx "crash 360 100: main, 3 L12 links of Cr then L31's check of Ytop, on a thread of 1 MiB: loadable is false" "$dout" \
    && grep -qx "crash 1500 100: main, 15 L12 links of Cr then L31's check of Ytop, on a thread of 1 MiB: loadable is false" "$dout" \
    && grep -qx "crash 4000 100: main, 40 L12 links of Cr then L31's check of Ytop, on a thread of 1 MiB: loadable is false" "$dout" \
    && ok "N2 (--deep): main's L31 check of Ytop links at W 65,340 (359 classes), and is a load failure past W's bound (360, 1,500, 4,000), and the JVM lives" \
    || fail "N2 (--deep): main's link of the long chains is not W's load failure"
  grep -qx "World.resolveField over a chain of 4000 superclasses on a thread of 1024 KiB (mixed mode): found" "$dout" \
    && grep -qx "World.resolveField over a chain of 4000 superclasses on a thread of 1024 KiB (interpreted mode): found" "$dout" \
    && ok "F2 (--deep): World's walk over 4,000 superclasses on 1 MiB resolves compiled and interpreted (no JIT dependence)" \
    || fail "F2 (--deep): World's walk over 4,000 superclasses depends on the stack or the JIT"
  grep -q "^superclass chain of 360 classes, 200 distinct methods each (W 65340): design: links; CPU " "$dout" \
    && ok "G4 (--deep): the vtable shape at the bound links (its time is on the line)" || fail "G4 (--deep): the vtable shape did not link"
fi

echo "M5-T1-f1 review: $oks ok, $fails failed"
[ "$fails" = 0 ]
