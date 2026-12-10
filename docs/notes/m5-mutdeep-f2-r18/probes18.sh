#!/usr/bin/env bash
# Round 18's probes (architect, M5-mutdeep-f2, 2026-10-13; decision "M5-mutdeep-f2, round 18's form"), limited to F39 and N75 to N78:
# the one reader of the nest set (nests18.py) used by the listing, K (a) and K (c)'s keep half; every check and prototype of the form run
# under a tracer of file opens (opens18.py), its opens grouped by kind (kinds18.py) and compared with the form's table; plants against
# the repaired keep half and every other reader; a reader that opens source text made red by the trace. Each section runs in the
# foreground, in a clean environment (env -i: the JDK's bin, the toolchain's bin and /usr/local/bin:/usr/bin:/bin), into a new scratch
# directory beneath the worktree's build/ (ignored by git; never /tmp, never ACHATES_CACHE's store, never the checkout's files); no Gradle,
# no Lean build, no mutant run, nothing of K0's long listings. /tmp, /dev/shm and /dev/mqueue are listed at the start and compared at the
# end (round 15's scan15.py). The reviewer's round-17 tools (tests/fixtures/review/M5-mutdeep-f2/tools: Keep17, synth17, Synth17, Sub16)
# are read and run, never edited.
#   reader   the one reader: its line on the install, its stops (another declared list; a handle to nestHash; B's own call site as if
#            main's), the three checks each stop when the reader is not there; no check holds a reader of its own
#   f39      F39: the reviewer's nop'd EvidenceJudge.run (tools/Keep17.java) against the repaired keep half: red, with and without F38's
#            comment in a copy of B's sources, and with the text plants beside it; round 11's keep half beside it, for contrast
#   text     the comment, a string, a text block and an annotation (round 17's Text17) and B's own call (Call17) against every other
#            reader once more: the listing, K (a), the shape half, the keep half; the reader on B's jar as if main's stops each
#   n75      a Synthetic attribute (JVMS 4.7.8) on a bracketing method (the reviewer's synth17.py): the listing now stops, as the shape
#            half does and as the JVM reads it
#   n76      a CLI jar with no manifest: the listing and K (a) stop (the JVM loads it)
#   n77      a local header naming an entry differently from the central directory: the listing's stop, exit 2 (not a traceback's 1);
#            the crash table: every check and prototype on an input it cannot read, none exits 0
#   n78      the bracketing declaration held to B's class files by the bracket API's call sites (--bracket-api): a declared method that
#            opens no bracket, an undeclared method that opens one, a bracket opened after the target, each a stop
#   r17r     the reviewer's a4 and r16 shapes (probes17r.sh) against round 18's checks
#   trace    every check and prototype under the tracer: what each opened, by kind, against the table (the row's kinds; no source text)
#   plant    a reader that opens source text (round 11's keep half; a copy of the keep half, of the listing and of K (b) with one read
#            added): the trace's comparison red
#   bash docs/notes/m5-mutdeep-f2-r18/probes18.sh [reader f39 text n75 n76 n77 n78 r17r trace plant]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd)
R17=$CO/docs/notes/m5-mutdeep-f2-r17; R16=$CO/docs/notes/m5-mutdeep-f2-r16; R15=$CO/docs/notes/m5-mutdeep-f2-r15; R14=$CO/docs/notes/m5-mutdeep-f2-r14
R11=$CO/docs/notes/m5-mutdeep-f2-r11; REV=$CO/tests/fixtures/review/M5-mutdeep-f2/tools
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
mkdir -p "$CO/build"
S=$(mktemp -d "$CO/build/r18-probes.XXXXXX")
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
REPO=$(dirname "$(git -C "$CO" rev-parse --path-format=absolute --git-common-dir)")   # the main checkout, whose .git holds this worktree's objects
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
ELAN=${ELAN_HOME:-/cache/elan}; [ -d "$ELAN" ] || ELAN=$TOOLHOME   # the toolchain's root: its settings, known projects and toolchains (the lean on PATH is elan's proxy)
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g" -e "s#$REPO#<repo>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(reader f39 text n75 n76 n77 n78 r17r trace plant)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
python3 -B "$R15/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$R15/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$R15/scan15.py" start /dev/mqueue "$S/mq.start"
cleanup() { chmod -R u+rwx "$S" 2>/dev/null; [ "${KEEP:-0}" = 1 ] || rm -rf "$S"; find "$here" "$R14" "$R15" "$R16" "$R17" -name __pycache__ -type d -exec rm -rf {} + 2>/dev/null; }
trap cleanup EXIT
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
ASM="$LIB/asm-9.10.1.jar:$LIB/asm-tree-9.10.1.jar"
DECLARED=GoldenIr,Lifting,PackagePlan,DocumentDerivation,ExtractionMemo,NodeFailures,NearMissCommand
READER=$here/nests18.py
listing() { python3 -B "$here/refs18.py" --nests-jar "$LIB/cli-0.1.0.jar" --nests-declared "$DECLARED" "$@"; }   # the listing; the nest set from the install's (main's) CLI jar
reader() { python3 -B "$READER" "$@"; }
keycode() { local a=$1 b=$2; shift 2; "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM" "$here/KeyCode18.java" "$a" "$b" "$DECLARED" "$READER" "$@"; }
shape() { "${ENV[@]}" "$JDK/bin/java" --class-path "$LIB/asm-9.10.1.jar" "$R17/Shape17.java" "$@"; }
keepcode() { local a=$1 b=$2; shift 2; "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$here/KeepCode18.java" "$a" "$b" "$DECLARED" "$READER" "$@"; }
keep11() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$R11/KeepCode11.java" "$@"; }
plant() { "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$R17/Plant17.java" "$@"; }
pj() { python3 -B -W ignore "$R17/plant17.py" jar "$@"; }
load() { "${ENV[@]}" "$JDK/bin/java" -cp "$1:$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" "$R17/Load17.java" "$2" 2>&1 | tail -n 1; }
plib() {   # plib <dir> <cli jar> [<name>=<jar>]...: the install's jars linked beside a planted CLI jar (and other planted jars by name)
  local d=$1 j; mkdir -p "$d"; for j in $OTHERS; do ln -s "$j" "$d/"; done; ln -s "$2" "$d/cli-0.1.0.jar"; shift 2
  for j in "$@"; do rm -f "$d/${j%%=*}"; ln -s "${j#*=}" "$d/${j%%=*}"; done; }
stopline() { grep -E "^(STOP|DIFF)" "$1" | sed 's/^/      /' | mask; }
hostload() { cut -d' ' -f1 /proc/loadavg; }
textplants() {   # textplants <dir>: round 17's Text17 (the comment, a string, a text block, an annotation), Call17 (B's own call) and Handle17 (ASM) compiled
  mkdir -p "$1"; "$JDK/bin/javac" -nowarn -proc:none -d "$1" -cp "$LIB/*" "$R17/Text17.java" "$R17/Call17.java" && plant handle "$1"; }
srccopy() {   # srccopy <dir>: a copy of B's CLI sources with F38's comment on one line of MutationRows.java
  mkdir -p "$1/frontend/cli/src/main"; cp -r "$CO/frontend/cli/src/main/java" "$1/frontend/cli/src/main/java"
  printf '%s\n' '// nestHash(EvidenceJudge.class)' >> "$1/frontend/cli/src/main/java/achates/cli/MutationRows.java"; }
printf '%s\n' 'class achates/cli/Bracket16 0x0030 java/lang/Object -' 'method achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; 0x0008' > "$S/decl.txt"
: > "$S/decl-none.txt"
BR16='achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;=achates/conformance/Harness.runOperation'
MCOUNT='achates\.cli\.EvidenceJudge\.'   # M's methods are EvidenceJudge's read, run and write

for sec in "${secs[@]}"; do case $sec in
reader)
  echo "== reader: the one reader of the nest set, and who uses it; host load $(hostload)"; t0=$(date +%s)
  W=$S/reader; mkdir -p "$W/lib"
  reader "$LIB/cli-0.1.0.jar" "$DECLARED" > "$W/r0.out"; expect "nests18.py on the install's CLI jar with the declared list: exit; its line" "0 nests: DocumentDerivation ExtractionMemo GoldenIr Lifting NearMissCommand NodeFailures PackagePlan" "$? $(cat "$W/r0.out")"
  reader "$LIB/cli-0.1.0.jar" GoldenIr,Lifting > "$W/r1.out"; x=$?; stopline "$W/r1.out"
  expect "with another declared list: exit; the stop" "2 1" "$x $(grep -c '^STOP: the nest set in main.s compiled code is {DocumentDerivation ExtractionMemo GoldenIr Lifting NearMissCommand NodeFailures PackagePlan}; the declared list is {GoldenIr Lifting}$' "$W/r1.out")"
  textplants "$W/cls"; expect "Text17, Call17 (javac) and Handle17 (ASM) compile" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/call.jar" --add "achates/cli/Call17.class=$W/cls/achates/cli/Call17.class"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/h.jar" --add "achates/cli/Handle17.class=$W/cls/achates/cli/Handle17.class"
  reader "$W/lib/call.jar" "$DECLARED" > "$W/r2.out"; x=$?; stopline "$W/r2.out"
  expect "on B's jar with Call17 (B's own nestHash call site) as if it were main's: exit; the stop against the declared list" "2 1" "$x $(grep -c '^STOP: the nest set in main.s compiled code is {ConformanceCommand DocumentDerivation' "$W/r2.out")"
  reader "$W/lib/h.jar" "$DECLARED" > "$W/r3.out"; x=$?; stopline "$W/r3.out"
  expect "on a jar holding a handle to nestHash (Handle17): exit; the stop" "2 1" "$x $(grep -c '^STOP: achates/cli/Handle17.h()Ljava/lang/invoke/MethodHandle; references nestHash by op18 handle, not by an invokestatic of a class constant$' "$W/r3.out")"
  reader /nonexistent.jar "$DECLARED" > "$W/r4.out"; expect "on a jar that is not there: exit; the stop (a crash is a stop, N77)" "2 1" "$? $(grep -c '^STOP: the reader failed: FileNotFoundError' "$W/r4.out")"
  echo "   -- the three checks, each with the reader not there (every check runs the one file; none holds a reader of its own)"
  READER=/nonexistent/nests18.py keycode "$LIB" "$LIB" > "$W/ka.out" 2>&1; x=$?; stopline "$W/ka.out"
  expect "K (a): exit; the stop naming the reader" "2 1" "$x $(grep -c '^STOP: the reader exited 2 with no STOP line' "$W/ka.out")"
  READER=/nonexistent/nests18.py keepcode "$LIB" "$LIB" > "$W/kc.out" 2>&1; x=$?; stopline "$W/kc.out"
  expect "K (c)'s keep half: exit; the stop naming the reader" "2 1" "$x $(grep -c '^STOP: the reader exited 2 with no STOP line' "$W/kc.out")"
  expect "the listing imports the reader (refs18.py: import nests18; nests18.read); K (a) and the keep half run it (python3 -B <reader>): lines" "1 1 1 1" \
    "$(grep -c '^import nests18' "$here/refs18.py") $(grep -c 'nests18.read(' "$here/refs18.py") $(grep -c '"python3", "-B", reader.toString()' "$here/KeyCode18.java") $(grep -c '"python3", "-B", reader.toString()' "$here/KeepCode18.java")"
  expect "a reader of its own in any check (def nests_from_code outside nests18.py; nestsFromCode; nests(Path)): lines" "0 0 0" \
    "$(grep -c 'def nests_from_code' "$here/refs18.py" "$here/classfile18.py" | awk -F: '{ s += $2 } END { print s }') $(grep -c 'nestsFromCode' "$here/KeyCode18.java") $(grep -c '^  static Set<String> nests(Path' "$here/KeepCode18.java")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
f39)
  echo "== f39: the nop'd EvidenceJudge.run (the reviewer's Keep17) against the repaired keep half; host load $(hostload)"; t0=$(date +%s)
  W=$S/f39; mkdir -p "$W/cls"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Keep17.java" "$LIB/cli-0.1.0.jar" "$W/cls" | mask | sed 's/^/      /'
  pj "$LIB/cli-0.1.0.jar" "$W/cli-0.1.0.jar" --replace "achates/cli/EvidenceJudge.class=$W/cls/achates/cli/EvidenceJudge.class"; plib "$W/lib" "$W/cli-0.1.0.jar"
  expect "the JVM loads the planted EvidenceJudge" "loaded achates.cli.EvidenceJudge, 24 declared methods" "$(load "$W/cls" achates.cli.EvidenceJudge)"
  keepcode "$LIB" "$LIB" > "$W/k0.out" 2>&1; x=$?
  expect "KeepCode18 on the install against itself: exit; M's methods (EvidenceJudge.read, run, write); last line" "0 3 K (c), keep code: the same" "$x $(grep '^M, by rule' "$W/k0.out" | grep -o "$MCOUNT" | wc -l) $(tail -n 1 "$W/k0.out")"
  keepcode "$LIB" "$W/lib" > "$W/k1.out" 2>&1; x=$?; stopline "$W/k1.out"
  expect "KeepCode18, B the planted jar: exit; the DIFF (run's instruction 0: A's first instruction, B's nop); last line" "1 1 K (c), keep code: 1 differences" "$x $(grep -c '^DIFF achates.cli.EvidenceJudge.run.*: instruction 0: A ACONST_NULL | B NOP$' "$W/k1.out") $(tail -n 1 "$W/k1.out")"
  srccopy "$W/co"
  ( cd "$W/co" && keepcode "$LIB" "$W/lib" ) > "$W/k2.out" 2>&1; x=$?
  expect "the same with F38's comment in a copy of B's sources, the check run from that copy's root (it takes no checkout and reads none): exit; the DIFF; M's methods" "1 1 3" "$x $(grep -c '^DIFF achates.cli.EvidenceJudge.run' "$W/k2.out") $(grep '^M, by rule' "$W/k2.out" | grep -o "$MCOUNT" | wc -l)"
  textplants "$W/tcls" > /dev/null; pj "$W/cli-0.1.0.jar" "$W/cli2.jar" --add "achates/cli/Text17.class=$W/tcls/achates/cli/Text17.class" --add "achates/cli/Call17.class=$W/tcls/achates/cli/Call17.class"; plib "$W/lib2" "$W/cli2.jar"
  keepcode "$LIB" "$W/lib2" > "$W/k3.out" 2>&1; x=$?
  expect "the same with Text17 (a string, a text block, an annotation) and Call17 (B's own call) in B's jar beside the nop: exit; the DIFF; M's methods" "1 1 3" "$x $(grep -c '^DIFF achates.cli.EvidenceJudge.run' "$W/k3.out") $(grep '^M, by rule' "$W/k3.out" | grep -o "$MCOUNT" | wc -l)"
  keep11 "$LIB" "$W/lib" "$CO" > "$W/k4.out" 2>&1; x=$?; keep11 "$LIB" "$W/lib" "$W/co" > "$W/k5.out" 2>&1; y=$?
  expect "round 11's KeepCode11 (nests(Path), the defect), for contrast: with the worktree as checkout: exit, DIFF lines; with the comment's copy: exit, its M line" "1 1 0 M, by rule, in B: []" "$x $(grep -c '^DIFF' "$W/k4.out") $y $(grep '^M, by rule' "$W/k5.out")"
  listing $OTHERS "$LIB/cli-0.1.0.jar" > "$W/l0.out"; listing $OTHERS "$W/cli-0.1.0.jar" > "$W/l1.out"; x=$?
  expect "the listing on the planted jar: exit; its counts line equal to the install's (a keep method's instructions are the keep half's to hold)" "0 yes" "$x $([ "$(grep '^counts' "$W/l0.out")" = "$(grep '^counts' "$W/l1.out")" ] && echo yes || echo no)"
  keycode "$LIB" "$W/lib" > "$W/ka.out" 2>&1; expect "K (a) on the planted jar: exit; last line (EvidenceJudge is not hashed)" "0 K: the code that the keys hash is the same" "$? $(tail -n 1 "$W/ka.out")"
  shape "$LIB" "$W/lib" "$S/decl-none.txt" > "$W/sh.out" 2>&1; expect "K (c)'s shape half on the planted jar: exit; last line (the flags are the same)" "0 K (c), the shapes: the same, every condition holds" "$? $(tail -n 1 "$W/sh.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
text)
  echo "== text: the comment, a string, a text block, an annotation and B's own call against every other reader once more; host load $(hostload)"; t0=$(date +%s)
  W=$S/text; mkdir -p "$W/lib"; textplants "$W/cls" > /dev/null
  pj "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar" --add "achates/cli/Text17.class=$W/cls/achates/cli/Text17.class" --add "achates/cli/Call17.class=$W/cls/achates/cli/Call17.class"; plib "$W/plib" "$W/lib/cli-0.1.0.jar"
  listing $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?
  expect "the listing: exit; the nests line's names; ConformanceCommand's references refused; lines naming Text17 or Call17; the counts" "0 7 2 0 counts: allowed hashed 3, refused caller 7" \
    "$x $(sed -n 's/^hashed nests[^:]*: //p' "$W/l.out" | wc -w) $(grep -c '^refused.*	achates/cli/ConformanceCommand	' "$W/l.out") $(grep -c 'Text17\|Call17' "$W/l.out") $(grep '^counts' "$W/l.out")"
  keycode "$LIB" "$W/plib" > "$W/k.out" 2>&1; expect "K (a): exit; the nests line (7 names from A's code); last line" "0 1 K: the code that the keys hash is the same" \
    "$? $(grep -c '^nest-hashed CLI classes, from main.s compiled code by the one reader (nests18.py): \[DocumentDerivation, ExtractionMemo, GoldenIr, Lifting, NearMissCommand, NodeFailures, PackagePlan\]; declared: \[GoldenIr, Lifting, PackagePlan, DocumentDerivation, ExtractionMemo, NodeFailures, NearMissCommand\]$' "$W/k.out") $(tail -n 1 "$W/k.out")"
  shape "$LIB" "$W/plib" "$S/decl-none.txt" > "$W/s.out" 2>&1; expect "the shape half: exit; last line" "0 K (c), the shapes: the same, every condition holds" "$? $(tail -n 1 "$W/s.out")"
  keepcode "$LIB" "$W/plib" > "$W/c.out" 2>&1; expect "the keep half: exit; M's methods; last line" "0 3 K (c), keep code: the same" "$? $(grep '^M, by rule' "$W/c.out" | grep -o "$MCOUNT" | wc -l) $(tail -n 1 "$W/c.out")"
  echo "   -- the reader pointed at B's jar as if it were main's (Call17's site adds ConformanceCommand), through each check"
  python3 -B "$here/refs18.py" --nests-jar "$W/lib/cli-0.1.0.jar" --nests-declared "$DECLARED" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l2.out"; x=$?; stopline "$W/l2.out"
  expect "the listing: exit; the stop" "2 1" "$x $(grep -c '^STOP: the nest set in main.s compiled code is {ConformanceCommand DocumentDerivation' "$W/l2.out")"
  keycode "$W/plib" "$LIB" > "$W/k2.out" 2>&1; x=$?; stopline "$W/k2.out"; expect "K (a): exit; the stop" "2 1" "$x $(grep -c '^STOP: the reader: the nest set in main.s compiled code is {ConformanceCommand DocumentDerivation' "$W/k2.out")"
  keepcode "$W/plib" "$LIB" > "$W/c2.out" 2>&1; x=$?; stopline "$W/c2.out"; expect "the keep half: exit; the stop" "2 1" "$x $(grep -c '^STOP: the reader: the nest set in main.s compiled code is {ConformanceCommand DocumentDerivation' "$W/c2.out")"
  echo "   -- F38's comment in a copy of B's sources, every check run from that copy's root"
  srccopy "$W/co"
  ( cd "$W/co" && listing $OTHERS "$LIB/cli-0.1.0.jar" > "$W/l3.out"; echo $? > "$W/l3.rc"; keycode "$LIB" "$LIB" > "$W/k3.out" 2>&1; echo $? > "$W/k3.rc"
    shape "$LIB" "$LIB" "$S/decl-none.txt" > "$W/s3.out" 2>&1; echo $? > "$W/s3.rc"; keepcode "$LIB" "$LIB" > "$W/c3.out" 2>&1; echo $? > "$W/c3.rc" )
  expect "the listing, K (a), the shape half, the keep half: exits; the counts; M's methods" "0 0 0 0 counts: allowed hashed 3, refused caller 7 3" \
    "$(cat "$W/l3.rc") $(cat "$W/k3.rc") $(cat "$W/s3.rc") $(cat "$W/c3.rc") $(grep '^counts' "$W/l3.out") $(grep '^M, by rule' "$W/c3.out" | grep -o "$MCOUNT" | wc -l)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
n75)
  echo "== n75: a bracketing method with a Synthetic attribute in place of ACC_SYNTHETIC (the reviewer's synth17.py); host load $(hostload)"; t0=$(date +%s)
  W=$S/n75; mkdir -p "$W/cls" "$W/cls2/achates/cli"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$R16/Plants16.java"; expect "Bracket16 compiled from round 16's Plants16.java" 0 "$?"
  python3 -B "$REV/synth17.py" "$W/cls/achates/cli/Bracket16.class" "$W/cls2/achates/cli/Bracket16.class" operation '(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;' | sed 's/^/      /'
  cp "$W/cls/achates/cli/Bracket16\$Inner.class" "$W/cls2/achates/cli/"
  expect "the JVM on the patched Bracket16.operation(Harness,String) (the attribute, flags 0x0008): synthetic" "operation 2 parameters: modifiers 0x1008 synthetic=true bridge=false static" \
    "$("${ENV[@]}" "$JDK/bin/java" -cp "$W/cls2:$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" "$REV/Synth17.java" achates.cli.Bracket16 operation 2>&1 | grep '2 parameters')"
  mkdir -p "$W/u"; pj "$LIB/cli-0.1.0.jar" "$W/u/cli-0.1.0.jar" --add "achates/cli/Bracket16.class=$W/cls/achates/cli/Bracket16.class" --add "achates/cli/Bracket16\$Inner.class=$W/cls/achates/cli/Bracket16\$Inner.class"
  pj "$LIB/cli-0.1.0.jar" "$W/cli-0.1.0.jar" --add "achates/cli/Bracket16.class=$W/cls2/achates/cli/Bracket16.class" --add "achates/cli/Bracket16\$Inner.class=$W/cls2/achates/cli/Bracket16\$Inner.class"; plib "$W/lib" "$W/cli-0.1.0.jar"
  listing --bracketing "$BR16" $OTHERS "$W/u/cli-0.1.0.jar" > "$W/l0.out"; x=$?
  expect "the listing with the unpatched Bracket16.operation declared bracketing: exit; its invoke allowed" "0 1" "$x $(grep -c '^allowed (a bracketing.*	achates/cli/Bracket16	operation(Lachates/conformance/Harness;Ljava/lang/String;)' "$W/l0.out")"
  listing --bracketing "$BR16" $OTHERS "$W/cli-0.1.0.jar" > "$W/l.out"; x=$?; stopline "$W/l.out"
  expect "the listing with the patched one (round 17's allowed it with no [synthetic]): exit; the stop (the attribute read as the JVM reads it)" "2 1" "$x $(grep -c '^STOP: the bracketing method achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; is synthetic$' "$W/l.out")"
  shape "$LIB" "$W/lib" "$S/decl.txt" > "$W/sh.out" 2>&1; x=$?; stopline "$W/sh.out"
  expect "K (c)'s shape half against the declaration: exit; the stop" "2 1" "$x $(grep -c '^STOP: the bracketing method achates/cli/Bracket16.operation.* is a bridge or synthetic method' "$W/sh.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
n76)
  echo "== n76: a CLI jar with no manifest at all; host load $(hostload)"; t0=$(date +%s)
  W=$S/n76; mkdir -p "$W"
  pj "$LIB/cli-0.1.0.jar" "$W/nomf.jar" --drop META-INF/MANIFEST.MF; plib "$W/lib" "$W/nomf.jar"
  expect "no manifest: entries beneath META-INF/ left" 0 "$(unzip -l "$W/nomf.jar" | grep -c 'META-INF/MANIFEST')"
  listing $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?; stopline "$W/l.out"
  expect "the listing: exit; the stop (round 17's passed it)" "2 1" "$x $(grep -c '^STOP: cli-0.1.0.jar has no manifest (the install.s jars each have one, Manifest-Version alone)$' "$W/l.out")"
  keycode "$LIB" "$W/lib" > "$W/k.out" 2>&1; x=$?; stopline "$W/k.out"
  expect "K (a): exit; the stop (round 17's passed it)" "2 1" "$x $(grep -c '^STOP: cli-0.1.0.jar has no manifest' "$W/k.out")"
  expect "the JVM loads a class from it (no attribute to read: harmless to the JVM, refused by the checks as a shape the install does not have)" "loaded achates.cli.EvidenceJudge, 24 declared methods" "$(load "$W/nomf.jar" achates.cli.EvidenceJudge)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
n77)
  echo "== n77: a crash of a check is a stop, never a pass; host load $(hostload)"; t0=$(date +%s)
  W=$S/n77; mkdir -p "$W"
  cp "$LIB/cli-0.1.0.jar" "$W/loc.jar"
  python3 - "$W/loc.jar" <<'EOF_LOC'
import struct, sys, zipfile
p = sys.argv[1]
with zipfile.ZipFile(p) as z: off = z.getinfo("achates/cli/EvidenceJudge.class").header_offset
d = bytearray(open(p, "rb").read())
assert d[off:off + 4] == b"PK\x03\x04"
nlen = struct.unpack_from("<H", d, off + 26)[0]
assert bytes(d[off + 30:off + 30 + nlen]) == b"achates/cli/EvidenceJudge.class"
d[off + 30:off + 30 + nlen] = b"achates/cli/EvidenceJudgf.class"
open(p, "wb").write(d)
print("      loc.jar: the local header of achates/cli/EvidenceJudge.class renamed; the central directory unchanged")
EOF_LOC
  plib "$W/lib" "$W/loc.jar"
  listing $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out" 2> "$W/l.err"; x=$?; stopline "$W/l.out"
  expect "the listing: exit (a stop, where round 17's was a traceback's 1); the stop naming the exception; standard error empty" "2 1 0" "$x $(grep -c '^STOP: the listing failed: BadZipFile(' "$W/l.out") $(wc -c < "$W/l.err")"
  keycode "$LIB" "$W/lib" > "$W/k.out" 2>&1; expect "K (a) (Java's ZipFile reads the central directory, as the JVM does): exit; last line; the JVM" "0 K: the code that the keys hash is the same loaded achates.cli.EvidenceJudge, 24 declared methods" "$? $(tail -n 1 "$W/k.out") $(load "$W/loc.jar" achates.cli.EvidenceJudge)"
  echo "   -- the crash table: every check and prototype of the form on an input it cannot read; its exit (0 is the only pass; 1 red; 2 a stop; any other exit a stop)"
  crash() { echo "      $1: exit $2"; [ "$2" != 0 ] || { echo "   BAD  $1 exits 0 on an input it cannot read"; bad=$((bad + 1)); }; }
  listing $OTHERS /nonexistent/cli-0.1.0.jar > /dev/null 2>&1; crash "the listing (refs18.py), a jar that is not there" $?
  reader /nonexistent.jar "$DECLARED" > /dev/null 2>&1; crash "the reader (nests18.py)" $?
  python3 -B "$R14/refs14.py" --reflective /nonexistent.jar > /dev/null 2>&1; crash "the reflective sites' listing (refs14.py --reflective)" $?
  keycode "$LIB" /nonexistent > /dev/null 2>&1; crash "K (a) (KeyCode18)" $?
  keepcode "$LIB" /nonexistent > /dev/null 2>&1; crash "K (c)'s keep half (KeepCode18)" $?
  shape "$LIB" /nonexistent "$S/decl-none.txt" > /dev/null 2>&1; crash "K (c)'s shape half (Shape17: an uncaught exception, the JVM's exit 1, red)" $?
  bash "$R17/kb17.sh" /nonexistent/paths.txt > /dev/null 2>&1; echo "      K (b) as round 17 had it (kb17.sh, a redirection that fails, the loop on nothing): exit $? (what the table found)"
  bash "$here/kb18.sh" /nonexistent/paths.txt > /dev/null 2>&1; crash "K (b) (kb18.sh)" $?
  python3 -B "$R16/control16.py" /nonexistent/gate /nonexistent/ok > /dev/null 2>&1; crash "the control-line check (control16.py: a traceback)" $?
  python3 -B "$R14/walk14.py" same /nonexistent/a /nonexistent/b > /dev/null 2>&1; x=$?; python3 -B "$R14/walk14.py" empty /nonexistent/up > /dev/null 2>&1; y=$?
  echo "      the walks as round 14 had them (walk14.py same on two stores that are not there; empty on an upper that is not there): exits $x $y (what the table found)"
  python3 -B "$here/walk18.py" same /nonexistent/a /nonexistent/b > /dev/null 2>&1; crash "K2's and K4's walks (walk18.py same)" $?
  python3 -B "$here/walk18.py" empty /nonexistent/up > /dev/null 2>&1; crash "the upper's walk (walk18.py empty)" $?
  python3 -B "$here/walk18.py" gate-memo /nonexistent/store /nonexistent/names > /dev/null 2>&1; crash "K0's store check (walk18.py gate-memo)" $?
  python3 -B "$here/walk18.py" layout /nonexistent/dir > /dev/null 2>&1; crash "the layout scan (walk18.py layout)" $?
  python3 "$R14/confine14.py" --write "$W" --write-file /dev/null --deny-read "$SHARED" -- /nonexistent/command > /dev/null 2>&1; crash "the domain (confine14.py) on a command that is not there" $?
  S=$W/proto CO=$CO bash "$here/proto18.sh" nosuch > /dev/null 2>&1; crash "the prototypes' runner (proto18.sh) on a section it has not" $?
  python3 -B "$here/opens18.py" --record "$W/x.rec" -- /nonexistent/command > /dev/null 2>&1; crash "the tracer (opens18.py) on a command that is not there" $?
  python3 -B "$here/kinds18.py" --record /nonexistent.rec --co "$CO" > /dev/null 2>&1; crash "the grouping (kinds18.py) on a record that is not there" $?
  echo "   $(( $(date +%s) - t0 )) s" ;;
n78)
  echo "== n78: the bracketing declaration held to B's class files by the bracket API's call sites; host load $(hostload)"; t0=$(date +%s)
  W=$S/n78; mkdir -p "$W/src/achates/cli" "$W/cls"
  cat > "$W/src/achates/cli/Bracket18Api.java" <<'EOF_API'
package achates.cli;
/** A stand-in for the harness's bracket API (the builder names the real one in the self-test's declaration, --bracket-api). */
public final class Bracket18Api { private Bracket18Api() {} public static void open() {} public static void close() {} }
EOF_API
  cat > "$W/src/achates/cli/B18.java" <<'EOF_B18'
package achates.cli;
import achates.conformance.Harness;
import achates.conformance.OpResult;
final class B18Ok {          // opens, invokes its one target, closes (in the normal path and in the handler): as declared
  static OpResult operation(Harness h, String n) { Bracket18Api.open(); try { return h.runOperation(n); } finally { Bracket18Api.close(); } }
}
final class B18NoOpen {      // declared bracketing, opens nothing: a declaration B's class file does not bear out
  static OpResult operation(Harness h, String n) { return h.runOperation(n); }
}
final class B18Undeclared {  // opens a bracket and is not declared: a bracketing method the declaration does not name
  static OpResult operation(Harness h, String n) { Bracket18Api.open(); try { return h.runOperation(n); } finally { Bracket18Api.close(); } }
}
final class B18Late {        // the target before the bracket opens
  static OpResult operation(Harness h, String n) { OpResult r = h.runOperation(n); Bracket18Api.open(); Bracket18Api.close(); return r; }
}
EOF_B18
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$W/src/achates/cli/Bracket18Api.java" "$W/src/achates/cli/B18.java"; expect "the API stand-in and the four shapes compile" 0 "$?"
  API='achates/cli/Bracket18Api.open()V,achates/cli/Bracket18Api.close()V'
  decl() { echo "achates/cli/$1.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;=achates/conformance/Harness.runOperation"; }
  for c in B18Ok B18NoOpen B18Undeclared B18Late; do mkdir -p "$W/$c"; pj "$LIB/cli-0.1.0.jar" "$W/$c/cli-0.1.0.jar" --add "achates/cli/Bracket18Api.class=$W/cls/achates/cli/Bracket18Api.class" --add "achates/cli/$c.class=$W/cls/achates/cli/$c.class"; done
  listing --bracketing "$(decl B18Ok)" --bracket-api "$API" $OTHERS "$W/B18Ok/cli-0.1.0.jar" > "$W/ok.out"; x=$?; stopline "$W/ok.out"
  expect "B18Ok declared, with the API: exit; its invoke allowed as a bracketing method's" "0 1" "$x $(grep -c '^allowed (a bracketing.*	achates/cli/B18Ok	' "$W/ok.out")"
  listing --bracketing "$(decl B18NoOpen)" --bracket-api "$API" $OTHERS "$W/B18NoOpen/cli-0.1.0.jar" > "$W/no.out"; x=$?; stopline "$W/no.out"
  expect "B18NoOpen declared, with the API: exit; the stop (opens at [], the target at [k])" "2 1" "$x $(grep -c '^STOP: the bracketing method achates/cli/B18NoOpen.operation.* does not open its bracket once before its one invoke of its target and close it after (opens at \[\], the target at \[[0-9]*\], closes at \[\])$' "$W/no.out")"
  listing --bracket-api "$API" $OTHERS "$W/B18Undeclared/cli-0.1.0.jar" > "$W/un.out"; x=$?; stopline "$W/un.out"
  expect "B18Undeclared, nothing declared, with the API: exit; the stop" "2 1" "$x $(grep -c '^STOP: achates/cli/B18Undeclared.operation.* opens a bracket (achates/cli/Bracket18Api.open) and is not declared bracketing$' "$W/un.out")"
  listing --bracketing "$(decl B18Late)" --bracket-api "$API" $OTHERS "$W/B18Late/cli-0.1.0.jar" > "$W/late.out"; x=$?; stopline "$W/late.out"
  expect "B18Late declared, with the API: exit; the stop (the target before the open)" "2 1" "$x $(grep -c '^STOP: the bracketing method achates/cli/B18Late.operation.* does not open its bracket once' "$W/late.out")"
  listing --bracketing "$(decl B18NoOpen)" $OTHERS "$W/B18NoOpen/cli-0.1.0.jar" > "$W/no2.out"; x=$?
  expect "B18NoOpen declared, without the API (round 17's reading: the declaration held to itself): exit; its invoke allowed (what N78 found)" "0 1" "$x $(grep -c '^allowed (a bracketing.*	achates/cli/B18NoOpen	' "$W/no2.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
r17r)
  echo "== r17r: the reviewer's a4 and r16 shapes (probes17r.sh) against round 18's checks; host load $(hostload)"; t0=$(date +%s)
  W=$S/r17r; mkdir -p "$W/a4" "$W/sub" "$W/mr"; P=$(ls "$LIB"/picocli-*.jar); PN=$(basename "$P")
  printf 'r18' > "$W/a4/other.bin"; pj "$P" "$W/a4/$PN" --replace "META-INF/versions/9/module-info.class=$W/a4/other.bin"; plib "$W/a4/lib" "$LIB/cli-0.1.0.jar" "$PN=$W/a4/$PN"
  keycode "$LIB" "$W/a4/lib" > "$W/a4/k.out" 2>&1; x=$?; stopline "$W/a4/k.out"
  expect "a4: K (a) on picocli's versioned entry with other bytes: exit; the DIFF; last line" "1 1 K: 1 differences" "$x $(grep -c "^DIFF $PN!META-INF/versions/9/module-info.class: bytes" "$W/a4/k.out") $(tail -n 1 "$W/a4/k.out")"
  listing $(ls "$W/a4/lib"/*.jar | grep -v '/cli-0.1.0.jar$') "$W/a4/lib/cli-0.1.0.jar" > "$W/a4/l.out"; expect "a4: the listing (picocli is not a loaded jar): exit; stops" "0 0" "$? $(grep -c '^STOP' "$W/a4/l.out")"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" judge "$LIB/cli-0.1.0.jar" "$W/sub" > /dev/null; expect "Sub16 judge written" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/sub.jar" --replace "achates/cli/EvidenceJudge.class=$W/sub/achates/cli/EvidenceJudge.class" --add "achates/cli/Judge16.class=$W/sub/achates/cli/Judge16.class"; plib "$W/libsub" "$W/sub.jar"
  listing $OTHERS "$W/libsub/cli-0.1.0.jar" > "$W/ls.out"; x=$?; stopline "$W/ls.out"
  expect "F36 (Sub16 judge): the listing: exit; stops; the one on the owner" "2 1 1" "$x $(grep -c '^STOP' "$W/ls.out") $(grep -c '^STOP: the target achates/cli/EvidenceJudge.run.s owner is not a final class' "$W/ls.out")"
  shape "$LIB" "$W/libsub" "$S/decl-none.txt" > "$W/ss.out" 2>&1; x=$?; stopline "$W/ss.out"
  expect "F36: the shape half: exit; DIFF lines; the stop" "2 2 1" "$x $(grep -c '^DIFF' "$W/ss.out") $(grep -c '^STOP: achates/cli/EvidenceJudge is not a final class' "$W/ss.out")"
  keycode "$LIB" "$W/libsub" > "$W/ks.out" 2>&1; x=$?; keepcode "$LIB" "$W/libsub" > "$W/cs.out" 2>&1; y=$?
  expect "F36: K (a) and the keep half (neither holds the flags: the shape half's): exits; last lines" "0 0 K: the code that the keys hash is the same K (c), keep code: the same" "$x $y $(tail -n 1 "$W/ks.out") $(tail -n 1 "$W/cs.out")"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" mr "$LIB/cli-0.1.0.jar" "$W/mr.jar" > /dev/null; expect "Sub16 mr written" 0 "$?"; plib "$W/libmr" "$W/mr.jar"
  listing $OTHERS "$W/libmr/cli-0.1.0.jar" > "$W/lm.out"; x=$?; stopline "$W/lm.out"
  expect "F37 (Sub16 mr): the listing: exit; stops" "2 3" "$x $(grep -c '^STOP' "$W/lm.out")"
  keycode "$LIB" "$W/libmr" > "$W/km.out" 2>&1; x=$?; stopline "$W/km.out"; expect "F37: K (a): exit; stops" "2 3" "$x $(grep -c '^STOP' "$W/km.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
trace)
  echo "== trace: every check and prototype under the tracer of file opens; what each opened, by kind, against the table; host load $(hostload)"; t0=$(date +%s)
  T=$S/trace; mkdir -p "$T"; BLIB=$S/blib; cp -r "$LIB" "$BLIB"; BOTHERS=$(ls "$BLIB"/*.jar | grep -v '/cli-0.1.0.jar$')
  OWN=(--own "$R11" --own "$R14" --own "$R15" --own "$R16" --own "$R17" --own "$here" --own "$CO/tests/fixtures/review/M5-mutdeep-f2")
  MASKS=(--mask worktree="$CO" --mask scratch="$S" --mask jdk="$JDK" --mask toolchain="$ELAN" --mask S2="$SHARED" --mask repo="$REPO" --mask cache="$(dirname "$SHARED")" --limit "${LIMIT:-25}")
  tr() {   # tr <name> [kinds18 options]... -- <command>: the command under the tracer; its opens by kind
    local name=$1 t1; shift; local extra=(); while [ "$1" != "--" ]; do extra+=("$1"); shift; done; shift; t1=$(date +%s)
    python3 -B "$here/opens18.py" --record "$T/$name.rec" -- "$@" > "$T/$name.out" 2> "$T/$name.err"; TR_RC=$?
    python3 -B "$here/kinds18.py" --record "$T/$name.rec" --co "$CO" --scratch "$S" --jdk "$JDK" --toolchain "$ELAN" --shared "$SHARED" "${OWN[@]}" "${MASKS[@]}" "${extra[@]}" > "$T/$name.kinds"; TR_KC=$?
    echo "   -- $name (exit $TR_RC, $(( $(date +%s) - t1 )) s, $(grep -c . "$T/$name.rec") records): $(grep '^kinds:' "$T/$name.kinds")"
    echo "      $(grep '^source-text:' "$T/$name.kinds"); $(grep '^programs:' "$T/$name.kinds")"
    grep -v '^kinds:\|^source-text:\|^programs:' "$T/$name.kinds" | sed 's/^/      /'
  }
  kinds_of() { sed -n 's/^kinds: //p' "$T/$1.kinds" | sed -E 's/ [0-9]+//g'; }
  row() {   # row <name> <the table's kinds> <exit>: the check's row of the table, and no source text of the worktree
    expect "$1: what it opened, by kind (the table's row)" "$2" "$(kinds_of "$1")"
    expect "$1: source text of the worktree opened or attempted; its exit" "source-text: 0 opened, 0 attempted; exit $3" "$(grep '^source-text:' "$T/$1.kinds"); exit $TR_RC"
  }
  mb=$(git -C "$CO" merge-base main HEAD)
  tr listing --a "$LIB" --b "$BLIB" -- python3 -B "$here/refs18.py" --nests-jar "$LIB/cli-0.1.0.jar" --nests-declared "$DECLARED" $BOTHERS "$BLIB/cli-0.1.0.jar"
  row listing "A-jars B-jars directories own-code system" 0
  tr reader --a "$LIB" -- python3 -B "$here/nests18.py" "$LIB/cli-0.1.0.jar" "$DECLARED"
  row reader "A-jars directories own-code system" 0
  tr reflective --b "$BLIB" -- python3 -B "$R14/refs14.py" --reflective "$BLIB"/*.jar
  row reflective "B-jars directories own-code system" 0
  tr ka --a "$LIB" --b "$BLIB" -- "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM" "$here/KeyCode18.java" "$LIB" "$BLIB" "$DECLARED" "$READER"
  row ka "A-jars B-jars directories jdk own-code system" 0
  tr kbgit -- git -C "$CO" diff --name-only "$mb" HEAD
  row kbgit "directories git system" 0
  cp "$T/kbgit.out" "$T/paths.txt"
  tr kb --declared "$T/paths.txt" -- bash "$here/kb18.sh" "$T/paths.txt"
  row kb "declared own-code system" 0
  tr shape --a "$LIB" --b "$BLIB" --declared "$S/decl-none.txt" -- "${ENV[@]}" "$JDK/bin/java" --class-path "$LIB/asm-9.10.1.jar" "$R17/Shape17.java" "$LIB" "$BLIB" "$S/decl-none.txt"
  row shape "A-jars B-jars declared directories jdk own-code system" 0
  tr keep --a "$LIB" --b "$BLIB" -- "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$here/KeepCode18.java" "$LIB" "$BLIB" "$DECLARED" "$READER"
  row keep "A-jars B-jars directories jdk own-code system" 0
  printf '%s\n' 'conformance --ops all --profile quick' 'diff --method all --profile smoke' 'evidence --all' > "$T/gate"
  printf '%s\n' 'conformance --root <root> --cases <cases> --ops ishl --profile smoke --mutation-rows --jobs 2 --cache-below <below>' 'evidence --all --profile deep --show 3 --mutation-rows' > "$T/ok"
  tr control --declared "$T/gate" --declared "$T/ok" -- python3 -B "$R16/control16.py" "$T/gate" "$T/ok"
  row control "declared directories own-code system" 0
  export S CO
  tr hitc --root "$S/root" -- bash "$here/proto18.sh" hitc
  row hitc "class-files directories install jdk own-code scratch system" 0
  tr k0copy --copy "$S/k0/copy" -- bash "$here/proto18.sh" k0copy
  row k0copy "copy-git copy-other copy-scripts copy-source-text directories git install own-code system" 0
  tr k0list --copy "$S/k0/copy" -- bash "$here/proto18.sh" k0list
  row k0list "copy-git copy-other copy-scripts copy-source-text directories jdk own-code scratch store system toolchain" 0
  sed 's/^/      /' "$T/k0list.out"
  for k in k1 k2 k4; do
    tr $k -- bash "$here/proto18.sh" $k
    row $k "checkout-scripts class-files directories install jdk own-code scratch store system" 0
    sed 's/^/      /' "$T/$k.out"
  done
  tr k3 --root "$S/root" -- bash "$here/proto18.sh" k3
  row k3 "class-files directories install jdk own-code scratch store system tmp toolchain tree-other tree-source-text" 0
  sed 's/^/      /' "$T/k3.out"
  tr k5 --root "$S/root" -- bash "$here/proto18.sh" k5
  row k5 "class-files directories install jdk own-code scratch store system" 0
  sed 's/^/      /' "$T/k5.out"
  tr pass --root "$S/root" -- bash "$here/proto18.sh" pass
  row pass "class-files directories install jdk own-code scratch store system tmp toolchain tree-other tree-source-text" 0
  sed 's/^/      /' "$T/pass.out"
  expect "the prototypes' verdicts under the tracer, as P42 recorded them: K0, K1, K2, K4, K3, K5d, the pass" "8 0 0 0|2 1|0 0 1 0|0 0 1 1 0|26 0|5 0|0" \
    "$(sed -nE 's/^K0: t0.s route listed: ([0-9]+) lines; the stub.s log ([0-9]+); its store by the gate memo.s pattern: exit ([0-9]+); its scratch outside the store, the exact layout: exit ([0-9]+); .*/\1 \2 \3 \4/p' "$T/k0list.out")|$(sed -nE 's/^K1: .*exit ([0-9]+); lines ([0-9]+); entries kept ([0-9]+)$/\2 \3/p' "$T/k1.out")|$(sed -nE 's/^K2: A.s line exit ([0-9]+), then B.s over a copy of S_A exit ([0-9]+); S_A.s entries ([0-9]+); the walks compared whole: exit ([0-9]+)$/\1 \2 \3 \4/p' "$T/k2.out")|$(sed -nE 's/^K4: A.s line exit ([0-9]+), B.s exit ([0-9]+), each into a new store \(([0-9]+) and ([0-9]+) entries\); the walks compared whole: exit ([0-9]+)$/\1 \2 \3 \4 \5/p' "$T/k4.out")|$(sed -nE 's/^K3 .*: exit [0-9]+; ([0-9]+) ok, ([0-9]+) BAD$/\1 \2/p' "$T/k3.out")|$(sed -nE 's/^K5d .*: exit [0-9]+; ([0-9]+) ok, ([0-9]+) BAD$/\1 \2/p' "$T/k5.out")|$(sed -nE 's/^the pass .*: exit ([0-9]+)$/\1/p' "$T/pass.out")"
  expect "every traced check and prototype: source text of the worktree opened; S2 (the shared cache) opened; the reader opened by the listing, K (a) and the keep half" "0 0 3" \
    "$(cat "$T"/*.kinds | sed -n 's/^source-text: \([0-9]*\) opened.*/\1/p' | awk '{ s += $1 } END { print s }') $(cat "$T"/*.kinds | grep -c '^shared-cache:') $(grep -l 'nests18.py' "$T/listing.kinds" "$T/ka.kinds" "$T/keep.kinds" | wc -l)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
plant)
  echo "== plant: a reader that opens source text, and the trace's comparison on it; host load $(hostload)"; t0=$(date +%s)
  W=$S/plant; T=$W; mkdir -p "$W"; BLIB=$S/blib; [ -d "$BLIB" ] || cp -r "$LIB" "$BLIB"
  OWN=(--own "$R11" --own "$R14" --own "$R15" --own "$R16" --own "$R17" --own "$here" --own "$CO/tests/fixtures/review/M5-mutdeep-f2")
  MASKS=(--mask worktree="$CO" --mask scratch="$S" --mask jdk="$JDK" --mask toolchain="$ELAN" --mask S2="$SHARED" --mask repo="$REPO" --mask cache="$(dirname "$SHARED")" --limit "${LIMIT:-25}")
  tr() { local name=$1; shift; local extra=(); while [ "$1" != "--" ]; do extra+=("$1"); shift; done; shift
    python3 -B "$here/opens18.py" --record "$T/$name.rec" -- "$@" > "$T/$name.out" 2> "$T/$name.err"; TR_RC=$?
    python3 -B "$here/kinds18.py" --record "$T/$name.rec" --co "$CO" --scratch "$S" --jdk "$JDK" --toolchain "$ELAN" --shared "$SHARED" "${OWN[@]}" "${MASKS[@]}" "${extra[@]}" > "$T/$name.kinds"; TR_KC=$?
    echo "   -- $name (exit $TR_RC): $(grep '^kinds:' "$T/$name.kinds"); $(grep '^source-text:' "$T/$name.kinds")"
    grep -A3 '^source-text: [0-9]* paths' "$T/$name.kinds" | sed 's/^/      /'
  }
  red() { expect "$1: the trace's comparison (source text opened; kinds18's exit)" "yes 1" "$([ "$(sed -n 's/^source-text: \([0-9]*\) opened.*/\1/p' "$T/$2.kinds")" -gt 0 ] && echo yes || echo no) $TR_KC"; }
  tr keep11 --a "$LIB" --b "$BLIB" -- "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$R11/KeepCode11.java" "$LIB" "$BLIB" "$CO"
  red "round 11's keep half (nests(Path): every .java beneath frontend/cli/src/main/java)" keep11
  sed -e 's/^public class KeepCode18 {/public class Plant18Keep {/' -e "s|^    Path reader = Path.of(args\[3\]);|    Path reader = Path.of(args[3]); Files.readString(Path.of(\"$CO/frontend/cli/src/main/java/achates/cli/ExtractionMemo.java\"));|" "$here/KeepCode18.java" > "$W/Plant18Keep.java"
  expect "a copy of the keep half with one read of ExtractionMemo.java added: the line" 1 "$(grep -c 'Files.readString(Path.of("' "$W/Plant18Keep.java")"
  tr keep18 --a "$LIB" --b "$BLIB" -- "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$W/Plant18Keep.java" "$LIB" "$BLIB" "$DECLARED" "$READER"
  red "the keep half with one source read added (its verdict unchanged: exit $TR_RC)" keep18
  cp "$here/classfile18.py" "$here/nests18.py" "$W/"; sed "s|^def listing(argv):|def listing(argv):\n    open(\"$CO/versions.toml\").read()|" "$here/refs18.py" > "$W/plant18refs.py"
  sed -i "s|os.path.join(os.path.dirname(os.path.abspath(__file__)), \"..\", \"m5-mutdeep-f2-r14\")|\"$R14\"|" "$W/plant18refs.py" "$W/classfile18.py"
  tr refs18 --a "$LIB" --b "$BLIB" -- python3 -B "$W/plant18refs.py" --nests-jar "$LIB/cli-0.1.0.jar" --nests-declared "$DECLARED" $(ls "$BLIB"/*.jar | grep -v '/cli-0.1.0.jar$') "$BLIB/cli-0.1.0.jar"
  red "the listing with one read of versions.toml added (its verdict unchanged: exit $TR_RC)" refs18
  sed "s|^bad=0|bad=0; cat \"$CO/PLAN.md\" > /dev/null|" "$here/kb18.sh" > "$W/plant18kb.sh"; git -C "$CO" diff --name-only "$(git -C "$CO" merge-base main HEAD)" HEAD > "$W/paths.txt"
  tr kb --declared "$W/paths.txt" -- bash "$W/plant18kb.sh" "$W/paths.txt"
  red "K (b) with one read of PLAN.md added (its verdict unchanged: exit $TR_RC)" kb
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
for f in $(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '$3 ~ /^hsperfdata_[^\/]+\/[0-9]+$/ { print $3 }'); do p=${f##*/}; [ -d "/proc/$p" ] || rm -f "/tmp/$f"; done
left=$(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r18-|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
expect "left in /tmp by this run" 0 "$left"
python3 -B "$R15/scan15.py" since /dev/shm "$S/shm.start" > /dev/null; a=$?; python3 -B "$R15/scan15.py" since /dev/mqueue "$S/mq.start" > /dev/null; b=$?
expect "left in /dev/shm or /dev/mqueue" "0 0" "$a $b"
echo "probes18: $bad BAD"
exit $((bad > 0))
