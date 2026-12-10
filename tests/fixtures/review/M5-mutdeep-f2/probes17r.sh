#!/usr/bin/env bash
# Round 17's reviewer probes (M5-mutdeep-f2, step 0, the person's fourteenth; decision "M5-mutdeep-f2, round 17's form"). Each section
# runs in the foreground, in a clean environment, into a new scratch directory beneath the worktree's build/; no Gradle, no Lean build, no
# mutant run, nothing of /cache/achates, nothing in /tmp; /tmp, /dev/shm and /dev/mqueue are listed at the start and compared at the end
# (round 15's scan15.py). Every probe is a byte-level reading of a jar or a class file, or one JVM loading one class.
#   keep   F39: K (c)'s keep half (round 11's KeepCode11, which round 17 keeps "unchanged beside its new shape half") reads the nest set
#          from B's source text: F38's comment, "// nestHash(EvidenceJudge.class)" in a copy of B's CLI sources, empties M (the keep methods
#          are EvidenceJudge.read, run and write), and a B whose EvidenceJudge.run has a nop inserted (tools/Keep17.java) passes K (c)'s
#          keep half (exit 0) where without the comment it is red; the listing, K (a) and the shape half pass the plant either way
#   synth  a bracketing method with a Synthetic attribute (JVMS 4.7.8) in place of ACC_SYNTHETIC (tools/synth17.py on round 16's
#          Bracket16): the JVM says synthetic (tools/Synth17.java); the listing, which reads the flags, allows its invoke; the shape half,
#          built on ASM, which folds the attribute into ACC_SYNTHETIC, stops: the shape is held (a note, not a finding)
#   a4     row A4's own plant (the table has none): a versioned entry of a multi-release third-party jar (picocli's
#          META-INF/versions/9/module-info.class) with other bytes: K (a) red, the listing does not read the jar
#   mf     the CLI jar with no manifest at all: the listing and K (a) pass, the JVM loads (nothing reads an attribute: a note); a jar
#          whose local header names an entry differently from its central directory: the listing ends in a traceback (exit 1, not a stop's 2),
#          K (a) passes and the JVM loads the central directory's name (a note)
#   r16    round 16's F36 and F37 shapes (tools/Sub16.java judge and mr) against round 17's checks, from here: each a stop
#   bash tests/fixtures/review/M5-mutdeep-f2/probes17r.sh [keep synth a4 mf r16]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd); R17=$CO/docs/notes/m5-mutdeep-f2-r17; R16=$CO/docs/notes/m5-mutdeep-f2-r16; R15=$CO/docs/notes/m5-mutdeep-f2-r15
R11=$CO/docs/notes/m5-mutdeep-f2-r11; REV=$here/tools
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
mkdir -p "$CO/build"
S=$(mktemp -d "$CO/build/r17rev.XXXXXX")
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(keep synth a4 mf r16)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
python3 -B "$R15/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$R15/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$R15/scan15.py" start /dev/mqueue "$S/mq.start"
cleanup() { chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"; }
trap cleanup EXIT
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
ASM="$LIB/asm-9.10.1.jar:$LIB/asm-tree-9.10.1.jar"
DECLARED=GoldenIr,Lifting,PackagePlan,DocumentDerivation,ExtractionMemo,NodeFailures,NearMissCommand
listing() { python3 -B "$R17/refs17.py" --nests-jar "$LIB/cli-0.1.0.jar" --nests-declared "$DECLARED" "$@"; }
keycode() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM" "$R17/KeyCode17.java" "$@"; }
shape() { "${ENV[@]}" "$JDK/bin/java" --class-path "$LIB/asm-9.10.1.jar" "$R17/Shape17.java" "$@"; }
keepcode() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$R11/KeepCode11.java" "$@"; }
pj() { python3 -B -W ignore "$R17/plant17.py" jar "$@"; }
load() { "${ENV[@]}" "$JDK/bin/java" -cp "$1:$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" "$R17/Load17.java" "$2" 2>&1 | tail -n 1; }
plib() {   # plib <dir> <cli jar> [<name>=<jar>]...: the install's jars linked beside a planted CLI jar (and other planted jars by name)
  local d=$1 j; mkdir -p "$d"; for j in $OTHERS; do ln -s "$j" "$d/"; done; ln -s "$2" "$d/cli-0.1.0.jar"; shift 2
  for j in "$@"; do ln -sfn "${j#*=}" "$d/${j%%=*}"; done; }
stopline() { grep -E "^(STOP|DIFF)" "$1" | sed 's/^/      /' | mask; }
hostload() { cut -d' ' -f1 /proc/loadavg; }
NESTS=$CO/frontend/cli/src/main/java
printf '%s\n' 'class achates/cli/Bracket16 0x0030 java/lang/Object -' 'method achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; 0x0008' > "$S/decl.txt"
: > "$S/decl-none.txt"
BR16='achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;=achates/conformance/Harness.runOperation'

for sec in "${secs[@]}"; do case $sec in
keep)
  echo "== keep (F39): K (c)'s keep half reads the nest set from B's source text; host load $(hostload)"; t0=$(date +%s)
  W=$S/keep; mkdir -p "$W/cls" "$W/co/frontend/cli/src/main"
  keepcode "$LIB" "$LIB" "$CO" > "$W/k0.out" 2>&1; x=$?
  expect "KeepCode11 on the install against itself, the worktree as B's checkout: exit; M's methods (EvidenceJudge.read, run, write)" "0 3" "$x $(grep '^M, by rule' "$W/k0.out" | grep -o 'achates\.cli\.EvidenceJudge\.' | wc -l)"
  cp -r "$NESTS" "$W/co/frontend/cli/src/main/java"
  printf '%s\n' '// nestHash(EvidenceJudge.class)' >> "$W/co/frontend/cli/src/main/java/achates/cli/MutationRows.java"
  keepcode "$LIB" "$LIB" "$W/co" > "$W/k1.out" 2>&1; x=$?
  expect "the same with F38's comment in a copy of B's sources (one line, MutationRows.java): exit; M's methods; the M line" "0 0 M, by rule, in B: []" "$x $(grep '^M, by rule' "$W/k1.out" | grep -o 'achates\.cli\.EvidenceJudge\.' | wc -l) $(grep '^M, by rule' "$W/k1.out")"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Keep17.java" "$LIB/cli-0.1.0.jar" "$W/cls" | mask | sed 's/^/      /'
  pj "$LIB/cli-0.1.0.jar" "$W/cli-0.1.0.jar" --replace "achates/cli/EvidenceJudge.class=$W/cls/achates/cli/EvidenceJudge.class"; plib "$W/lib" "$W/cli-0.1.0.jar"
  expect "the JVM loads the planted EvidenceJudge" "loaded achates.cli.EvidenceJudge, 24 declared methods" "$(load "$W/cls" achates.cli.EvidenceJudge)"
  keepcode "$LIB" "$W/lib" "$CO" > "$W/k2.out" 2>&1; x=$?; stopline "$W/k2.out"
  expect "KeepCode11, B the planted jar, the worktree as checkout: exit; DIFF lines (run's instruction 0: A's first instruction, B's nop)" "1 1" "$x $(grep -c '^DIFF achates.cli.EvidenceJudge.run' "$W/k2.out")"
  keepcode "$LIB" "$W/lib" "$W/co" > "$W/k3.out" 2>&1; x=$?
  expect "KeepCode11, B the planted jar, the checkout with the comment: exit; DIFF lines; last line" "0 0 K (c), keep code: the same" "$x $(grep -c '^DIFF' "$W/k3.out") $(tail -n 1 "$W/k3.out")"
  listing $OTHERS "$LIB/cli-0.1.0.jar" > "$W/l0.out"; listing $OTHERS "$W/cli-0.1.0.jar" > "$W/l1.out"; x=$?
  expect "the listing on the planted jar: exit; its counts line equal to the install's" "0 yes" "$x $([ "$(grep '^counts' "$W/l0.out")" = "$(grep '^counts' "$W/l1.out")" ] && echo yes || echo no)"
  keycode "$LIB" "$W/lib" "$DECLARED" > "$W/ka.out" 2>&1; x=$?
  expect "K (a) (KeyCode17) on the planted jar: exit; last line" "0 K: the code that the keys hash is the same" "$x $(tail -n 1 "$W/ka.out")"
  shape "$LIB" "$W/lib" "$S/decl-none.txt" > "$W/sh.out" 2>&1; x=$?
  expect "K (c)'s shape half on the planted jar: exit; last line" "0 K (c), the shapes: the same, every condition holds" "$x $(tail -n 1 "$W/sh.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
synth)
  echo "== synth: a bracketing method with a Synthetic attribute in place of ACC_SYNTHETIC; host load $(hostload)"; t0=$(date +%s)
  W=$S/synth; mkdir -p "$W/cls" "$W/cls2/achates/cli"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$R16/Plants16.java"; expect "Bracket16 compiled from round 16's Plants16.java" 0 "$?"
  python3 -B "$REV/synth17.py" "$W/cls/achates/cli/Bracket16.class" "$W/cls2/achates/cli/Bracket16.class" operation '(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;' | sed 's/^/      /'
  cp "$W/cls/achates/cli/Bracket16\$Inner.class" "$W/cls2/achates/cli/"
  expect "the JVM on the unpatched Bracket16.operation(Harness,String)" "operation 2 parameters: modifiers 0x8 synthetic=false bridge=false static" "$("${ENV[@]}" "$JDK/bin/java" -cp "$W/cls:$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" "$REV/Synth17.java" achates.cli.Bracket16 operation 2>&1 | grep '2 parameters')"
  expect "the JVM on the patched one (the Synthetic attribute, flags 0x0008): synthetic" "operation 2 parameters: modifiers 0x1008 synthetic=true bridge=false static" "$("${ENV[@]}" "$JDK/bin/java" -cp "$W/cls2:$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" "$REV/Synth17.java" achates.cli.Bracket16 operation 2>&1 | grep '2 parameters')"
  pj "$LIB/cli-0.1.0.jar" "$W/cli-0.1.0.jar" --add "achates/cli/Bracket16.class=$W/cls2/achates/cli/Bracket16.class" --add "achates/cli/Bracket16\$Inner.class=$W/cls2/achates/cli/Bracket16\$Inner.class"; plib "$W/lib" "$W/cli-0.1.0.jar"
  listing --bracketing "$BR16" $OTHERS "$W/cli-0.1.0.jar" > "$W/l.out"; x=$?; stopline "$W/l.out"
  expect "the listing with Bracket16.operation declared bracketing: exit; its invoke allowed; synthetic noted on the line" "0 1 0" "$x $(grep -c '^allowed (a bracketing.*	achates/cli/Bracket16	operation(Lachates/conformance/Harness;Ljava/lang/String;)' "$W/l.out") $(grep -c '^allowed (a bracketing.*\[synthetic\]' "$W/l.out")"
  shape "$LIB" "$W/lib" "$S/decl.txt" > "$W/sh.out" 2>&1; x=$?; stopline "$W/sh.out"
  expect "K (c)'s shape half against the declaration (access 0x0008; ASM folds a Synthetic attribute into ACC_SYNTHETIC): exit; the stop; 'as declared' lines (the class)" "2 1 1" "$x $(grep -c '^STOP: the bracketing method achates/cli/Bracket16.operation.* is a bridge or synthetic method' "$W/sh.out") $(grep -c 'as declared' "$W/sh.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
a4)
  echo "== a4: row A4's own plant, a versioned entry of picocli's jar with other bytes; host load $(hostload)"; t0=$(date +%s)
  W=$S/a4; mkdir -p "$W"; P=$(ls "$LIB"/picocli-*.jar); PN=$(basename "$P")
  printf 'r17' > "$W/other.bin"
  pj "$P" "$W/$PN" --replace "META-INF/versions/9/module-info.class=$W/other.bin"; plib "$W/lib" "$LIB/cli-0.1.0.jar" "$PN=$W/$PN"
  keycode "$LIB" "$W/lib" "$DECLARED" > "$W/ka.out" 2>&1; x=$?; stopline "$W/ka.out"
  expect "K (a): exit; the DIFF on the versioned entry's bytes; last line" "1 1 K: 1 differences" "$x $(grep -c "^DIFF $PN!META-INF/versions/9/module-info.class: bytes" "$W/ka.out") $(tail -n 1 "$W/ka.out")"
  listing $(ls "$W/lib"/*.jar | grep -v '/cli-0.1.0.jar$') "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?
  expect "the listing with the planted picocli among the jars (not a loaded jar: no achates/ entry): exit; stops" "0 0" "$x $(grep -c '^STOP' "$W/l.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
mf)
  echo "== mf: a CLI jar with no manifest; a local header naming an entry differently from the central directory; host load $(hostload)"; t0=$(date +%s)
  W=$S/mf; mkdir -p "$W"
  pj "$LIB/cli-0.1.0.jar" "$W/nomf.jar" --drop META-INF/MANIFEST.MF; plib "$W/lib1" "$W/nomf.jar"
  expect "no manifest: entries beneath META-INF/ left" 0 "$(unzip -l "$W/nomf.jar" | grep -c 'META-INF/MANIFEST')"
  listing $OTHERS "$W/lib1/cli-0.1.0.jar" > "$W/l1.out"; x=$?; keycode "$LIB" "$W/lib1" "$DECLARED" > "$W/k1.out" 2>&1; y=$?
  expect "the listing and K (a) on it: exits; K (a)'s last line; the JVM" "0 0 K: the code that the keys hash is the same loaded achates.cli.EvidenceJudge, 24 declared methods" "$x $y $(tail -n 1 "$W/k1.out") $(load "$W/nomf.jar" achates.cli.EvidenceJudge)"
  cp "$LIB/cli-0.1.0.jar" "$W/loc.jar"
  python3 - "$W/loc.jar" <<'EOF_PY'
import struct, sys, zipfile
p = sys.argv[1]
with zipfile.ZipFile(p) as z: off = z.getinfo("achates/cli/EvidenceJudge.class").header_offset
d = bytearray(open(p, "rb").read())
assert d[off:off + 4] == b"PK\x03\x04"
nlen = struct.unpack_from("<H", d, off + 26)[0]
name = bytes(d[off + 30:off + 30 + nlen]); assert name == b"achates/cli/EvidenceJudge.class", name
d[off + 30:off + 30 + nlen] = b"achates/cli/EvidenceJudgf.class"
open(p, "wb").write(d)
print("      loc.jar: the local header of achates/cli/EvidenceJudge.class renamed to achates/cli/EvidenceJudgf.class; the central directory unchanged")
EOF_PY
  plib "$W/lib2" "$W/loc.jar"
  listing $OTHERS "$W/lib2/cli-0.1.0.jar" > "$W/l2.out" 2> "$W/l2.err"; x=$?; keycode "$LIB" "$W/lib2" "$DECLARED" > "$W/k2.out" 2>&1; y=$?
  expect "the listing: exit (a traceback, not a stop); its last stderr line's exception; K (a): exit; the JVM (the central directory's name)" "1 zipfile.BadZipFile 0 loaded achates.cli.EvidenceJudge, 24 declared methods" \
    "$x $(tail -n 1 "$W/l2.err" | cut -d: -f1) $y $(load "$W/loc.jar" achates.cli.EvidenceJudge)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
r16)
  echo "== r16: round 16's F36 and F37 shapes against round 17's checks; host load $(hostload)"; t0=$(date +%s)
  W=$S/r16; mkdir -p "$W/sub" "$W/mr"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" judge "$LIB/cli-0.1.0.jar" "$W/sub" > /dev/null; expect "Sub16 judge written" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/sub.jar" --replace "achates/cli/EvidenceJudge.class=$W/sub/achates/cli/EvidenceJudge.class" --add "achates/cli/Judge16.class=$W/sub/achates/cli/Judge16.class"; plib "$W/libsub" "$W/sub.jar"
  listing $OTHERS "$W/libsub/cli-0.1.0.jar" > "$W/ls.out"; x=$?; stopline "$W/ls.out"
  expect "F36: the listing: exit; stops; the one on the owner" "2 1 1" "$x $(grep -c '^STOP' "$W/ls.out") $(grep -c '^STOP: the target achates/cli/EvidenceJudge.run.s owner is not a final class' "$W/ls.out")"
  shape "$LIB" "$W/libsub" "$S/decl-none.txt" > "$W/ss.out" 2>&1; x=$?; stopline "$W/ss.out"
  expect "F36: the shape half: exit; DIFF lines (the class's flags, run's flags); the stop" "2 2 1" "$x $(grep -c '^DIFF' "$W/ss.out") $(grep -c '^STOP: achates/cli/EvidenceJudge is not a final class' "$W/ss.out")"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" mr "$LIB/cli-0.1.0.jar" "$W/mr.jar" > /dev/null; expect "Sub16 mr written" 0 "$?"; plib "$W/libmr" "$W/mr.jar"
  listing $OTHERS "$W/libmr/cli-0.1.0.jar" > "$W/lm.out"; x=$?; stopline "$W/lm.out"
  expect "F37: the listing: exit; stops (the attribute, the two versioned entries)" "2 3" "$x $(grep -c '^STOP' "$W/lm.out")"
  keycode "$LIB" "$W/libmr" "$DECLARED" > "$W/km.out" 2>&1; x=$?; stopline "$W/km.out"
  expect "F37: K (a): exit; stops" "2 3" "$x $(grep -c '^STOP' "$W/km.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
for f in $(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '$3 ~ /^hsperfdata_[^\/]+\/[0-9]+$/ { print $3 }'); do p=${f##*/}; [ -d "/proc/$p" ] || rm -f "/tmp/$f"; done
left=$(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r17r?-|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
expect "left in /tmp by this run" 0 "$left"
python3 -B "$R15/scan15.py" since /dev/shm "$S/shm.start" > /dev/null; a=$?; python3 -B "$R15/scan15.py" since /dev/mqueue "$S/mq.start" > /dev/null; b=$?
expect "left in /dev/shm or /dev/mqueue" "0 0" "$a $b"
echo "probes17r: $bad BAD"
exit $((bad > 0))
