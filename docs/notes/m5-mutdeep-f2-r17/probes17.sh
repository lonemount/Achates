#!/usr/bin/env bash
# Round 17's probes (architect, M5-mutdeep-f2, 2026-10-12; decision "M5-mutdeep-f2, round 17's form"), limited to F36 to F38 and N71 to N74:
# the listing's assumptions about what it reads, each enforced by a check that fails closed (refs17.py, KeyCode17.java, Shape17.java,
# kb17.sh), the reviewer's three shapes of round 16 against them, and one plant for every row the decision marks HELD or REFUSED. Each
# section runs in the foreground, in a clean environment (env -i: the JDK's bin, the toolchain's bin and /usr/local/bin:/usr/bin:/bin), into
# a new scratch directory beneath the worktree's build/ (ignored by git; never /tmp, never ACHATES_CACHE's store, never the checkout's
# files); no Gradle, no Lean build, no mutant run, no store written, nothing of K0's listings. /tmp, /dev/shm and /dev/mqueue are listed at
# the start and compared at the end (round 15's scan15.py, the probe's own hygiene).
#   shapes   P48 (a): the reviewer's three (tools/Sub16.java judge and mr, read from tests/fixtures/review, not edited; F38's comment, with a
#            string, a text block and an annotation beside it, and B's own nestHash call site) against round 17's checks
#   p45      P48 (b): round 16's P45 plants (Plants16, PlantsSub16, Gen16, the reviewer's Bracket15 pair) and round 15's P40 plants (Plants15,
#            Gen15) through refs17.py: the same verdicts and stops as recorded
#   jars     P48 (c): the jar rows: an extra jar, the CLI's jar renamed, a versioned entry in a hashed jar, a class outside achates/cli/, a
#            hashed class shadowed from the CLI's jar, a versioned entry without the attribute, the attribute without the entry, Class-Path,
#            Sealed (main and per-entry), a signature file, INDEX.LIST, the resources, the environment
#   classes  P48 (d): the class rows: the owners' interfaces, superclass, sealing and finality, the nest's members, a native method, the class
#            file version, this_class against the entry's name, the constant pool's forms (the JVM's verdict on each measured), the
#            bracketing declaration
#   pair     P48 (f), N71: a bracketing method bound to one target (tools/Pair16.java, the reviewer's): its other target's invoke and its
#            second invoke of its own each refused; a binding to something that is not a target stops
#   kb       P48 (e): K (b) as a check over the branch's own changed paths, and a planted build file
#   bash docs/notes/m5-mutdeep-f2-r17/probes17.sh [shapes p45 pair jars classes kb]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd); R16=$CO/docs/notes/m5-mutdeep-f2-r16; R15=$CO/docs/notes/m5-mutdeep-f2-r15; R11=$CO/docs/notes/m5-mutdeep-f2-r11
REV=$CO/tests/fixtures/review/M5-mutdeep-f2/tools
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
mkdir -p "$CO/build"
S=$(mktemp -d "$CO/build/r17-probes.XXXXXX")
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(shapes p45 pair jars classes kb)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
python3 -B "$R15/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$R15/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$R15/scan15.py" start /dev/mqueue "$S/mq.start"
cleanup() { chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"; }
trap cleanup EXIT
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
ASM="$LIB/asm-9.10.1.jar:$LIB/asm-tree-9.10.1.jar"
DECLARED=GoldenIr,Lifting,PackagePlan,DocumentDerivation,ExtractionMemo,NodeFailures,NearMissCommand
listing() { python3 -B "$here/refs17.py" --nests-jar "$LIB/cli-0.1.0.jar" --nests-declared "$DECLARED" "$@"; }   # the listing, the nest set from the install's (main's) CLI jar
keycode() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM" "$here/KeyCode17.java" "$@"; }
shape() { "${ENV[@]}" "$JDK/bin/java" --class-path "$LIB/asm-9.10.1.jar" "$here/Shape17.java" "$@"; }
keepcode() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASM:$LIB/asm-util-9.10.1.jar" "$R11/KeepCode11.java" "$@"; }
plant() { "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$here/Plant17.java" "$@"; }
pj() { python3 -B -W ignore "$here/plant17.py" jar "$@"; }
load() { "${ENV[@]}" "$JDK/bin/java" -cp "$1:$LIB/cli-0.1.0.jar:$(echo $OTHERS | tr ' ' ':')" "$here/Load17.java" "$2" 2>&1 | tail -n 1; }
plib() {   # plib <dir> <cli jar> [<name>=<jar>]...: the install's jars linked beside a planted CLI jar (and other planted jars by name)
  local d=$1 j; mkdir -p "$d"; for j in $OTHERS; do ln -s "$j" "$d/"; done; ln -s "$2" "$d/cli-0.1.0.jar"; shift 2
  for j in "$@"; do rm -f "$d/${j%%=*}"; ln -s "${j#*=}" "$d/${j%%=*}"; done; }
stopline() { grep "^STOP" "$1" | sed 's/^/      /' | mask; }
hostload() { cut -d' ' -f1 /proc/loadavg; }
# the targets' owners and the bracketing declaration of the P45 plant (Bracket16: a final class, superclass Object, no interface; operation static)
printf '%s\n' 'class achates/cli/Bracket16 0x0030 java/lang/Object -' 'method achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; 0x0008' > "$S/decl.txt"
: > "$S/decl-none.txt"
BR16='achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;=achates/conformance/Harness.runOperation'
BR15='achates/cli/Bracket15.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;=achates/conformance/Harness.runOperation'

for sec in "${secs[@]}"; do case $sec in
shapes)
  echo "== shapes (P48 (a)): the reviewer's three shapes of round 16 against round 17's checks; host load $(hostload)"; t0=$(date +%s)
  W=$S/shapes; mkdir -p "$W/sub/cls" "$W/sub/lib" "$W/mr/lib" "$W/nest/cls" "$W/nest/lib"
  echo "   -- F36 (tools/Sub16.java judge): EvidenceJudge non-final, run non-private, Judge16 extends it and invokes achates/cli/Judge16.run(<R's descriptor>)"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" judge "$LIB/cli-0.1.0.jar" "$W/sub/cls"; expect "Sub16 judge written" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/sub/lib/cli-0.1.0.jar" --replace "achates/cli/EvidenceJudge.class=$W/sub/cls/achates/cli/EvidenceJudge.class" --add "achates/cli/Judge16.class=$W/sub/cls/achates/cli/Judge16.class"
  listing $OTHERS "$W/sub/lib/cli-0.1.0.jar" > "$W/sub/l.out"; x=$?; stopline "$W/sub/l.out"
  expect "the listing: exit; the stop (the target's owner is not a final class: a Methodref through a subclass could resolve to the target)" "2 1 1" \
    "$x $(grep -c '^STOP' "$W/sub/l.out") $(grep -c "^STOP: the target achates/cli/EvidenceJudge.run's owner is not a final class (access 0x0020)$" "$W/sub/l.out")"
  plib "$W/sub/plib" "$W/sub/lib/cli-0.1.0.jar"
  shape "$LIB" "$W/sub/plib" "$S/decl-none.txt" > "$W/sub/s.out" 2>&1; x=$?; grep '^DIFF\|^STOP' "$W/sub/s.out" | sed 's/^/      /'
  expect "K (c)'s shape half: exit; DIFF lines (the class's flags, run's flags, against main's); the stop (not final)" "2 2 1" "$x $(grep -c '^DIFF' "$W/sub/s.out") $(grep -c '^STOP' "$W/sub/s.out")"
  keycode "$LIB" "$W/sub/plib" "$DECLARED" > "$W/sub/k.out" 2>&1; expect "K (a): exit; last line (EvidenceJudge is not hashed: F36 is K (c)'s and the listing's to hold, not K (a)'s)" "0 K: the code that the keys hash is the same" "$? $(tail -n 1 "$W/sub/k.out")"
  keepcode "$LIB" "$W/sub/plib" "$CO" > "$W/sub/kc.out" 2>&1; expect "K (c)'s keep half (KeepCode11, unchanged): exit; last line (instructions the same: the flags are the shape half's)" "0 K (c), keep code: the same" "$? $(tail -n 1 "$W/sub/kc.out")"
  echo "   -- F37 (tools/Sub16.java mr): Multi-Release: true, META-INF/versions/9/ copies of GoldenIr (a field added) and EvidenceJudge (run's key string changed)"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" mr "$LIB/cli-0.1.0.jar" "$W/mr/lib/cli-0.1.0.jar"; expect "Sub16 mr written" 0 "$?"
  listing $OTHERS "$W/mr/lib/cli-0.1.0.jar" > "$W/mr/l.out"; x=$?; stopline "$W/mr/l.out"
  expect "the listing: exit; stops: the manifest's attribute; the two META-INF/versions/ entries (so the versioned copies the JVM and the key read cannot exist; nothing beneath META-INF/ is read as a class)" "2 3 1 2" \
    "$x $(grep -c '^STOP' "$W/mr/l.out") $(grep -c "^STOP: cli-0.1.0.jar's manifest has the attribute Multi-Release" "$W/mr/l.out") $(grep -c '^STOP: cli-0.1.0.jar holds META-INF/versions/9/achates/cli/' "$W/mr/l.out")"
  plib "$W/mr/plib" "$W/mr/lib/cli-0.1.0.jar"
  keycode "$LIB" "$W/mr/plib" "$DECLARED" > "$W/mr/k.out" 2>&1; x=$?; stopline "$W/mr/k.out"
  expect "K (a): exit; stops: the attribute; the two entries beneath META-INF/ (so the versioned copies the JVM and the key read cannot exist)" "2 3 1 2" "$x $(grep -c '^STOP' "$W/mr/k.out") $(grep -c "^STOP: cli-0.1.0.jar's manifest has the attribute Multi-Release" "$W/mr/k.out") $(grep -c '^STOP: cli-0.1.0.jar holds META-INF/versions/9/' "$W/mr/k.out")"
  echo "   -- F38: the comment, a string, a text block and an annotation naming nestHash(ConformanceCommand.class) (Text17), and B's own call nestHash(ConformanceCommand.class) (Call17)"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/nest/cls" -cp "$LIB/*" "$here/Text17.java" "$here/Call17.java" && plant handle "$W/nest/cls"; expect "Text17, Call17 (javac) and Handle17 (ASM: an ldc of a handle to nestHash) compile" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/nest/lib/cli-0.1.0.jar" --add "achates/cli/Text17.class=$W/nest/cls/achates/cli/Text17.class" --add "achates/cli/Call17.class=$W/nest/cls/achates/cli/Call17.class"
  listing $OTHERS "$W/nest/lib/cli-0.1.0.jar" > "$W/nest/l.out"; x=$?
  expect "the listing (its nest set from the install's compiled ExtractionMemo, nothing from text): exit; the nests line's names; ConformanceCommand's references to R refused; lines naming Text17 or Call17; the counts" "0 7 2 0 counts: allowed hashed 3, refused caller 7" \
    "$x $(sed -n 's/^hashed nests[^:]*: //p' "$W/nest/l.out" | wc -w) $(grep -c '^refused.*	achates/cli/ConformanceCommand	' "$W/nest/l.out") $(grep -c 'Text17\|Call17' "$W/nest/l.out") $(grep '^counts' "$W/nest/l.out")"
  plib "$W/nest/plib" "$W/nest/lib/cli-0.1.0.jar"
  keycode "$LIB" "$W/nest/plib" "$DECLARED" > "$W/nest/k.out" 2>&1; expect "K (a) (A the install, B the planted jar): exit; the nests line (from A's code, 7 names, equal to the declared list); last line" "0 1 K: the code that the keys hash is the same" \
    "$? $(grep -c '^nest-hashed CLI classes, from main.s compiled code: \[DocumentDerivation, ExtractionMemo, GoldenIr, Lifting, NearMissCommand, NodeFailures, PackagePlan\]; declared: \[DocumentDerivation, ExtractionMemo, GoldenIr, Lifting, NearMissCommand, NodeFailures, PackagePlan\]$' "$W/nest/k.out") $(tail -n 1 "$W/nest/k.out")"
  python3 -B "$here/refs17.py" --nests-jar "$W/nest/lib/cli-0.1.0.jar" --nests-declared "$DECLARED" $OTHERS "$W/nest/lib/cli-0.1.0.jar" > "$W/nest/l2.out"; x=$?; stopline "$W/nest/l2.out"
  expect "the reader pointed at the planted jar as if it were main's (Call17's site adds ConformanceCommand): exit; the stop against the declared list" "2 1" "$x $(grep -c '^STOP: the nest set in main.s compiled code is {ConformanceCommand DocumentDerivation ExtractionMemo GoldenIr Lifting NearMissCommand NodeFailures PackagePlan}; the declared list is {DocumentDerivation ExtractionMemo GoldenIr Lifting NearMissCommand NodeFailures PackagePlan}$' "$W/nest/l2.out")"
  keycode "$W/nest/plib" "$LIB" "$DECLARED" > "$W/nest/k2.out" 2>&1; x=$?; stopline "$W/nest/k2.out"
  expect "K (a) with A the planted jar: exit; the same stop" "2 1" "$x $(grep -c '^STOP: the nest set in main.s compiled code is \[ConformanceCommand, ' "$W/nest/k2.out")"
  pj "$LIB/cli-0.1.0.jar" "$W/nest/lib/h.jar" --add "achates/cli/Handle17.class=$W/nest/cls/achates/cli/Handle17.class"
  python3 -B "$here/refs17.py" --nests-jar "$W/nest/lib/h.jar" --nests-declared "$DECLARED" $OTHERS "$LIB/cli-0.1.0.jar" > "$W/nest/l3.out"; x=$?; stopline "$W/nest/l3.out"
  expect "the reader on a jar holding a handle to nestHash (Handle17): exit; the stop" "2 1" "$x $(grep -c '^STOP: achates/cli/Handle17.h()Ljava/lang/invoke/MethodHandle; references nestHash by op18 handle, not by an invokestatic of a class constant$' "$W/nest/l3.out")"
  mkdir -p "$W/nest/hlib"; cp "$W/nest/lib/h.jar" "$W/nest/hlib/cli-0.1.0.jar"; for j in $OTHERS; do ln -s "$j" "$W/nest/hlib/"; done
  keycode "$W/nest/hlib" "$LIB" "$DECLARED" > "$W/nest/k3.out" 2>&1; x=$?; stopline "$W/nest/k3.out"
  expect "K (a) with A that jar: exit; the stop" "2 1" "$x $(grep -c '^STOP: achates/cli/Handle17.h()Ljava/lang/invoke/MethodHandle; references nestHash by a handle (ldc)$' "$W/nest/k3.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
p45)
  echo "== p45 (P48 (b)): round 16's P45 plants and round 15's P40 plants through refs17.py; host load $(hostload)"; t0=$(date +%s)
  W=$S/p45; mkdir -p "$W/src/achates/cli/sub" "$W/cls" "$W/lib"
  cat > "$W/src/achates/cli/sub/Bracket15.java" <<'EOF_SUB15'
package achates.cli.sub;
import achates.conformance.Harness;
import achates.conformance.OpResult;
public final class Bracket15 {   // the bracketing class's simple name, another package: no bracket here
  public static OpResult operation(Harness h, String n) { return h.runOperation(n); }
}
EOF_SUB15
  cat > "$W/src/achates/cli/Bracket15.java" <<'EOF_B15'
package achates.cli;
import achates.conformance.Harness;
import achates.conformance.OpResult;
final class Bracket15 {
  static OpResult operation(Harness h, String n) { return h.runOperation(n); }   // the bracketing method (the builder's would open the bracket)
  static OpResult operation(Harness h) { return h.runOperation("iadd"); }        // an overload of its name: no bracket here
  static final class Inner { static OpResult operation(Harness h) { return h.runOperation("iadd"); } }   // a nest member of its name
}
EOF_B15
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$W/src/achates/cli/sub/Bracket15.java" "$W/src/achates/cli/Bracket15.java" "$R16/Plants16.java" "$R16/PlantsSub16.java" \
    && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$R16/Gen16.java" classes "$W/cls"; expect "round 16's plants compile (javac: Bracket15, Bracket16, GoldenIr\$Fake, sub/Bracket16, sub/GoldenIr; ASM: Gen16, Gen16B)" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar" && ( cd "$W/cls" && "$JDK/bin/jar" uf "$W/lib/cli-0.1.0.jar" . ); expect "a copy of the install's CLI jar with the plants added" 0 "$?"
  listing --bracketing "$BR16,$BR15" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?
  n() { grep -cE "$1" "$W/l.out"; }
  expect "refs17.py: exit; R (as P45 recorded it)" \
    "0 achates/cli/GoldenIr\$Fake.x(Lachates/conformance/Harness;)Lachates/conformance/OpResult; achates/conformance/Harness.lambda\$run\$1(Ljava/lang/String;)Lachates/conformance/OpResult; achates/conformance/Harness.run(Ljava/util/List;Z)Ljava/util/List;" "$x $(sed -n 's/^R, the result code[^:]*: //p' "$W/l.out")"
  expect "allowed as a bracketing method's invoke: exactly Bracket16.operation(Harness,String) and Bracket15.operation(Harness,String)" "2 1 1" \
    "$(n '^allowed \(a bracketing') $(n "^allowed \(a bracketing.*	achates/cli/Bracket16	operation\(Lachates/conformance/Harness;Ljava/lang/String;\)") $(n "^allowed \(a bracketing.*	achates/cli/Bracket15	operation\(Lachates/conformance/Harness;Ljava/lang/String;\)")"
  expect "refused: Bracket16's overload; its lambda's body; its nest member; sub/Bracket16; Bracket15's overload; Bracket15\$Inner; sub/Bracket15; sub/GoldenIr; Gen16's bridge method; Gen16's wrongDesc" "1 1 1 1 1 1 1 1 1 1" \
    "$(n "^refused.*	achates/cli/Bracket16	operation\(Lachates/conformance/Harness;\)") $(n "^refused.*	achates/cli/Bracket16	lambda\\\$deferred") $(n '^refused.*	achates/cli/Bracket16\$Inner	') $(n '^refused.*	achates/cli/sub/Bracket16	') $(n "^refused.*	achates/cli/Bracket15	operation\(Lachates/conformance/Harness;\)") $(n '^refused.*	achates/cli/Bracket15\$Inner	') $(n '^refused.*	achates/cli/sub/Bracket15	') $(n '^refused.*	achates/cli/sub/GoldenIr	') $(n '^refused \(an invoke.*	achates/cli/Gen16	operation.*\[bridge\]') $(n '^refused \(an owner and name of R with a descriptor.*	achates/cli/Gen16	wrongDesc')"
  expect "allowed (hashed): GoldenIr\$Fake (named like a nest member: in K (a)'s set, which K (a) refuses); the install's own 3 and 7 beside the plants; 2 more allowed (hashed) from the plant in R" "1 3 7 2" \
    "$(n '^allowed \(hashed.*	achates/cli/GoldenIr\$Fake	') $(grep -E '^allowed \(hashed' "$W/l.out" | grep -c 'conformance-0.1.0.jar') $(grep -E '^refused' "$W/l.out" | grep -vcE 'Bracket1[56]|GoldenIr|Gen16') $(grep -E '^allowed \(hashed' "$W/l.out" | grep -cE 'GoldenIr\$Fake|string	\"x\"')"
  plib "$W/plib" "$W/lib/cli-0.1.0.jar"
  keycode "$LIB" "$W/plib" "$DECLARED" > "$W/k.out" 2>&1; x=$?
  expect "K (a): exit; its one difference, GoldenIr\$Fake (compared by the pattern: only in B); the seven nests' members all compared" "1 1 DIFF cli-0.1.0.jar!achates/cli/GoldenIr\$Fake.class: only in B 7" \
    "$x $(grep -c '^DIFF.*!' "$W/k.out") $(grep '^DIFF.*!' "$W/k.out") $(grep -c '^same achates/cli/.*every hashed class compared' "$W/k.out")"
  expect "K (a)'s nest line for GoldenIr names the plant as compared, not hashed" 1 "$(grep -c '^same achates/cli/GoldenIr: .*compared, not hashed: \[achates/cli/GoldenIr\$Fake\]$' "$W/k.out")"
  shape "$LIB" "$W/plib" "$S/decl.txt" > "$W/s.out" 2>&1; expect "K (c)'s shape half with Bracket16 declared (final, Object, no interface; operation static): exit; last line" "0 K (c), the shapes: the same, every condition holds" "$? $(tail -n 1 "$W/s.out")"
  echo "   -- the stops (exit 2): a bridge method named as bracketing; a binary name in two jars; an entry twice; an overload of a target in Harness"
  listing --bracketing 'achates/cli/Gen16B.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;=achates/conformance/Harness.runOperation' $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/s1.out"
  expect "Gen16B's bridge method named as bracketing: exit; the stop" "2 1" "$? $(grep -c '^STOP: the bracketing method achates/cli/Gen16B.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; is a bridge method$' "$W/s1.out")"
  mkdir -p "$W/x/achates/cli" && cp "$W/cls/achates/cli/Bracket16.class" "$W/x/achates/cli/" && ( cd "$W/x" && "$JDK/bin/jar" cf "$W/lib/extra16.jar" . )
  listing --bracketing "$BR16" $OTHERS "$W/lib/cli-0.1.0.jar" "$W/lib/extra16.jar" > "$W/s2.out"
  expect "achates/cli/Bracket16 in the CLI's jar and in extra16.jar: exit; the stop" "2 1" "$? $(grep -c '^STOP: the binary name achates/cli/Bracket16 is held by cli-0.1.0.jar and extra16.jar$' "$W/s2.out")"
  plib "$W/plib2" "$W/lib/cli-0.1.0.jar" "extra16.jar=$W/lib/extra16.jar"
  keycode "$LIB" "$W/plib2" "$DECLARED" > "$W/k2.out" 2>&1; x=$?; expect "K (a) with extra16.jar beside: exit; the stop (the name in two jars; the jar only in B is a difference it would also print)" "2 1" "$x $(grep -c '^STOP: the binary name achates/cli/Bracket16 is held by cli-0.1.0.jar and extra16.jar$' "$W/k2.out")"
  pj "$W/lib/cli-0.1.0.jar" "$W/lib/dup.jar" --dup "achates/cli/Bracket16.class=$W/cls/achates/cli/Bracket16.class"
  mkdir -p "$W/dup"; cp "$W/lib/dup.jar" "$W/dup/cli-0.1.0.jar"
  listing --bracketing "$BR16" $OTHERS "$W/dup/cli-0.1.0.jar" > "$W/s3.out" 2>&1; x=$?
  expect "the entry achates/cli/Bracket16.class twice in one CLI jar: exit; the stop" "2 1" "$x $(grep -c '^STOP: the entry achates/cli/Bracket16.class is in cli-0.1.0.jar 2 times$' "$W/s3.out")"
  plib "$W/plib3" "$W/dup/cli-0.1.0.jar"; keycode "$LIB" "$W/plib3" "$DECLARED" > "$W/k3.out" 2>&1; x=$?
  expect "K (a) on it: exit; the stop" "2 1" "$x $(grep -c '^STOP: the entry achates/cli/Bracket16.class is in cli-0.1.0.jar 2 times$' "$W/k3.out")"
  mkdir -p "$W/hin" "$W/hout" "$W/hlib" && ( cd "$W/hin" && "$JDK/bin/jar" xf "$LIB/conformance-0.1.0.jar" achates/conformance/Harness.class ) \
    && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$R16/Gen16.java" harness "$W/hin" "$W/hout" \
    && cp "$LIB/conformance-0.1.0.jar" "$W/hlib/" && ( cd "$W/hout" && "$JDK/bin/jar" uf "$W/hlib/conformance-0.1.0.jar" achates/conformance/Harness.class ); expect "Harness with an added runOperation(I) in a copy of the conformance jar" 0 "$?"
  for j in $OTHERS; do [ "$(basename "$j")" = conformance-0.1.0.jar ] || ln -s "$j" "$W/hlib/"; done; ln -s "$LIB/cli-0.1.0.jar" "$W/hlib/cli-0.1.0.jar"
  listing "$W"/hlib/*.jar > "$W/s4.out"; expect "a target's name with two methods in its owner: exit; the stop" "2 1" "$? $(grep -c '^STOP: the target achates/conformance/Harness.runOperation has 2 methods of that name in its owner ((I)Lachates/conformance/OpResult;, (Ljava/lang/String;)Lachates/conformance/OpResult;)$' "$W/s4.out")"
  keycode "$LIB" "$W/hlib" "$DECLARED" > "$W/k4.out" 2>&1; expect "K (a) on it: exit; the difference" "1 DIFF conformance-0.1.0.jar!achates/conformance/Harness.class: bytes" "$? $(grep -m1 '^DIFF.*!' "$W/k4.out")"
  shape "$LIB" "$W/hlib" "$S/decl-none.txt" > "$W/s5.out" 2>&1; expect "K (c)'s shape half on it: exit; the stop" "2 1" "$? $(grep -c '^STOP: the target achates/conformance/Harness.runOperation has 1 methods of that name in A and 2 in B$' "$W/s5.out")"
  echo "   -- round 15's P40 plants (Plants15 by javac, Gen15 by ASM: every form of reference javac and the format allow), BracketBad15's two methods named as bracketing"
  mkdir -p "$W/p15cls" "$W/p15lib"; "$JDK/bin/javac" -nowarn -proc:none -d "$W/p15cls" -cp "$LIB/*" "$R15/Plants15.java" && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$R15/Gen15.java" "$W/p15cls"; expect "round 15's plants compile" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/p15lib/cli-0.1.0.jar" && ( cd "$W/p15cls" && "$JDK/bin/jar" uf "$W/p15lib/cli-0.1.0.jar" . )
  listing --bracketing 'achates/cli/BracketBad15.run(Lachates/conformance/Harness;)Ljava/util/List;=achates/conformance/Harness.runOperation,achates/cli/BracketBad15.deferred(Lachates/conformance/Harness;)Ljava/util/concurrent/Callable;=achates/conformance/Harness.runOperation' $OTHERS "$W/p15lib/cli-0.1.0.jar" > "$W/l15.out"; x=$?
  v() { grep -cE "^$1" "$W/l15.out"; }
  expect "exit; allowed (hashed, the install's 3); allowed as bracketing (none: BracketBad15's methods misuse the name); refused: the install's 7 and the 12 plants' references" "0 3 0 19" "$x $(v 'allowed \(hashed') $(v 'allowed \(a bracketing') $(v refused)"
  expect "the plants refused, by form (round 15's record)" "invoke outside a bracketing method 3; result code not a target 2; a handle 4; an unreached constant 1; a string 2" \
    "invoke outside a bracketing method $(grep -E '^refused \(an invoke' "$W/l15.out" | grep -cE 'Plants15|BracketBad15|Gen15'); result code not a target $(grep -E '^refused \(the caller side' "$W/l15.out" | grep -cE 'Plants15|BracketBad15|Gen15'); a handle $(grep -E '^refused \(a target by a handle' "$W/l15.out" | grep -cE 'Plants15|BracketBad15|Gen15'); an unreached constant $(grep -E '^refused \(an unreached' "$W/l15.out" | grep -cE 'Plants15|BracketBad15|Gen15'); a string $(grep -E '^refused \(a string' "$W/l15.out" | grep -cE 'Plants15|BracketBad15|Gen15')"
  echo "   $(( $(date +%s) - t0 )) s" ;;
jars)
  echo "== jars (P48 (c)): the jar rows' plants; host load $(hostload)"; t0=$(date +%s)
  W=$S/jars; mkdir -p "$W/cls" "$W/lib"
  printf '%s\n' 'package achates.conformance; public final class Helper17 { private Helper17() {} public static String s() { return "r17"; } }' > "$W/Helper17.java"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$W/Helper17.java" "$here/Text17.java"; expect "Helper17 (package achates.conformance) and Text17 compile" 0 "$?"
  ( cd "$W/cls" && "$JDK/bin/jar" xf "$LIB/cli-0.1.0.jar" achates/cli/EvidenceJudge.class && "$JDK/bin/jar" xf "$LIB/conformance-0.1.0.jar" achates/conformance/Harness.class )
  mkdir -p "$W/x/achates/cli" && cp "$W/cls/achates/cli/EvidenceJudge.class" "$W/x/achates/cli/" && ( cd "$W/x" && "$JDK/bin/jar" cf "$W/lib/extra17.jar" . )
  echo "   -- J1: a jar of another name beside the install's (extra17.jar, holding a copy of EvidenceJudge)"
  listing $OTHERS "$LIB/cli-0.1.0.jar" "$W/lib/extra17.jar" > "$W/j1.out"; x=$?; stopline "$W/j1.out"
  expect "the listing: exit; the stop" "2 1" "$x $(grep -c '^STOP: the binary name achates/cli/EvidenceJudge is held by cli-0.1.0.jar and extra17.jar$' "$W/j1.out")"
  plib "$W/plib1" "$LIB/cli-0.1.0.jar" "extra17.jar=$W/lib/extra17.jar"; keycode "$LIB" "$W/plib1" "$DECLARED" > "$W/k1.out" 2>&1; x=$?; stopline "$W/k1.out"
  expect "K (a): exit; the stop (and it would print the jar as only in B)" "2 1" "$x $(grep -c '^STOP: the binary name achates/cli/EvidenceJudge is held by cli-0.1.0.jar and extra17.jar$' "$W/k1.out")"
  echo "   -- J1: the CLI's jar under another name (cli-0.1.1.jar)"
  mkdir -p "$W/plib2"; for j in $OTHERS; do ln -s "$j" "$W/plib2/"; done; ln -s "$LIB/cli-0.1.0.jar" "$W/plib2/cli-0.1.1.jar"
  keycode "$LIB" "$W/plib2" "$DECLARED" > "$W/k2.out" 2>&1; x=$?; grep '^DIFF' "$W/k2.out" | sed 's/^/      /'
  expect "K (a): exit; the two differences (a jar is its file name)" "1 1 1" "$x $(grep -c '^DIFF cli-0.1.0.jar: only in A$' "$W/k2.out") $(grep -c '^DIFF cli-0.1.1.jar: only in B$' "$W/k2.out")"
  echo "   -- J2: a versioned entry in a hashed jar (a copy of the conformance jar: Multi-Release: true, META-INF/versions/9/achates/conformance/Harness.class)"
  mkdir -p "$W/hlib"; pj "$LIB/conformance-0.1.0.jar" "$W/hlib/conformance-0.1.0.jar" --manifest-add 'Multi-Release: true' --add "META-INF/versions/9/achates/conformance/Harness.class=$W/cls/achates/conformance/Harness.class"
  for j in $OTHERS; do [ "$(basename "$j")" = conformance-0.1.0.jar ] || ln -s "$j" "$W/hlib/"; done; ln -s "$LIB/cli-0.1.0.jar" "$W/hlib/cli-0.1.0.jar"
  listing "$W"/hlib/*.jar > "$W/j2.out"; x=$?; stopline "$W/j2.out"
  expect "the listing: exit; stops: the attribute; the entry" "2 2 1 1" \
    "$x $(grep -c '^STOP' "$W/j2.out") $(grep -c "^STOP: conformance-0.1.0.jar's manifest has the attribute Multi-Release" "$W/j2.out") $(grep -c '^STOP: conformance-0.1.0.jar holds META-INF/versions/9/achates/conformance/Harness.class' "$W/j2.out")"
  keycode "$LIB" "$W/hlib" "$DECLARED" > "$W/k3.out" 2>&1; x=$?; grep '^DIFF.*!' "$W/k3.out" | sed 's/^/      /'
  expect "K (a): exit; the differences (the jar is hashed whole: the manifest's bytes, the entry only in B)" "1 2 1 1" "$x $(grep -c '^DIFF.*!' "$W/k3.out") $(grep -c '^DIFF conformance-0.1.0.jar!META-INF/MANIFEST.MF: bytes$' "$W/k3.out") $(grep -c '^DIFF conformance-0.1.0.jar!META-INF/versions/9/achates/conformance/Harness.class: only in B$' "$W/k3.out")"
  echo "   -- J3: a class outside achates/cli/ in the CLI's jar (achates/conformance/Helper17: the hashed jar's package, split across jars); the hashed Harness shadowed from the CLI's jar (first on the class path)"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j3a.jar" --add "achates/conformance/Helper17.class=$W/cls/achates/conformance/Helper17.class"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j3b.jar" --add "achates/conformance/Harness.class=$W/cls/achates/conformance/Harness.class"
  for c in a b; do mkdir -p "$W/j3$c"; cp "$W/lib/j3$c.jar" "$W/j3$c/cli-0.1.0.jar"; plib "$W/plib3$c" "$W/j3$c/cli-0.1.0.jar"; done
  listing $OTHERS "$W/j3a/cli-0.1.0.jar" > "$W/j3a.out"; x=$?; stopline "$W/j3a.out"
  expect "Helper17: the listing: exit; the stop" "2 1" "$x $(grep -c '^STOP: cli-0.1.0.jar holds achates/conformance/Helper17.class outside achates/cli/$' "$W/j3a.out")"
  keycode "$LIB" "$W/plib3a" "$DECLARED" > "$W/k3a.out" 2>&1; x=$?; expect "Helper17: K (a): exit; the stop" "2 1" "$x $(grep -c '^STOP: cli-0.1.0.jar holds achates/conformance/Helper17.class outside achates/cli/$' "$W/k3a.out")"
  listing $OTHERS "$W/j3b/cli-0.1.0.jar" > "$W/j3b.out"; x=$?; stopline "$W/j3b.out"
  expect "the Harness shadow: the listing: exit; the stops (outside achates/cli/; the binary name in two jars; the owner twice, once per target of Harness)" "2 4 1 1 2" \
    "$x $(grep -c '^STOP' "$W/j3b.out") $(grep -c '^STOP: cli-0.1.0.jar holds achates/conformance/Harness.class outside achates/cli/$' "$W/j3b.out") $(grep -c '^STOP: the binary name achates/conformance/Harness is held by conformance-0.1.0.jar and cli-0.1.0.jar$' "$W/j3b.out") $(grep -c "owner is held by 2 loaded jars" "$W/j3b.out")"
  keycode "$LIB" "$W/plib3b" "$DECLARED" > "$W/k3b.out" 2>&1; x=$?; expect "the Harness shadow: K (a): exit; the stops" "2 2 1 1" "$x $(grep -c '^STOP' "$W/k3b.out") $(grep -c '^STOP: cli-0.1.0.jar holds achates/conformance/Harness.class outside achates/cli/$' "$W/k3b.out") $(grep -c '^STOP: the binary name achates/conformance/Harness is held by cli-0.1.0.jar and conformance-0.1.0.jar$' "$W/k3b.out")"
  echo "   -- J4 to J6: the manifest and META-INF/: a versioned entry without the attribute; the attribute without an entry; Class-Path; Sealed (main section); Sealed (a per-entry section); a signature file; INDEX.LIST"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j4.jar" --add "META-INF/versions/9/achates/cli/Text17.class=$W/cls/achates/cli/Text17.class"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j5.jar" --manifest-add 'Multi-Release: true'
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j6.jar" --manifest-add 'Class-Path: extra17.jar'
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j7.jar" --manifest-add 'Sealed: true'
  printf 'Manifest-Version: 1.0\r\n\r\nName: achates/cli/\r\nSealed: true\r\n\r\n' > "$W/mf8.txt"; pj "$LIB/cli-0.1.0.jar" "$W/lib/j8.jar" --manifest-replace "$(cat "$W/mf8.txt")"
  printf 'Signature-Version: 1.0\r\n' > "$W/sf.txt"; pj "$LIB/cli-0.1.0.jar" "$W/lib/j9.jar" --add "META-INF/R17.SF=$W/sf.txt"
  printf 'JarIndex-Version: 1.0\n\ncli-0.1.0.jar\nachates/cli\n' > "$W/idx.txt"; pj "$LIB/cli-0.1.0.jar" "$W/lib/j10.jar" --add "META-INF/INDEX.LIST=$W/idx.txt"
  for c in 4 5 6 7 8 9 10; do mkdir -p "$W/j$c"; cp "$W/lib/j$c.jar" "$W/j$c/cli-0.1.0.jar"; plib "$W/plib$c" "$W/j$c/cli-0.1.0.jar"; done
  chk() {   # chk <n> <what> <stop pattern> [<more listing stops>]: the listing and K (a) each stop on the shape, with the named stop
    listing $OTHERS "$W/j$1/cli-0.1.0.jar" > "$W/l$1.out"; x=$?; keycode "$LIB" "$W/plib$1" "$DECLARED" > "$W/kk$1.out" 2>&1; y=$?
    stopline "$W/l$1.out"
    expect "$2: the listing (exit; the stop) and K (a) (exit; the stop)" "2 1 2 1" "$x $(grep -c "$3" "$W/l$1.out") $y $(grep -c "$3" "$W/kk$1.out")"; }
  chk 4 "a versioned entry, no attribute" '^STOP: cli-0.1.0.jar holds META-INF/versions/9/achates/cli/Text17.class (the install.s jars hold nothing beneath META-INF/ but MANIFEST.MF)$'
  chk 5 "Multi-Release: true, no versioned entry" "^STOP: cli-0.1.0.jar's manifest has the attribute Multi-Release"
  chk 6 "Class-Path" "^STOP: cli-0.1.0.jar's manifest has the attribute Class-Path"
  chk 7 "Sealed, main section" "^STOP: cli-0.1.0.jar's manifest has the attribute Sealed"
  chk 8 "Sealed, a per-entry section (Name: achates/cli/)" "^STOP: cli-0.1.0.jar's manifest has the attribute Sealed"
  chk 9 "a signature file" '^STOP: cli-0.1.0.jar holds META-INF/R17.SF'
  chk 10 "INDEX.LIST" '^STOP: cli-0.1.0.jar holds META-INF/INDEX.LIST'
  echo "   -- J7: the CLI jar's resources: achates-version.properties changed; a resource added; achates-commands.tsv changed (not claimed)"
  printf 'version=0.1.0-r17\n' > "$W/v.txt"; printf 'r17\n' > "$W/r.txt"; unzip -p "$LIB/cli-0.1.0.jar" achates-commands.tsv > "$W/c.tsv"; printf 'r17\tachates.cli.R17\n' >> "$W/c.tsv"
  pj "$LIB/cli-0.1.0.jar" "$W/lib/j11.jar" --replace "achates-version.properties=$W/v.txt"; pj "$LIB/cli-0.1.0.jar" "$W/lib/j12.jar" --add "r17.txt=$W/r.txt"; pj "$LIB/cli-0.1.0.jar" "$W/lib/j13.jar" --replace "achates-commands.tsv=$W/c.tsv"
  for c in 11 12 13; do mkdir -p "$W/j$c"; cp "$W/lib/j$c.jar" "$W/j$c/cli-0.1.0.jar"; plib "$W/plib$c" "$W/j$c/cli-0.1.0.jar"; done
  keycode "$LIB" "$W/plib11" "$DECLARED" > "$W/k11.out" 2>&1; expect "achates-version.properties changed: K (a): exit; the difference" "1 DIFF cli-0.1.0.jar!achates-version.properties: bytes" "$? $(grep -m1 '^DIFF.*!' "$W/k11.out")"
  keycode "$LIB" "$W/plib12" "$DECLARED" > "$W/k12.out" 2>&1; expect "r17.txt added: K (a): exit; the difference" "1 DIFF cli-0.1.0.jar!r17.txt: only in B" "$? $(grep -m1 '^DIFF.*!' "$W/k12.out")"
  keycode "$LIB" "$W/plib13" "$DECLARED" > "$W/k13.out" 2>&1; expect "achates-commands.tsv changed (generated from B's own command classes; LazyCommandLine alone reads it): K (a): exit; last line (not claimed, by design)" "0 K: the code that the keys hash is the same" "$? $(tail -n 1 "$W/k13.out")"
  echo "   -- J8: the environment: JDK_JAVA_OPTIONS set outside the check's env -i reaches no JVM of the check; set inside, the JVM picks it up (so the check's own environment is what holds the class path and options)"
  a=$(JDK_JAVA_OPTIONS='-Dr17=1' "${ENV[@]}" "$JDK/bin/java" -version 2>&1 | grep -c 'Picked up JDK_JAVA_OPTIONS'); b=$("${ENV[@]}" JDK_JAVA_OPTIONS='-Dr17=1' "$JDK/bin/java" -version 2>&1 | grep -c 'Picked up JDK_JAVA_OPTIONS')
  expect "the note 'Picked up JDK_JAVA_OPTIONS' from a JVM under the check's env -i with the variable outside it; with the variable inside it" "0 1" "$a $b"
  echo "   $(( $(date +%s) - t0 )) s" ;;
classes)
  echo "== classes (P48 (d)): the class rows' plants; host load $(hostload)"; t0=$(date +%s)
  W=$S/classes; mkdir -p "$W/cls" "$W/lib"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$here/Text17.java"; expect "Text17 compiles" 0 "$?"
  echo "   -- C1 to C3: a target's owner with an interface; with another superclass; sealed (not final, PermittedSubclasses); Harness not final (a hashed jar)"
  for m in judge-iface judge-super judge-sealed; do mkdir -p "$W/$m/cls" "$W/$m"; plant "$m" "$LIB/cli-0.1.0.jar" "$W/$m/cls"; pj "$LIB/cli-0.1.0.jar" "$W/$m/cli-0.1.0.jar" --replace "achates/cli/EvidenceJudge.class=$W/$m/cls/achates/cli/EvidenceJudge.class"; plib "$W/$m/plib" "$W/$m/cli-0.1.0.jar"; done
  own() {   # own <mode> <listing stop pattern> <shape DIFF count>: the listing stops; the shape half differs from main's and stops
    listing $OTHERS "$W/$1/cli-0.1.0.jar" > "$W/$1/l.out"; x=$?; shape "$LIB" "$W/$1/plib" "$S/decl-none.txt" > "$W/$1/s.out" 2>&1; y=$?
    stopline "$W/$1/l.out"; grep '^DIFF\|^STOP' "$W/$1/s.out" | sed 's/^/      /'
    expect "$1: the listing (exit; the stop); K (c)'s shape half (exit; DIFF lines against main's; a stop)" "2 1 2 $3 1" "$x $(grep -c "$2" "$W/$1/l.out") $y $(grep -c '^DIFF' "$W/$1/s.out") $(grep -c '^STOP' "$W/$1/s.out")"; }
  own judge-iface "^STOP: the target achates/cli/EvidenceJudge.run's owner extends java/lang/Object and implements \[java/io/Serializable\]" 1
  own judge-super "^STOP: the target achates/cli/EvidenceJudge.run's owner extends java/lang/Thread and implements \[\]" 1
  own judge-sealed "^STOP: the target achates/cli/EvidenceJudge.run's owner is not a final class (access 0x0020)" 1
  mkdir -p "$W/hnf/cls" "$W/hnf/lib"; plant harness-nonfinal "$LIB/conformance-0.1.0.jar" "$W/hnf/cls"
  pj "$LIB/conformance-0.1.0.jar" "$W/hnf/lib/conformance-0.1.0.jar" --replace "achates/conformance/Harness.class=$W/hnf/cls/achates/conformance/Harness.class"
  for j in $OTHERS; do [ "$(basename "$j")" = conformance-0.1.0.jar ] || ln -s "$j" "$W/hnf/lib/"; done; ln -s "$LIB/cli-0.1.0.jar" "$W/hnf/lib/cli-0.1.0.jar"
  listing "$W"/hnf/lib/*.jar > "$W/hnf/l.out"; x=$?; shape "$LIB" "$W/hnf/lib" "$S/decl-none.txt" > "$W/hnf/s.out" 2>&1; y=$?; keycode "$LIB" "$W/hnf/lib" "$DECLARED" > "$W/hnf/k.out" 2>&1; z=$?
  stopline "$W/hnf/l.out"
  expect "Harness not final: the listing (exit; stops, one per target of Harness); K (c)'s shape half (exit; DIFF; stop); K (a) (exit; Harness's bytes)" "2 2 2 1 1 1 1" \
    "$x $(grep -c "^STOP: the target achates/conformance/Harness.run[A-Za-z]*'s owner is not a final class (access 0x0021)" "$W/hnf/l.out") $y $(grep -c '^DIFF' "$W/hnf/s.out") $(grep -c '^STOP' "$W/hnf/s.out") $z $(grep -c '^DIFF conformance-0.1.0.jar!achates/conformance/Harness.class: bytes$' "$W/hnf/k.out")"
  echo "   -- C5: a nest's members: GoldenIr's NestMembers naming achates/cli/Other17 (NestHost GoldenIr), outside the pattern"
  mkdir -p "$W/gn/cls"; plant golden-nest "$LIB/cli-0.1.0.jar" "$W/gn/cls"
  pj "$LIB/cli-0.1.0.jar" "$W/gn/cli-0.1.0.jar" --replace "achates/cli/GoldenIr.class=$W/gn/cls/achates/cli/GoldenIr.class" --add "achates/cli/Other17.class=$W/gn/cls/achates/cli/Other17.class"; plib "$W/gn/plib" "$W/gn/cli-0.1.0.jar"
  keycode "$LIB" "$W/gn/plib" "$DECLARED" > "$W/gn/k.out" 2>&1; x=$?; grep '^DIFF' "$W/gn/k.out" | sed 's/^/      /'
  expect "K (a): exit; GoldenIr's bytes (hashed); the nest line (the key would hash Other17, which the pattern does not compare)" "1 1 1" "$x $(grep -c '^DIFF cli-0.1.0.jar!achates/cli/GoldenIr.class: bytes$' "$W/gn/k.out") $(grep -c '^DIFF achates/cli/GoldenIr: .*the key hashes what K (a) does not compare: \[achates/cli/Other17\]$' "$W/gn/k.out")"
  echo "   -- C6, C7: a native method; a class file of version 66.0; of version 65.65535 (a preview class file)"
  mkdir -p "$W/nv/cls" "$W/v66/cls" "$W/vp/cls"; plant native "$W/nv/cls"; plant version "$W/v66/cls" 66 0; plant version "$W/vp/cls" 65 65535
  pj "$LIB/cli-0.1.0.jar" "$W/nv/cli-0.1.0.jar" --add "achates/cli/Native17.class=$W/nv/cls/achates/cli/Native17.class"
  pj "$LIB/cli-0.1.0.jar" "$W/v66/cli-0.1.0.jar" --add "achates/cli/Ver17.class=$W/v66/cls/achates/cli/Ver17.class"
  pj "$LIB/cli-0.1.0.jar" "$W/vp/cli-0.1.0.jar" --add "achates/cli/Ver17.class=$W/vp/cls/achates/cli/Ver17.class"
  listing $OTHERS "$W/nv/cli-0.1.0.jar" > "$W/nv/l.out"; x=$?; stopline "$W/nv/l.out"
  expect "the native method: the listing: exit; the stop; what the JVM says of the class" "2 1 loaded achates.cli.Native17, 1 declared methods" "$x $(grep -c '^STOP: cli-0.1.0.jar!achates/cli/Native17.class: achates/cli/Native17.n()V is native$' "$W/nv/l.out") $(load "$W/nv/cls" achates.cli.Native17)"
  listing $OTHERS "$W/v66/cli-0.1.0.jar" > "$W/v66/l.out"; x=$?; stopline "$W/v66/l.out"
  expect "version 66.0: the listing: exit; the stop; the JVM (an UnsupportedClassVersionError: a line running it is red, never wrong)" "2 1 java.lang.UnsupportedClassVersionError" "$x $(grep -c '^STOP: cli-0.1.0.jar!achates/cli/Ver17.class: class file version 66.0 (the install.s classes are 65.0)$' "$W/v66/l.out") $(load "$W/v66/cls" achates.cli.Ver17 | cut -d: -f1)"
  listing $OTHERS "$W/vp/cli-0.1.0.jar" > "$W/vp/l.out"; x=$?; stopline "$W/vp/l.out"
  expect "version 65.65535: the listing: exit; the stop; the JVM (preview features not enabled: red, never wrong)" "2 1 java.lang.UnsupportedClassVersionError" "$x $(grep -c '^STOP: cli-0.1.0.jar!achates/cli/Ver17.class: class file version 65.65535 (the install.s classes are 65.0)$' "$W/vp/l.out") $(load "$W/vp/cls" achates.cli.Ver17 | cut -d: -f1)"
  echo "   -- C8: a class file under another entry's name (Text17's bytes as achates/cli/Other.class)"
  mkdir -p "$W/wn"; pj "$LIB/cli-0.1.0.jar" "$W/wn/cli-0.1.0.jar" --add "achates/cli/Other.class=$W/cls/achates/cli/Text17.class"; plib "$W/wn/plib" "$W/wn/cli-0.1.0.jar"
  listing $OTHERS "$W/wn/cli-0.1.0.jar" > "$W/wn/l.out"; x=$?; keycode "$LIB" "$W/wn/plib" "$DECLARED" > "$W/wn/k.out" 2>&1; y=$?; stopline "$W/wn/l.out"
  expect "the listing (exit; the stop); K (a) (exit; the stop)" "2 1 2 1" "$x $(grep -c '^STOP: cli-0.1.0.jar!achates/cli/Other.class holds the class achates/cli/Text17 (an entry.s name is its this_class)$' "$W/wn/l.out") $y $(grep -c '^STOP: cli-0.1.0.jar!achates/cli/Other.class holds the class achates/cli/Text17 (an entry.s name is its this_class)$' "$W/wn/k.out")"
  echo "   -- C9: the constant pool's forms: Text17's method name s rewritten as an overlong two-byte form; as a non-ASCII name (U+00E9); with U+0000 appended (C0 80, legal modified UTF-8, which the JVM accepts in a name); the JVM's verdict on each measured"
  for how in overlong nonascii nul; do mkdir -p "$W/u-$how/achates/cli"; python3 -B "$here/plant17.py" utf8 "$W/cls/achates/cli/Text17.class" "$W/u-$how/achates/cli/Text17.class" s "$how"; pj "$LIB/cli-0.1.0.jar" "$W/u-$how/cli-0.1.0.jar" --add "achates/cli/Text17.class=$W/u-$how/achates/cli/Text17.class"; done
  for how in overlong nonascii nul; do listing $OTHERS "$W/u-$how/cli-0.1.0.jar" > "$W/u-$how/l.out"; echo "$?" > "$W/u-$how/x"; stopline "$W/u-$how/l.out"; echo "      the JVM: $(load "$W/u-$how" achates.cli.Text17)"; done
  expect "overlong: the listing: exit; the stop" "2 1" "$(cat "$W/u-overlong/x") $(grep -c '^STOP: cli-0.1.0.jar!achates/cli/Text17.class: constant [0-9]* is not well-formed modified UTF-8 (an overlong two-byte form at offset 0)$' "$W/u-overlong/l.out")"
  expect "non-ASCII name: the listing: exit; the stop" "2 1" "$(cat "$W/u-nonascii/x") $(grep -c "^STOP: cli-0.1.0.jar!achates/cli/Text17.class: the name '\\\\xe9' is not printable ASCII$" "$W/u-nonascii/l.out")"
  expect "a NUL in a name: the listing: exit; the stop" "2 1" "$(cat "$W/u-nul/x") $(grep -c "^STOP: cli-0.1.0.jar!achates/cli/Text17.class: the name 's\\\\x00' is not printable ASCII$" "$W/u-nul/l.out")"
  echo "   -- C10: the bracketing declaration against B's class file (the P45 jar's Bracket16): a wrong access; an interface declared that the class lacks; a bridge method declared as bracketing"
  mkdir -p "$W/br/cls" "$W/br"; "$JDK/bin/javac" -nowarn -proc:none -d "$W/br/cls" -cp "$LIB/*" "$R16/Plants16.java" && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$R16/Gen16.java" classes "$W/br/cls"; expect "Bracket16 and Gen16B compile" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/br/cli-0.1.0.jar" && ( cd "$W/br/cls" && "$JDK/bin/jar" uf "$W/br/cli-0.1.0.jar" achates ); plib "$W/br/plib" "$W/br/cli-0.1.0.jar"
  printf '%s\n' 'class achates/cli/Bracket16 0x0030 java/lang/Object -' 'method achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; 0x0000' > "$W/br/d1.txt"
  printf '%s\n' 'class achates/cli/Bracket16 0x0030 java/lang/Object java/io/Serializable' > "$W/br/d2.txt"
  printf '%s\n' 'method achates/cli/Gen16B.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; 0x0049' > "$W/br/d3.txt"
  shape "$LIB" "$W/br/plib" "$S/decl.txt" > "$W/br/s0.out" 2>&1; expect "the right declaration: exit; last line" "0 K (c), the shapes: the same, every condition holds" "$? $(tail -n 1 "$W/br/s0.out")"
  shape "$LIB" "$W/br/plib" "$W/br/d1.txt" > "$W/br/s1.out" 2>&1; x=$?; stopline "$W/br/s1.out"; expect "operation declared 0x0000 (it is static, 0x0008): exit; the stop" "2 1" "$x $(grep -cE '^STOP: the bracketing method achates/cli/Bracket16\.operation\(.*; is declared access 0x0; B.s class file says 0x8$' "$W/br/s1.out")"
  shape "$LIB" "$W/br/plib" "$W/br/d2.txt" > "$W/br/s2.out" 2>&1; x=$?; stopline "$W/br/s2.out"; expect "Bracket16 declared with an interface: exit; the stop" "2 1" "$x $(grep -c '^STOP: the bracketing class achates/cli/Bracket16 is declared access 0x30, extends java/lang/Object, implements \[java/io/Serializable\]; B.s class file says access 0x0030, extends java/lang/Object, implements \[\]$' "$W/br/s2.out")"
  shape "$LIB" "$W/br/plib" "$W/br/d3.txt" > "$W/br/s3.out" 2>&1; x=$?; stopline "$W/br/s3.out"; expect "Gen16B's bridge method declared: exit; the stop" "2 1" "$x $(grep -cE '^STOP: the bracketing method achates/cli/Gen16B\.operation\(.*; is a bridge or synthetic method$' "$W/br/s3.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
pair)
  echo "== pair (P48 (f), N71): a bracketing method bound to one target; host load $(hostload)"; t0=$(date +%s)
  W=$S/pair; mkdir -p "$W/cls" "$W/lib"
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$REV/Pair16.java"; expect "the reviewer's Pair16 compiles" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar" && ( cd "$W/cls" && "$JDK/bin/jar" uf "$W/lib/cli-0.1.0.jar" achates )
  B1='achates/cli/Pair16.operation(Lachates/conformance/Harness;Ljava/lang/String;Lachates/diff/Diff;)Lachates/conformance/OpResult;'
  B2='achates/cli/Pair16.twice(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;'
  listing --bracketing "$B1=achates/conformance/Harness.runOperation,$B2=achates/conformance/Harness.runOperation" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l.out"; x=$?
  grep 'Pair16' "$W/l.out" | cut -f1,4,6 | sed 's/^/      /'
  expect "exit; operation (bound to runOperation): its invoke of Diff.run refused, of runOperation allowed; twice: the first invoke allowed, the second refused" "0 1 1 1 1" \
    "$x $(grep -c '^refused (an invoke of a target that is not the bracketing method.s own)	.*	achates/cli/Pair16	operation.*achates/diff/Diff.run' "$W/l.out") $(grep -c '^allowed (a bracketing.*	achates/cli/Pair16	operation.*Harness.runOperation' "$W/l.out") $(grep -c '^allowed (a bracketing.*	achates/cli/Pair16	twice' "$W/l.out") $(grep -c '^refused (a bracketing method.s second invoke of its target)	.*	achates/cli/Pair16	twice' "$W/l.out")"
  listing --bracketing "$B1=achates/conformance/Harness.run" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l2.out"; x=$?; stopline "$W/l2.out"
  expect "a binding to Harness.run (result code, not a target): exit; the stop" "2 1" "$x $(grep -cE '^STOP: the bracketing method achates/cli/Pair16\.operation\(.*; is bound to achates/conformance/Harness\.run, which is not a target$' "$W/l2.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
kb)
  echo "== kb (P48 (e)): K (b) as a check; host load $(hostload)"; t0=$(date +%s)
  W=$S/kb; mkdir -p "$W"; mb=$(git -C "$CO" merge-base main HEAD)
  git -C "$CO" diff --name-only "$mb" HEAD > "$W/paths.txt"
  bash "$here/kb17.sh" "$W/paths.txt" > "$W/k0.out"; expect "the branch's own changed paths since the merge base ($(wc -l < "$W/paths.txt") paths): exit; last line" "0 K (b): 0 paths outside" "$? $(tail -n 1 "$W/k0.out")"
  cp "$W/paths.txt" "$W/paths2.txt"; printf '%s\n' 'frontend/cli/build.gradle.kts' 'versions.toml' 'frontend/conformance/src/main/java/achates/conformance/Harness.java' >> "$W/paths2.txt"
  bash "$here/kb17.sh" "$W/paths2.txt" > "$W/k1.out"; x=$?; grep '^DIFF' "$W/k1.out" | sed 's/^/      /'
  expect "with a build file, versions.toml and a hashed module's source planted: exit; the paths named" "1 3" "$x $(grep -c '^DIFF outside' "$W/k1.out")"
  expect "the two sources the nest set is read from, and the CLI's build file, unchanged since the merge base (so the install's ExtractionMemo is main's)" 0 "$(git -C "$CO" diff --name-only "$mb" HEAD -- frontend/cli/src/main/java/achates/cli/ExtractionMemo.java frontend/cli/src/main/java/achates/cli/NearMissCommand.java frontend/cli/build.gradle.kts | wc -l)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
for f in $(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '$3 ~ /^hsperfdata_[^\/]+\/[0-9]+$/ { print $3 }'); do p=${f##*/}; [ -d "/proc/$p" ] || rm -f "/tmp/$f"; done
left=$(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r17-|(^|/)r1[456]-probes|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
expect "left in /tmp by this run (r17- names, a store's layout, a dead JVM's perf data)" 0 "$left"
python3 -B "$R15/scan15.py" since /dev/shm "$S/shm.start" > /dev/null; a=$?; python3 -B "$R15/scan15.py" since /dev/mqueue "$S/mq.start" > /dev/null; b=$?
expect "left in /dev/shm or /dev/mqueue" "0 0" "$a $b"
echo "probes17: $bad BAD"
exit $((bad > 0))
