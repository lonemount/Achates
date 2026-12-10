#!/usr/bin/env bash
# Round 16's reviewer probes (M5-mutdeep-f2, step 0, the person's thirteenth; decision "M5-mutdeep-f2, round 16's form"). Each section runs
# in the foreground, in a clean environment, into a new scratch directory beneath the worktree's build/; no Gradle, no Lean build, no mutant
# run, nothing of /cache/achates; the tmp section makes one r16r- directory in /tmp and removes it; /tmp, /dev/shm and /dev/mqueue are
# listed at the start and compared at the end (round 15's scan15.py).
#   r16    the architect's probes16.sh, every section in one invocation (or R16_OUT=<file>: an earlier run of it), against its record
#          probes16.out, but loads, durations and the inode number
#   sub    F36: a Methodref whose class is a subclass of a target's owner (JVMS 5.4.3.3): EvidenceJudge made non-final with run non-private
#          (two flags no check holds), Judge16 extends it and invokes achates/cli/Judge16.run(<R's descriptor>): the listing lists nothing
#          of it (exit 0, the install's counts), K (a) the same, K (c) the same, and the JVM runs EvidenceJudge.run through it
#   mr     F37: a multi-release copy of a hashed class and of the keep code (META-INF/versions/9/..., Multi-Release: true): the JVM and the
#          key read the versioned bytes (nestHash(GoldenIr) moves), K (a) compares the base entries (the same), K (c) reads whichever entry
#          of the name the zip lists last (here the base: the same); the listing and ident16.py dup stop, by this_class, not by entry name
#   pair   a bracketing method invoking a second target, and one invoking its target twice: each invoke allowed (a note)
#   nest   the nest rule read from source text: a comment "nestHash(ConformanceCommand.class)" in a copy of B's CLI sources moves the class
#          to the hashed side of the listing and of K (a)'s pattern (a note: R's closure then refuses its callers)
#   tmp    F35, the reviewer's own shape: a line that keeps its store in S_B and a copy in /tmp: K4's walks equal (a leak, not a key move)
#   bash tests/fixtures/review/M5-mutdeep-f2/probes16r.sh [r16 sub mr pair nest tmp]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd); R16=$CO/docs/notes/m5-mutdeep-f2-r16; R15=$CO/docs/notes/m5-mutdeep-f2-r15; R14=$CO/docs/notes/m5-mutdeep-f2-r14
R11=$CO/docs/notes/m5-mutdeep-f2-r11; R9=$CO/docs/notes/m5-mutdeep-f2-r9; export R16
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
mkdir -p "$CO/build"
S=$(mktemp -d "$CO/build/r16rev.XXXXXX")
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g" -e "s#/tmp/r16r-[a-z]*\.[A-Za-z0-9]*#/tmp/r16r-<x>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(r16 sub mr pair nest tmp)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
python3 -B "$R15/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$R15/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$R15/scan15.py" start /dev/mqueue "$S/mq.start"
cleanup() { for d in /tmp/r16r-*; do [ -e "$d" ] && [ -O "$d" ] && rm -rf "$d"; done; chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"; }
trap cleanup EXIT
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
NESTS=$CO/frontend/cli/src/main/java
ASM="$LIB/asm-9.10.1.jar:$LIB/asm-tree-9.10.1.jar:$LIB/asm-util-9.10.1.jar"
keycode() { "${ENV[@]}" "$JDK/bin/java" "$R9/KeyCode.java" "$@"; }
keepcode() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM" "$R11/KeepCode11.java" "$@"; }
plib() {   # plib <dir> <cli jar>: the install's other jars linked beside a planted CLI jar
  mkdir -p "$1"; local j; for j in $OTHERS; do ln -s "$j" "$1/"; done; ln -s "$2" "$1/cli-0.1.0.jar"; }
norm() { sed -E 's/host load [0-9.]+/host load X/; s/^   [0-9]+ s$/   N s/; s/(reused \([0-9]+\)|new \([0-9, then]+\))/INODE/; /^# probes16.sh/d; /^exit [0-9]+$/d'; }

for sec in "${secs[@]}"; do case $sec in
r16)
  echo "== r16: the architect's probes16.sh against its record; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  if [ -n "${R16_OUT:-}" ]; then cp "$R16_OUT" "$S/p16.out"; echo "   (an earlier run, $R16_OUT)"; else bash "$R16/probes16.sh" > "$S/p16.out" 2>&1; echo "   exit $?"; fi
  expect "probes16.sh: BAD count; equal to its record but loads, durations and the inode number (differing lines)" "0 0" \
    "$(grep -c '   BAD' "$S/p16.out") $(diff <(norm < "$R16/probes16.out") <(norm < "$S/p16.out") | grep -c '^[<>]')"
  echo "   $(( $(date +%s) - t0 )) s" ;;
sub)
  echo "== sub (F36): a Methodref through a subclass of a target's owner; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/sub; mkdir -p "$W/cls" "$W/lib" "$W/store"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$here/tools/Sub16.java" judge "$LIB/cli-0.1.0.jar" "$W/cls"; expect "Sub16 judge: EvidenceJudge non-final, run non-private; Judge16 extends it" 0 "$?"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$W/cls:$LIB/*" "$here/tools/Drive16.java"; expect "Drive16 compiles against the plants" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar" && ( cd "$W/cls" && "$JDK/bin/jar" uf "$W/lib/cli-0.1.0.jar" achates ); expect "a copy of the CLI's jar with EvidenceJudge replaced and Judge16, Drive16 added" 0 "$?"
  python3 -B - "$W/cls/achates/cli/Judge16.class" <<'PY' > "$W/ref.out"
import sys; sys.dont_write_bytecode = True
sys.path.insert(0, sys.argv[0] if False else "")
import os; sys.path.insert(0, os.path.join(os.environ["R16"]))
import refs16
p = refs16.parse(open(sys.argv[1], "rb").read())
for name, desc, flags, how, t in refs16.references(p)[0]:
    if name == "go": print(name, how, "%s.%s%s" % t)
PY
  expect "Judge16.go's one reference, read by refs16.py's own reader: its class is Judge16, not the owner" "go invoke achates/cli/Judge16.run$(printf '(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lachates/evidence/MonitorRun$Options;)Lachates/evidence/MonitorRun$Result;')" "$(cat "$W/ref.out")"
  python3 -B "$R16/refs16.py" --nests "$NESTS" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?
  expect "refs16.py on the planted jar: exit; lines naming Judge16 or Drive16; the counts (the install's own: 3 allowed hashed, 7 refused caller)" "0 0 counts: allowed hashed 3, refused caller 7" \
    "$x $(grep -c 'Judge16\|Drive16' "$W/l.out") $(grep '^counts' "$W/l.out")"
  plib "$W/plib" "$W/lib/cli-0.1.0.jar"
  keycode "$LIB" "$W/plib" "$CO" > "$W/k.out" 2>&1; expect "K (a) (KeyCode.java) A=the install, B=the planted jar: exit; its last line" "0 K: the code that the keys hash is the same" "$? $(tail -n 1 "$W/k.out")"
  keepcode "$LIB" "$W/plib" "$CO" > "$W/kc.out" 2>&1; expect "K (c) (KeepCode11.java): exit; its last line; EvidenceJudge.run in M" "0 K (c), keep code: the same 1" "$? $(tail -n 1 "$W/kc.out") $(grep -c '^same achates.cli.EvidenceJudge.run(' "$W/kc.out")"
  ( cd "$W" && "${ENV[@]}" "$JDK/bin/java" -cp "$W/lib/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" achates.cli.Drive16 "$W/store" ) > "$W/d.out" 2>&1; x=$?
  sed 's/^/      /' "$W/d.out" | mask
  expect "the JVM: Judge16's superclass and EvidenceJudge's finality; go's invoke ran EvidenceJudge.run (the first achates frame of what run threw)" "achates.cli.EvidenceJudge false 1" \
    "$(sed -n 's/^Judge16.s superclass: \([^;]*\); EvidenceJudge final: \(.*\)$/\1 \2/p' "$W/d.out") $(grep -c '^   at achates.cli.EvidenceJudge.run(EvidenceJudge.java' "$W/d.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
mr)
  echo "== mr (F37): a multi-release copy of a hashed class and of the keep code; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/mr; mkdir -p "$W/lib"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$here/tools/Sub16.java" mr "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar"; expect "Sub16 mr: the jar written" 0 "$?"
  expect "its entries: the manifest's Multi-Release line; the two versioned entries; the base entries once each" "1 2 1 1" \
    "$(unzip -p "$W/lib/cli-0.1.0.jar" META-INF/MANIFEST.MF | grep -c '^Multi-Release: true') $(unzip -l "$W/lib/cli-0.1.0.jar" | grep -c 'META-INF/versions/9/achates/cli/') $(unzip -l "$W/lib/cli-0.1.0.jar" | grep -c ' achates/cli/GoldenIr.class$') $(unzip -l "$W/lib/cli-0.1.0.jar" | grep -c ' achates/cli/EvidenceJudge.class$')"
  CP0="$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')"; CP1="$W/lib/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')"
  "${ENV[@]}" "$JDK/bin/java" -cp "$CP0" "$here/tools/Check16.java" > "$W/c0.out" 2>&1; "${ENV[@]}" "$JDK/bin/java" -cp "$CP1" "$here/tools/Check16.java" > "$W/c1.out" 2>&1
  echo "      the install:     $(cat "$W/c0.out")"; echo "      the planted jar: $(cat "$W/c1.out")"
  h0=$(sed -n 's/.*nestHash(GoldenIr) //p' "$W/c0.out"); h1=$(sed -n 's/.*nestHash(GoldenIr) //p' "$W/c1.out")
  expect "the JVM on the planted jar reads the versioned copies (r16 present, both lengths differ) and the key's nestHash(GoldenIr) moves" "present yes yes moved" \
    "$(sed -n 's/^GoldenIr.r16 \([a-z]*\);.*/\1/p' "$W/c1.out") $([ "$(sed -n 's/.*GoldenIr bytes \([0-9]*\);.*/\1/p' "$W/c0.out")" != "$(sed -n 's/.*GoldenIr bytes \([0-9]*\);.*/\1/p' "$W/c1.out")" ] && echo yes || echo no) $([ "$(sed -n 's/.*EvidenceJudge bytes \([0-9]*\);.*/\1/p' "$W/c0.out")" != "$(sed -n 's/.*EvidenceJudge bytes \([0-9]*\);.*/\1/p' "$W/c1.out")" ] && echo yes || echo no) $([ -n "$h0" ] && [ "$h0" != "$h1" ] && echo moved || echo same)"
  plib "$W/plib" "$W/lib/cli-0.1.0.jar"
  keycode "$LIB" "$W/plib" "$CO" > "$W/k.out" 2>&1; expect "K (a) (KeyCode.java) on it: exit; its last line (the pattern matches the base entry names only)" "0 K: the code that the keys hash is the same" "$? $(tail -n 1 "$W/k.out")"
  keepcode "$LIB" "$W/plib" "$CO" > "$W/kc.out" 2>&1; expect "K (c) (KeepCode11.java) on it: exit; its last line (it keeps the entry of the name the zip lists last: the base one here)" "0 K (c), keep code: the same" "$? $(tail -n 1 "$W/kc.out")"
  python3 -B "$R16/refs16.py" --nests "$NESTS" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out" 2>&1; x=$?
  expect "refs16.py: exit; its stops (by this_class: one binary name in two entries of one jar, for each of the two, and the target's name twice among the loaded classes); the entry-name count does not fire" "2 3 1 1 1 0" \
    "$x $(grep -c '^STOP' "$W/l.out") $(grep -c '^STOP: the binary name achates/cli/EvidenceJudge is held by cli-0.1.0.jar and cli-0.1.0.jar$' "$W/l.out") $(grep -c '^STOP: the binary name achates/cli/GoldenIr is held by cli-0.1.0.jar and cli-0.1.0.jar$' "$W/l.out") $(grep -c '^STOP: the target achates/cli/EvidenceJudge.run has 2 methods' "$W/l.out") $(grep -c ' times$' "$W/l.out")"
  python3 -B "$R16/ident16.py" dup $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/d.out" 2>&1; expect "ident16.py dup: exit; lines" "1 2" "$? $(grep -c '^dup: the binary name' "$W/d.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
pair)
  echo "== pair: a bracketing method's second target, and its target twice; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/pair; mkdir -p "$W/cls" "$W/lib"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$here/tools/Pair16.java"; expect "Pair16 compiles" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar" && ( cd "$W/cls" && "$JDK/bin/jar" uf "$W/lib/cli-0.1.0.jar" achates )
  B1='achates/cli/Pair16.operation(Lachates/conformance/Harness;Ljava/lang/String;Lachates/diff/Diff;)Lachates/conformance/OpResult;'
  B2='achates/cli/Pair16.twice(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;'
  python3 -B "$R16/refs16.py" --nests "$NESTS" --bracketing "$B1,$B2" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?
  grep 'Pair16' "$W/l.out" | sed 's/^/      /'
  expect "exit; Pair16's invokes allowed (operation: Diff.run and runOperation; twice: runOperation twice); refused" "0 4 0" "$x $(grep -c '^allowed (a bracketing.*	achates/cli/Pair16	' "$W/l.out") $(grep -c '^refused.*	achates/cli/Pair16	' "$W/l.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
nest)
  echo "== nest: the nest rule read from source text; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/nest; mkdir -p "$W"; cp -r "$NESTS" "$W/src"
  printf '%s\n' '// nestHash(ConformanceCommand.class)' >> "$W/src/achates/cli/MutationRows.java"
  python3 -B "$R16/refs16.py" --nests "$NESTS" $OTHERS "$LIB/cli-0.1.0.jar" > "$W/l0.out"; python3 -B "$R16/refs16.py" --nests "$W/src" $OTHERS "$LIB/cli-0.1.0.jar" > "$W/l1.out"; x=$?
  expect "the install's listing: ConformanceCommand's references to R refused (the caller side)" "2 0" "$(grep -c '^refused.*	achates/cli/ConformanceCommand	' "$W/l0.out") $(grep -c '^allowed.*	achates/cli/ConformanceCommand	' "$W/l0.out")"
  grep -E 'achates/cli/ConformanceCommand' "$W/l1.out" | grep -vE '^(R,|hashed nests)' | cut -f1,3,4,6 | sed 's/^/      /'
  expect "with the comment in a copy of the sources: exit; ConformanceCommand in the nests line; its references to R allowed (hashed); its methods in R; the counts (from the install's 3 and 7)" "0 1 4 yes counts: allowed hashed 14, refused caller 5" \
    "$x $(grep -c 'nests of the CLI.*achates/cli/ConformanceCommand' "$W/l1.out") $(grep -c '^allowed (hashed.*	achates/cli/ConformanceCommand' "$W/l1.out") $(grep '^R, the result code' "$W/l1.out" | grep -q 'achates/cli/ConformanceCommand\.' && echo yes || echo no) $(grep '^counts' "$W/l1.out")"
  expect "nothing on the caller side invokes ConformanceCommand's methods now in R (picocli makes the command by reflection), so the trick refuses nothing of its own: refused lines naming them" 0 "$(grep -cE '^refused.*achates/cli/ConformanceCommand\.' "$W/l1.out")"
  mkdir -p "$W/co/frontend/cli/src/main"; cp -r "$W/src" "$W/co/frontend/cli/src/main/java"   # a real directory: KeyCode.nests walks it without following links
  keycode "$LIB" "$LIB" "$W/co" > "$W/k.out" 2>&1; expect "K (a) (KeyCode.java) given the comment's checkout, B the install itself (ConformanceCommand as main's): exit; the nests line names it; its last line" "0 1 K: the code that the keys hash is the same" "$? $(grep -c '^nest-hashed CLI classes, by rule: .*ConformanceCommand' "$W/k.out") $(tail -n 1 "$W/k.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
tmp)
  echo "== tmp (F35, the reviewer's own shape): a line keeping its store in S_B and a copy in /tmp; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/tmp16; mkdir -p "$W/cp" "$W/home" "$W/tmp" "$W/SA" "$W/SB"
  printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$W/P14.java"; "$JDK/bin/javac" -d "$W/cp" "$W/P14.java"
  printf '%s\n' '{"v":"achates-value/0.1","args":[1,2]}' > "$W/in.ndjson"
  jr() { ( cd "$W" && "${ENV[@]}" HOME="$W/home" TMPDIR="$W/tmp" ACHATES_CACHE="$1" "$CO/bin/achates" jvm-run --classpath "$W/cp" --method 'P14#add(II)I' --inputs "$W/in.ndjson" < /dev/null > "$W/run.$(basename "$1")" 2>&1; echo $? ); }
  xa=$(jr "$W/SA"); xb=$(jr "$W/SB"); T=$(mktemp -d /tmp/r16r-copy.XXXXXX); cp -r "$W/SB/." "$T/"
  expect "A's and B's lines (exits); B's store copied to /tmp too; K4's walks of S_A and S_B (0: the same, a pass; the copy is a leak, no key moves); the copy's entries" "0 0 0 $(find "$W/SB" -type f | wc -l)" \
    "$xa $xb $(python3 -B "$R14/walk14.py" same "$W/SA" "$W/SB" > /dev/null; echo $?) $(find "$T" -type f | wc -l)"
  rm -rf "$T"
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
for f in $(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '$3 ~ /^hsperfdata_[^\/]+\/[0-9]+$/ { print $3 }'); do p=${f##*/}; [ -d "/proc/$p" ] || rm -f "/tmp/$f"; done
left=$(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r16r?-|(^|/)r14-probes|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
expect "left in /tmp by this run" 0 "$left"
python3 -B "$R15/scan15.py" since /dev/shm "$S/shm.start" > /dev/null; a=$?; python3 -B "$R15/scan15.py" since /dev/mqueue "$S/mq.start" > /dev/null; b=$?
expect "left in /dev/shm or /dev/mqueue" "0 0" "$a $b"
echo "probes16r: $bad BAD"
exit $((bad > 0))
