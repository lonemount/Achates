#!/usr/bin/env bash
# Round 16's probes (architect, M5-mutdeep-f2, 2026-10-12; decision "M5-mutdeep-f2, round 16's form"), limited to F34 and F35 and the notes
# N68 to N70. Each runs in the foreground, in a clean environment (env -i: the JDK's bin, the toolchain's bin and /usr/local/bin:/usr/bin:/bin),
# into private stores under a new scratch directory beneath the worktree's build/ (ignored by git; not /tmp, so that a run ended by a signal
# leaves nothing there); never ACHATES_CACHE's store or the checkout's own files; no Gradle, no Lean build (the conformance runner is the
# checkout's, built). The tmp section makes stores in /tmp under r16- names, as the shapes it measures demand, and removes them.
#   ident    P45 (F34): the identity rule in refs16.py (a class by binary name in its jar; a method by owner, name and descriptor) against every
#            confusion planted: an overload, a lambda's body, a nest member, the same simple name in another package, a sub-package class of a
#            hashed simple name (refs15.py counted it hashed), a class named like a nest member with no NestHost, a bridge method of the name in
#            another class, a bridge method named as bracketing, a wrong descriptor of a target's name, a binary name in two jars, an entry
#            twice in one jar, an overload of a target added to Harness; the reviewer's round-15 plants (Bracket15) by the same rule; K (a)
#            (KeyCode.java) on each planted jar; ident16.py's nest sets (K (a)'s pattern against the key's NestMembers) and duplicate names
#   control  P47: the control-line sentence's identities (control16.py): RunCatalog's forms pass; "--profile=smoke", "--ops=ishl", "--jobs=2" and
#            a near name fail, closed
#   tmp      P46 (F35): the /tmp scan removed: its shapes against K4's walks and the hit rule alone: (a) a line keeping its store beneath an
#            unlistable new directory in /tmp; (b) a line re-creating a leftover's entry at its path (the inode back); (c) round 14's SIGKILL
#            leftover present (nothing judged, K4 equal) and read by a line instead of S_A's copy; (d) B reading its result from a store in /tmp
#            (Hit16 elsewhere: the flag set, no record in its bracket, not shown read; the empty upper says nothing)
#   bash docs/notes/m5-mutdeep-f2-r16/probes16.sh [ident control tmp]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd); R14=$CO/docs/notes/m5-mutdeep-f2-r14; R15=$CO/docs/notes/m5-mutdeep-f2-r15
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
mkdir -p "$CO/build"
S=$(mktemp -d "$CO/build/r16-probes.XXXXXX")
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g" -e "s#/tmp/r16-[a-z]*\.[A-Za-z0-9]*#/tmp/r16-<x>#g" -e "s#/tmp/r14-probes\.[A-Za-z0-9]*#/tmp/r14-probes.<x>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(ident control tmp)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
# every place a probe may leave something outside its scratch, listed at the start (round 15's scan15.py, as the probe's own hygiene) and compared at the end
python3 -B "$R15/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$R15/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$R15/scan15.py" start /dev/mqueue "$S/mq.start"
cleanup() {
  for p in $(cat "$S"/*.pid 2>/dev/null); do kill "$p" 2>/dev/null; done
  for d in /tmp/r16-* $(cat "$S"/left.path 2>/dev/null); do case $d in /tmp/r16-*|/tmp/r14-probes.*) [ -e "$d" ] && [ -O "$d" ] && chmod -R u+rwx "$d" 2>/dev/null && rm -rf "$d" ;; esac; done
  chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"
}
trap cleanup EXIT
root() {   # root <dir>: a scratch root of the checkout, as round 14's probes make it (its lean/AchatesExec a real directory of links)
  local r=$1 p n; mkdir -p "$r/lean/AchatesExec"
  for p in "$CO"/* "$CO"/.[!.]*; do n=$(basename "$p")
    case $n in build|.git|.achates-cache|.gradle|.gradle-user|lean) continue ;; esac; ln -s "$p" "$r/$n"; done
  for p in "$CO"/lean/* "$CO"/lean/.[!.]*; do n=$(basename "$p"); [ "$n" = AchatesExec ] || ln -s "$p" "$r/lean/$n"; done
  for p in "$CO"/lean/AchatesExec/*; do ln -s "$p" "$r/lean/AchatesExec/$(basename "$p")"; done
}
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
NESTS=$CO/frontend/cli/src/main/java
BR16='achates/cli/Bracket16.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;'
BR15='achates/cli/Bracket15.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;'
keycode() { "${ENV[@]}" "$JDK/bin/java" "$CO/docs/notes/m5-mutdeep-f2-r9/KeyCode.java" "$@"; }

for sec in "${secs[@]}"; do case $sec in
ident)
  echo "== ident (P45, F34): the identity rule against every planted confusion; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/ident; mkdir -p "$W/src/achates/cli/sub" "$W/cls" "$W/lib"
  # the reviewer's round-15 plants, from probes15r.sh's text (not edited there): Bracket15 in achates/cli and achates/cli/sub
  cat > "$W/src/achates/cli/sub/Bracket15.java" <<'EOF'
package achates.cli.sub;
import achates.conformance.Harness;
import achates.conformance.OpResult;
public final class Bracket15 {   // the bracketing class's simple name, another package: no bracket here
  public static OpResult operation(Harness h, String n) { return h.runOperation(n); }
}
EOF
  cat > "$W/src/achates/cli/Bracket15.java" <<'EOF'
package achates.cli;
import achates.conformance.Harness;
import achates.conformance.OpResult;
final class Bracket15 {
  static OpResult operation(Harness h, String n) { return h.runOperation(n); }   // the bracketing method (the builder's would open the bracket)
  static OpResult operation(Harness h) { return h.runOperation("iadd"); }        // an overload of its name: no bracket here
  static final class Inner { static OpResult operation(Harness h) { return h.runOperation("iadd"); } }   // a nest member of its name
}
EOF
  "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$W/src/achates/cli/sub/Bracket15.java" "$W/src/achates/cli/Bracket15.java" "$here/Plants16.java" "$here/PlantsSub16.java" \
    && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$here/Gen16.java" classes "$W/cls"; expect "the plants compile (javac: Bracket15, Bracket16, GoldenIr\$Fake, sub/Bracket16, sub/GoldenIr; ASM: Gen16, Gen16B)" 0 "$?"
  cp "$LIB/cli-0.1.0.jar" "$W/lib/cli-0.1.0.jar" && ( cd "$W/cls" && "$JDK/bin/jar" uf "$W/lib/cli-0.1.0.jar" . ); expect "a copy of the install's CLI jar with the plants added" 0 "$?"
  echo "   -- refs16.py: the bracketing methods named by owner, name and descriptor (Bracket16's and Bracket15's)"
  python3 -B "$here/refs16.py" --nests "$NESTS" --bracketing "$BR16,$BR15" $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l16.out"; x=$?
  grep -E '^(allowed \(a bracketing|refused)' "$W/l16.out" | grep -E 'Bracket1[56]|GoldenIr|Gen16' | sort | sed 's/^/      /'
  expect "refs16.py: exit; R (main's two, and GoldenIr\$Fake.x: the pattern counts the plant hashed, so R's closure takes it; K (a) refuses the plant, below)" \
    "0 achates/cli/GoldenIr\$Fake.x(Lachates/conformance/Harness;)Lachates/conformance/OpResult; achates/conformance/Harness.lambda\$run\$1(Ljava/lang/String;)Lachates/conformance/OpResult; achates/conformance/Harness.run(Ljava/util/List;Z)Ljava/util/List;" "$x $(sed -n 's/^R, the result code[^:]*: //p' "$W/l16.out")"
  n() { grep -cE "$1" "$W/l16.out"; }
  expect "allowed as a bracketing method's invoke: exactly Bracket16.operation(Harness,String) and Bracket15.operation(Harness,String)" "2 1 1" \
    "$(n '^allowed \(a bracketing') $(n "^allowed \(a bracketing.*	achates/cli/Bracket16	operation\(Lachates/conformance/Harness;Ljava/lang/String;\)") $(n "^allowed \(a bracketing.*	achates/cli/Bracket15	operation\(Lachates/conformance/Harness;Ljava/lang/String;\)")"
  expect "refused: Bracket16's overload operation(Harness); its lambda's body lambda\$deferred\$0; its nest member Bracket16\$Inner; sub/Bracket16 (another package)" "1 1 1 1" \
    "$(n "^refused.*	achates/cli/Bracket16	operation\(Lachates/conformance/Harness;\)") $(n "^refused.*	achates/cli/Bracket16	lambda\\\$deferred") $(n '^refused.*	achates/cli/Bracket16\$Inner	') $(n '^refused.*	achates/cli/sub/Bracket16	')"
  expect "refused: Bracket15's overload, Bracket15\$Inner, sub/Bracket15 (the reviewer's shapes; round 15 allowed two of them)" "1 1 1" \
    "$(n "^refused.*	achates/cli/Bracket15	operation\(Lachates/conformance/Harness;\)") $(n '^refused.*	achates/cli/Bracket15\$Inner	') $(n '^refused.*	achates/cli/sub/Bracket15	')"
  expect "refused: sub/GoldenIr (a hashed simple name in a sub-package: the caller side by binary name); Gen16's bridge method of the bracketing name; Gen16's wrongDesc (a name of R with a descriptor not R's)" "1 1 1" \
    "$(n '^refused.*	achates/cli/sub/GoldenIr	') $(n '^refused \(an invoke.*	achates/cli/Gen16	operation.*\[bridge\]') $(n '^refused \(an owner and name of R with a descriptor.*	achates/cli/Gen16	wrongDesc')"
  expect "allowed (hashed): GoldenIr\$Fake (named like a nest member: in K (a)'s set, which K (a) then refuses, below)" 1 "$(n '^allowed \(hashed.*	achates/cli/GoldenIr\$Fake	')"
  expect "the install's own call sites, as round 15 counted them (3 allowed on the hashed side, 7 refused on the caller side), still there beside the plants; and 2 more allowed (hashed) from the plant in R: its invoke, and a string \"x\" (its name) in the generator jar" "3 7 2" \
    "$(grep -E '^allowed \(hashed' "$W/l16.out" | grep -c 'conformance-0.1.0.jar') $(grep -E '^refused' "$W/l16.out" | grep -vcE 'Bracket1[56]|GoldenIr|Gen16') $(grep -E '^allowed \(hashed' "$W/l16.out" | grep -cE 'GoldenIr\$Fake|string	\"x\"')"
  echo "   -- refs15.py on the same jar (round 15's identity: the simple name and the method's name; the hashed side by simple name)"
  python3 -B "$R15/refs15.py" --nests "$NESTS" --bracketing Bracket16.operation,Bracket15.operation $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/l15.out"
  expect "refs15.py allowed, with no bracket: the two overloads, the two other-package classes (F34), and sub/GoldenIr as hashed (found by this round's plant)" "2 2 1" \
    "$(grep -cE '^allowed \(a bracketing.*	achates/cli/Bracket1[56]	operation	' "$W/l15.out" | xargs -I{} expr {} - 2) $(grep -cE '^allowed \(a bracketing.*	achates/cli/sub/Bracket1[56]	' "$W/l15.out") $(grep -cE '^allowed \(hashed.*	achates/cli/sub/GoldenIr	' "$W/l15.out")"
  echo "   -- K (a) (KeyCode.java) on the planted CLI jar against the install's"
  mkdir -p "$W/plib"; for j in $OTHERS; do ln -s "$j" "$W/plib/"; done; ln -s "$W/lib/cli-0.1.0.jar" "$W/plib/cli-0.1.0.jar"
  keycode "$LIB" "$W/plib" "$CO" > "$W/k.out" 2>&1; x=$?
  expect "K (a): exit; its one difference is GoldenIr\$Fake (compared by the pattern: only in B); sub/GoldenIr is not compared (the caller side)" "1 1 DIFF cli-0.1.0.jar!achates/cli/GoldenIr\$Fake.class: only in B" \
    "$x $(grep -c '^DIFF.*!' "$W/k.out") $(grep '^DIFF.*!' "$W/k.out")"
  echo "   -- stops (exit 2): a bridge method named as bracketing; a binary name in two jars; an entry twice in one jar; an overload of a target in Harness"
  python3 -B "$here/refs16.py" --nests "$NESTS" --bracketing 'achates/cli/Gen16B.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult;' $OTHERS "$W/lib/cli-0.1.0.jar" > "$W/s1.out"
  expect "Gen16B's bridge method named as bracketing: exit; the stop" "2 STOP: the bracketing method achates/cli/Gen16B.operation(Lachates/conformance/Harness;Ljava/lang/String;)Lachates/conformance/OpResult; is a bridge method" "$? $(grep '^STOP' "$W/s1.out")"
  mkdir -p "$W/x/achates/cli" && cp "$W/cls/achates/cli/Bracket16.class" "$W/x/achates/cli/" && ( cd "$W/x" && "$JDK/bin/jar" cf "$W/lib/extra16.jar" . )
  python3 -B "$here/refs16.py" --nests "$NESTS" --bracketing "$BR16" $OTHERS "$W/lib/cli-0.1.0.jar" "$W/lib/extra16.jar" > "$W/s2.out"
  expect "achates/cli/Bracket16 in the CLI's jar and in extra16.jar: exit; the stop" "2 STOP: the binary name achates/cli/Bracket16 is held by cli-0.1.0.jar and extra16.jar" "$? $(grep '^STOP' "$W/s2.out")"
  mkdir -p "$W/plib2"; for j in $OTHERS; do ln -s "$j" "$W/plib2/"; done; ln -s "$LIB/cli-0.1.0.jar" "$W/plib2/cli-0.1.0.jar"; ln -s "$W/lib/extra16.jar" "$W/plib2/extra16.jar"
  keycode "$LIB" "$W/plib2" "$CO" > "$W/k2.out" 2>&1; expect "K (a) with extra16.jar beside the install's jars: exit; the difference" "1 DIFF extra16.jar: only in B" "$? $(grep -m1 '^DIFF' "$W/k2.out")"
  mkdir -p "$W/dup"; python3 -W ignore - "$W/lib/cli-0.1.0.jar" "$W/dup/cli-0.1.0.jar" "$W/cls/achates/cli/Bracket16.class" <<'EOF'
import shutil, sys, zipfile
shutil.copy(sys.argv[1], sys.argv[2])
with zipfile.ZipFile(sys.argv[2], "a") as z:   # a second entry of the same name (the jar tool refuses; the format allows it)
    z.write(sys.argv[3], "achates/cli/Bracket16.class")
EOF
  python3 -B "$here/refs16.py" --nests "$NESTS" --bracketing "$BR16" $OTHERS "$W/dup/cli-0.1.0.jar" > "$W/s3.out" 2>&1
  expect "the entry achates/cli/Bracket16.class twice in one CLI jar (a copy of the planted jar, named as the CLI's): exit; the stop" "2 STOP: the entry achates/cli/Bracket16.class is in cli-0.1.0.jar 2 times" "$? $(grep '^STOP' "$W/s3.out")"
  mkdir -p "$W/hin" "$W/hout" "$W/hlib" && ( cd "$W/hin" && "$JDK/bin/jar" xf "$LIB/conformance-0.1.0.jar" achates/conformance/Harness.class ) \
    && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$here/Gen16.java" harness "$W/hin" "$W/hout" \
    && cp "$LIB/conformance-0.1.0.jar" "$W/hlib/" && ( cd "$W/hout" && "$JDK/bin/jar" uf "$W/hlib/conformance-0.1.0.jar" achates/conformance/Harness.class ); expect "Harness with an added runOperation(I) in a copy of the conformance jar" 0 "$?"
  for j in $OTHERS; do [ "$(basename "$j")" = conformance-0.1.0.jar ] || ln -s "$j" "$W/hlib/"; done; ln -s "$LIB/cli-0.1.0.jar" "$W/hlib/cli-0.1.0.jar"
  python3 -B "$here/refs16.py" --nests "$NESTS" "$W"/hlib/*.jar > "$W/s4.out"
  expect "a target's name with two methods in its owner: exit; the stop" "2 STOP: the target achates/conformance/Harness.runOperation has 2 methods of that name in its owner ((I)Lachates/conformance/OpResult;, (Ljava/lang/String;)Lachates/conformance/OpResult;)" "$? $(grep '^STOP' "$W/s4.out")"
  keycode "$LIB" "$W/hlib" "$CO" > "$W/k3.out" 2>&1; expect "K (a) on it: exit; the difference" "1 DIFF conformance-0.1.0.jar!achates/conformance/Harness.class: bytes" "$? $(grep -m1 '^DIFF.*!' "$W/k3.out")"
  echo "   -- ident16.py: K (a)'s pattern set against the key's own nests (NestMembers), on the install's CLI jar and on the planted one; duplicate names"
  python3 -B "$here/ident16.py" nests "$NESTS" "$LIB/cli-0.1.0.jar" > "$W/n1.out"; x=$?; sed 's/^/      /' "$W/n1.out"
  expect "the install's CLI jar: exit; nests checked; each 'every hashed class compared'; none 'compared, not hashed'" "0 7 7 0" "$x $(grep -c '^ok' "$W/n1.out") $(grep -c 'every hashed class compared' "$W/n1.out") $(grep -c 'compared, not hashed' "$W/n1.out")"
  python3 -B "$here/ident16.py" nests "$NESTS" "$W/lib/cli-0.1.0.jar" > "$W/n2.out"; x=$?
  expect "the planted CLI jar: exit; GoldenIr's line names GoldenIr\$Fake as compared, not hashed" "0 1" "$x $(grep -c 'GoldenIr: .*compared, not hashed: achates/cli/GoldenIr\$Fake$' "$W/n2.out")"
  python3 -B "$here/ident16.py" dup "$LIB"/*.jar > "$W/d1.out"; expect "the install's 38 jars: a binary name in two jars, or twice in one: exit" 0 "$?"
  python3 -B "$here/ident16.py" dup $OTHERS "$W/lib/cli-0.1.0.jar" "$W/lib/extra16.jar" > "$W/d2.out"; expect "the planted CLI jar with extra16.jar: exit; the name" "1 dup: the binary name achates/cli/Bracket16 is held by cli-0.1.0.jar and extra16.jar" "$? $(cat "$W/d2.out")"
  python3 -B "$here/ident16.py" dup $OTHERS "$W/dup/cli-0.1.0.jar" > "$W/d3.out"; expect "the jar with the entry twice: exit; the name" "1 dup: the entry achates/cli/Bracket16.class is in cli-0.1.0.jar 2 times" "$? $(cat "$W/d3.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
control)
  echo "== control (P47): the control-line sentence's identities (control16.py); host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/control; mkdir -p "$W"
  printf '%s\n' 'conformance --ops all --profile quick' 'conformance --ops all --profile deep' 'diff --method all --profile smoke' 'diff --method all --profile quick' 'diff --method all --profile deep' 'evidence --all' > "$W/gate"
  printf '%s\n' 'conformance --root <root> --cases <cases> --ops ishl --profile smoke --mutation-rows --jobs 2 --cache-below <below>' \
    'diff --method all --profile quick --mutation-rows --built <built> --cache <store> --stop-at-first-mismatch' \
    'evidence --all --profile deep --show 3 --mutation-rows' \
    'diff --method all --profile smoke --ir-rewrite <r> --rewrite-report <out> --mutation-rows' > "$W/ok"
  printf '%s\n' 'conformance --root <root> --ops ishl --profile=smoke --mutation-rows' 'conformance --root <root> --ops=ishl --profile smoke --mutation-rows' \
    'diff --method all --profile quick --jobs=2 --mutation-rows' 'evidence --all --profiles deep --mutation-rows' 'diff --methods all --profile quick --mutation-rows' > "$W/bad"
  python3 -B "$here/control16.py" "$W/gate" "$W/ok" > "$W/ok.out"; x=$?; sed 's/^/      /' "$W/ok.out"
  expect "RunCatalog's forms (P28's), the harness's and a plant's options whole words: exit; lines ok" "0 4" "$x $(grep -c '^ok' "$W/ok.out")"
  python3 -B "$here/control16.py" "$W/gate" "$W/bad" > "$W/bad.out"; x=$?; sed 's/^/      /' "$W/bad.out"
  expect "an option joined to its value by '=' (--profile=smoke, --ops=ishl, --jobs=2), a near name (--profiles, --methods): exit; each line fails, closed" "1 5" "$x $(grep -c '^FAIL' "$W/bad.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
tmp)
  echo "== tmp (P46, F35): the /tmp scan's shapes against K4's walks and the hit rule alone; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/tmp16; mkdir -p "$W/cp" "$W/home" "$W/tmp"; : > "$S/left.path"
  printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$W/P14.java"; "$JDK/bin/javac" -d "$W/cp" "$W/P14.java"
  printf '%s\n' '{"v":"achates-value/0.1","args":[1,2]}' > "$W/in.ndjson"
  jr() {   # jr <store>: jvm-run (a line of A or B) into the store, as P41's lines ran it; prints the exit
    ( cd "$W" && "${ENV[@]}" HOME="$W/home" TMPDIR="$W/tmp" ACHATES_CACHE="$1" "$CO/bin/achates" jvm-run --classpath "$W/cp" --method 'P14#add(II)I' --inputs "$W/in.ndjson" < /dev/null > "$W/run.$(basename "$(dirname "$1")").$(basename "$1")" 2>&1; echo $? ); }
  k4() { python3 -B "$R14/walk14.py" same "$1" "$2" > /dev/null; echo $?; }   # K4's walks compared whole: 0 the same, 1 red
  entries() { find "$1" -type f 2>/dev/null | wc -l; }
  echo "   -- (a) a line of B keeps its store beneath a new directory in /tmp that cannot be listed (F35 (a)); S_B, the measured store, stays empty"
  mkdir -p "$W/a/SA" "$W/a/SB"; U=$(mktemp -d /tmp/r16-unl.XXXXXX); echo "$U" >> "$S/left.path"
  xa=$(jr "$W/a/SA"); xb=$(jr "$U/store"); chmod 000 "$U"
  expect "A's line into S_A (exit, entries); B's line into /tmp/r16-unl/store (exit); then the directory mode 000; S_B's entries; K4's walks of S_A and S_B (1: red)" "0 1 0 0 1" "$xa $(entries "$W/a/SA") $xb $(entries "$W/a/SB") $(k4 "$W/a/SA" "$W/a/SB")"
  chmod 700 "$U"
  echo "   -- (b) a leftover store in /tmp (an earlier line's); a line of B re-creates its entry at the same path (F35 (b): the inode back on this /tmp, $(stat -f -c %T /tmp))"
  L=$(mktemp -d /tmp/r16-left.XXXXXX); echo "$L" >> "$S/left.path"; mkdir -p "$W/b/SA" "$W/b/SB"
  xl=$(jr "$L/store"); e=$(find "$L/store" -type f | head -n 1); i0=$(stat -c %i "$e"); rm -f "$e"
  xa=$(jr "$W/b/SA"); xb=$(jr "$L/store"); i1=$(stat -c %i "$e" 2>/dev/null || echo gone)
  expect "the earlier line into the leftover (exit); its entry removed; B's line into the leftover again (exit): the entry back at its path; S_B's entries; K4's walks (1: red)" "0 0 back 0 1" \
    "$xl $xb $([ -f "$e" ] && echo back || echo gone) $(entries "$W/b/SB") $(k4 "$W/b/SA" "$W/b/SB")"
  echo "      the re-created entry's inode: $([ "$i0" = "$i1" ] && echo "reused ($i0)" || echo "new ($i0, then $i1)"): what the file system allocated between the removal and the re-creation decides it (the reviewer measured a reuse; a JVM that makes other files in between gets a new one), so neither is an identity; K4 is red either way"
  echo "   -- (c) round 14's reviewer's case: a run ended by SIGKILL leaves a store in /tmp; K4's two lines beside it; then a line that reads it"
  before=$(ls -d /tmp/r14-probes.* 2>/dev/null | sort)
  ( setsid bash "$R14/probes14.sh" hit > "$W/killed.out" 2>&1 & echo $! > "$W/killed.pid"; wait ) 2> /dev/null &
  for i in $(seq 1 600); do [ -s "$W/killed.pid" ] && break; sleep 0.1; done; pid=$(cat "$W/killed.pid")
  made=""; for i in $(seq 1 1800); do
    made=$(comm -13 <(echo "$before") <(ls -d /tmp/r14-probes.* 2>/dev/null | sort) | head -n 1)
    [ -n "$made" ] && [ "$(python3 -B "$R14/walk14.py" layout "$made" > /dev/null 2>&1; echo $?)" = 1 ] && break; sleep 0.1; done
  kill -KILL -- "-$pid" 2>/dev/null; wait 2> /dev/null
  for i in $(seq 1 50); do pgrep -g "$pid" > /dev/null || break; sleep 0.1; done
  echo "$made" >> "$S/left.path"
  expect "the run ended by SIGKILL once its first store entry existed: its scratch left in /tmp, holding a store's layout (round 14's scan of /tmp would be red: exit 1)" "yes 1 1" \
    "$([ -n "$made" ] && [ -d "$made" ] && echo yes || echo no) $(python3 -B "$R14/walk14.py" layout "$made" > /dev/null 2>&1; echo $?) $(python3 -B "$R14/walk14.py" layout /tmp > /dev/null 2>&1; echo $?)"
  mkdir -p "$W/c/SA" "$W/c/SB"; xa=$(jr "$W/c/SA"); xb=$(jr "$W/c/SB")
  expect "K4 beside the leftover: A's and B's lines into new stores (exits; entries); the walks compared whole (0: the same, nothing of /tmp judged, nothing inconclusive)" "0 0 1 1 0" "$xa $xb $(entries "$W/c/SA") $(entries "$W/c/SB") $(k4 "$W/c/SA" "$W/c/SB")"
  mkdir -p "$W/d/SB"; xb=$(jr "$L/store")   # a line of B given the leftover store (case (b)'s, which holds its result): it reads there and keeps nothing in S_B
  expect "a line of B that reads its result from the leftover store instead of S_A's copy, keeping nothing in S_B: its exit; its output equal to A's; S_B's entries; K4's walks (1: red)" "0 same 0 1" \
    "$xb $(cmp -s "$W/run.c.SA" "$W/run.$(basename "$L").store" && echo same || echo differs) $(entries "$W/d/SB") $(k4 "$W/c/SA" "$W/d/SB")"
  echo "   -- (d) the hit rule alone: B reads a result from a store in /tmp through its own MemoCache, not the measured layered store (Hit16 elsewhere)"
  E=$(mktemp -d /tmp/r16-else.XXXXXX); echo "$E" >> "$S/left.path"
  c="$S/hit-cls" w="$S/witness" t="$S/target"; mkdir -p "$c" "$w" "$t"
  printf '%s\n' 'public class T14 { static int x; public static void t() { x++; } }' > "$w/T14.java"; printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$t/P14.java"
  "$JDK/bin/javac" -nowarn -d "$w" "$w"/*.java && "$JDK/bin/javac" -nowarn -d "$t" "$t"/*.java \
    && "$JDK/bin/javac" -nowarn -d "$c" -cp "$LIB/*" "$R14/Rec14Store.java" "$R14/Hit14.java" "$here/Hit16.java"; expect "Hit16 compiles with round 14's prototype" 0 "$?"
  root "$S/root"
  ( cd "$S/root" && "${ENV[@]}" "$JDK/bin/java" -cp "$c:$LIB/*" achates.cli.Hit16 elsewhere "$S/h16" "$S/root" "$w" "$t" "$E/store" ) 2>&1 | mask > "$W/h16.out"; x=${PIPESTATUS[0]}
  sed 's/^/ /' "$W/h16.out"; expect "Hit16 elsewhere: exit" 0 "$x"
  for d in $(cat "$S/left.path"); do case $d in /tmp/r16-*|/tmp/r14-probes.*) [ -O "$d" ] && chmod -R u+rwx "$d" 2>/dev/null && rm -rf "$d" ;; esac; done
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
# the probe's own hygiene: nothing left outside its scratch (a dead JVM's perf data removed, as the next JVM's start would)
for f in $(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '$3 ~ /^hsperfdata_[^\/]+\/[0-9]+$/ { print $3 }'); do p=${f##*/}; [ -d "/proc/$p" ] || rm -f "/tmp/$f"; done
left=$(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r16-|(^|/)r14-probes|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
expect "left in /tmp by this run (r16- names, r14-probes names, a store's layout, a dead JVM's perf data)" 0 "$left"
python3 -B "$R15/scan15.py" since /dev/shm "$S/shm.start" > /dev/null; a=$?; python3 -B "$R15/scan15.py" since /dev/mqueue "$S/mq.start" > /dev/null; b=$?
expect "left in /dev/shm or /dev/mqueue" "0 0" "$a $b"
echo "probes16: $bad BAD"
exit $((bad > 0))
