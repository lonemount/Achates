#!/usr/bin/env bash
# Reviewer step 2 of M5-mutdeep-f2 (2026-10-16): step 0's plants (probes13r.sh to probes18r.sh) aimed at the builder's checks that replace
# the prototypes they were written against. The checks are compiled from the checkout's mutation/ into a private directory, as
# mutation/key-check.sh compiles them, and run on planted copies of the install's jars; nothing of the checkout is written, no Gradle, no
# Lean build, nothing of /cache/achates. Each section prints ok/BAD lines; the run exits 1 on any BAD.
#   listing  item 5 and 7 (b): the built listing (References check) and its declaration (brackets.tsv) on planted bracketing methods:
#            a well-formed one allowed; a second target refused; the target twice, the target before the open, an undeclared opener,
#            a Synthetic attribute (N75) each a stop; an overload, a nest member and a sub-package class of the declared name refused;
#            a handle to OpResult::asCached, a lambda invoking a target and a distinctive string refused (probes13r handles, probes15r
#            brackets, probes16r pair, probes17r synth)
#   keep     item 12's keep half (KeepCode): the reviewer's nop before EvidenceJudge.run (tools/Keep17.java) red at instruction 0, with
#            F38's comment in a copy of B's sources and the check run from that copy's root still red; the listing, K (a) and the
#            shape half pass it (probes17r keep, probes18r f39)
#   r16      F36 (tools/Sub16.java judge: EvidenceJudge not final, run not private, a subclass invoking it) and F37 (Sub16 mr: a
#            multi-release CLI jar) against the built listing, K (a), the shape half and the keep half (probes16r sub, mr; probes17r r16)
#   jars     item 10's K (a) on jar plants: picocli's versioned entry with other bytes (a4); the CLI jar with no manifest (N76/A10); a
#            local header naming an entry differently from the central directory (N77); an entry twice; an extra jar; a resource only
#            in B; GoldenIr's NestMembers naming another class (probes17r a4, mf; probes16r nest)
#   reader   item 6's one reader (ClassFiles): Call17 (B's nestHash(ConformanceCommand.class)) and a handle to nestHash in the jar the
#            set is read from, each a stop; another declared list a stop; the reader's class absent, each user a stop (probes18r readers)
#   kb       item 11's K (b) (ChangedPaths) with R2 as its literal: the branch passes; R2 plus a line, R2 narrowed, R0 beside R2, another
#            build file, scripts/, a hashed module's source each red; a missing argument a stop
#   fresh    F44 (round 2): Б2 (f)'s fresh lines (GateListing.freshNames) on the builder's two inputs and on a word that holds the date inside
#            it (tools/Fresh.java): the first fresh, the second a STOP, the third a STOP (the whole-word rule; a substring replacement
#            passes the first two and calls the third fresh)
#   bash tests/fixtures/review/M5-mutdeep-f2/step2.sh [section ...]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd); REV=$here/tools
R17=$CO/docs/notes/m5-mutdeep-f2-r17; R16=$CO/docs/notes/m5-mutdeep-f2-r16
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
JDK=/opt/java/openjdk; INSTALL=$CO/frontend/cli/build/install/achates; LIB=$INSTALL/lib
[ -f "$LIB/cli-0.1.0.jar" ] || { echo "the install's CLI jar is not there"; exit 2; }
mkdir -p "$CO/build"; S=$(mktemp -d "$CO/build/s2rev.XXXXXX"); mkdir -p "$S/home" "$S/tmp" "$S/cls" "$S/empty"
TR=()
cleanup() { chmod -R u+rwx "$S" "${TR[@]}" 2>/dev/null; [ "${KEEP:-0}" = 1 ] || rm -rf "$S" "${TR[@]}"; }
trap cleanup EXIT
ENV=(env -i PATH="$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8)
NICE=(nice -n "${NICENESS:-0}")
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted [$2], got [$3]"; bad=$((bad + 1)); fi; }
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
ASM="$LIB/asm-9.10.1.jar:$LIB/asm-tree-9.10.1.jar"
# the built checks, compiled as mutation/key-check.sh compiles them: empty class and source paths
"${NICE[@]}" "$JDK/bin/javac" --release 21 --enable-preview --class-path "$S/empty" --source-path "$S/empty" -d "$S/cls" \
  "$CO"/mutation/{ClassFiles,KeyCode,KeepCode,ShapeCode,References,StoreWalk,ChangedPaths}.java 2> "$S/javac.err" || { cat "$S/javac.err"; exit 2; }
chk() { "${NICE[@]}" "${ENV[@]}" "$JDK/bin/java" --enable-preview -XX:-UsePerfData --class-path "$S/cls" "$@"; }
pj() { "${NICE[@]}" python3 -B -W ignore "$R17/plant17.py" jar "$@"; }
plib() {   # plib <dir> <cli jar> [<name>=<jar>]...: the install's other jars linked beside a planted CLI jar (and other planted jars by name)
  local d=$1 j; mkdir -p "$d"; for j in $OTHERS; do ln -s "$j" "$d/"; done; ln -s "$2" "$d/cli-0.1.0.jar"; shift 2
  for j in "$@"; do ln -sfn "${j#*=}" "$d/${j%%=*}"; done; }
listing() { local decl=$1 lib=$2; chk References check "$LIB/cli-0.1.0.jar" "$CO/mutation/nests.txt" "$decl" $(ls "$lib"/*.jar | grep -v '/cli-0.1.0.jar$') "$lib/cli-0.1.0.jar"; }
keyc() { chk KeyCode "$1" "$2" "$CO/mutation/nests.txt"; }
keep() { chk KeepCode "$1" "$2" "$CO/mutation/nests.txt"; }
shape() { chk ShapeCode "$1" "$2" "${3:-$CO/mutation/brackets.tsv}"; }
lastline() { tail -n 1 "$1"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(listing keep r16 jars reader kb walker domain hits k0 j1 race literal fresh trace)

for sec in "${secs[@]}"; do case $sec in
listing)
  echo "== listing: planted bracketing methods against the built listing and its declaration"; t0=$(date +%s)
  W=$S/listing; mkdir -p "$W/src/achates/cli/sub" "$W/cls" "$W/mc"
  cp "$REV/Plants2.java" "$W/src/achates/cli/Plants2.java"; cp "$REV/Sub2.java" "$W/src/achates/cli/sub/Over2.java"
  # MutationCalls without its operation method, so that a plant may hold Harness.runOperation's one binding
  python3 - "$CO/frontend/cli/src/main/java/achates/cli/MutationCalls.java" "$W/src/achates/cli/MutationCalls.java" <<'EOF_PY'
import re, sys
t = open(sys.argv[1]).read()
i = t.index("    static OpResult operation(")
j = t.index("    static OpResult vectors(")
open(sys.argv[2], "w").write(t[:i] + t[j:])
EOF_PY
  "${NICE[@]}" "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$W/src/achates/cli/Plants2.java" "$W/src/achates/cli/sub/Over2.java" "$W/src/achates/cli/MutationCalls.java"
  expect "the plants and the reduced MutationCalls compile" 0 "$?"
  D='(Lachates/conformance/Harness;Ljava/lang/String;Lachates/cli/MutationHits$Trace;)Lachates/conformance/OpResult;'
  DS='(Lachates/conformance/Harness;Ljava/lang/String;Lachates/diff/Diff;Lachates/cli/MutationHits$Trace;)Lachates/conformance/OpResult;'
  decl() {   # decl <out> <class> <descriptor> [flags]: brackets.tsv with runOperation's binding moved to <class>.op
    grep -v 'MutationCalls.operation' "$CO/mutation/brackets.tsv" | awk -v l="$(printf 'bracket\tachates/cli/%s.op%s\tachates/conformance/Harness.runOperation\t48\tjava/lang/Object\t\t%s' "$2" "$3" "${4:-8}")" \
      'BEGIN { done = 0 } /^(open|close)\t/ && !done { print l; done = 1 } { print }' > "$1"; }
  case_jar() {   # case_jar <name> <class>...: the install's CLI jar with the reduced MutationCalls and the named plant classes
    local n=$1 c a=(); shift; for c in "$@"; do a+=(--add "achates/cli/$c.class=$W/cls/achates/cli/$c.class"); done
    pj "$LIB/cli-0.1.0.jar" "$W/$n.jar" --replace "achates/cli/MutationCalls.class=$W/cls/achates/cli/MutationCalls.class" "${a[@]}"; plib "$W/lib-$n" "$W/$n.jar"; }
  run_case() { listing "$1" "$W/lib-$2" > "$W/$2.out" 2>&1; echo $?; }
  decl "$W/d-good.tsv" Good2 "$D"; case_jar good Good2
  expect "the original declaration on the reduced jar with Good2: a stop (Good2.op opens a bracket undeclared)" "2 1" "$(run_case "$CO/mutation/brackets.tsv" good) $(grep -c '^STOP: .*undeclared method opens a bracket: achates/cli/Good2.op' "$W/good.out")"
  x=$(run_case "$W/d-good.tsv" good)
  expect "Good2.op declared (open, one invoke, close): exit; its invoke allowed; counts' caller side as the install's" "0 1 allowed caller=4" \
    "$x $(grep -c $'^allowed\tcli-0.1.0.jar\tachates/cli/Good2.op' "$W/good.out") $(grep -o 'allowed caller=[0-9]*' "$W/good.out")"
  decl "$W/d-second.tsv" Second2 "$DS"; case_jar second Second2; x=$(run_case "$W/d-second.tsv" second)
  expect "Second2.op (a second target, Diff.run, inside its bracket): exit; Diff.run refused; runOperation allowed" "1 1 1" \
    "$x $(grep -c $'^refused\tcli-0.1.0.jar\tachates/cli/Second2.op.*achates/diff/Diff.run' "$W/second.out") $(grep -c $'^allowed\tcli-0.1.0.jar\tachates/cli/Second2.op.*runOperation' "$W/second.out")"
  decl "$W/d-twice.tsv" Twice2 "$D"; case_jar twice Twice2; x=$(run_case "$W/d-twice.tsv" twice)
  expect "Twice2.op (its target twice): exit; the stop on the order/count" "2 1" "$x $(grep -c '^STOP: .*bracket API order/count for achates/cli/Twice2.op' "$W/twice.out")"
  decl "$W/d-late.tsv" Late2 "$D"; case_jar late Late2; x=$(run_case "$W/d-late.tsv" late)
  expect "Late2.op (the target before the open): exit; the stop" "2 1" "$x $(grep -c '^STOP: .*bracket API order/count for achates/cli/Late2.op' "$W/late.out")"
  case_jar undecl Good2 Undeclared2; x=$(run_case "$W/d-good.tsv" undecl)
  expect "Undeclared2.op opens a bracket, not declared: exit; the stop" "2 1" "$x $(grep -c '^STOP: .*undeclared method opens a bracket: achates/cli/Undeclared2.op' "$W/undecl.out")"
  decl "$W/d-over.tsv" Over2 "$D"; case_jar over Over2 'Over2$Inner'
  pj "$W/over.jar" "$W/over2.jar" --add "achates/cli/sub/Over2.class=$W/cls/achates/cli/sub/Over2.class"; plib "$W/lib-over2" "$W/over2.jar"
  x=$(run_case "$W/d-over.tsv" over2)
  expect "Over2.op declared; its overload, a nest member's op and achates/cli/sub/Over2.op invoke the target: exit; refused: overload, Inner, sub" "1 1 1 1" \
    "$x $(grep -c $'^refused\tcli-0.1.0.jar\tachates/cli/Over2.op(Lachates/conformance/Harness;)' "$W/over2.out") $(grep -c $'^refused\tcli-0.1.0.jar\tachates/cli/Over2\\$Inner.op' "$W/over2.out") $(grep -c $'^refused\tcli-0.1.0.jar\tachates/cli/sub/Over2.op' "$W/over2.out")"
  for p in Handle2 Lambda2 Name2; do
    case_jar "p$p" Good2 "$p"; x=$(run_case "$W/d-good.tsv" "p$p")
    expect "$p beside Good2: exit; refused lines naming $p" "1 1" "$x $(grep -c "^refused.*achates/cli/$p" "$W/p$p.out")"
  done
  # N75: Good2.op with a Synthetic attribute (JVMS 4.7.8) and no ACC_SYNTHETIC flag
  "${NICE[@]}" python3 -B "$REV/synth17.py" "$W/cls/achates/cli/Good2.class" "$W/Good2s.class" op "$D" > "$W/synth.log" 2>&1
  expect "synth17.py adds the Synthetic attribute to Good2.op" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/synth.jar" --replace "achates/cli/MutationCalls.class=$W/cls/achates/cli/MutationCalls.class" --add "achates/cli/Good2.class=$W/Good2s.class"; plib "$W/lib-synth" "$W/synth.jar"
  x=$(run_case "$W/d-good.tsv" synth)
  expect "Good2.op with a Synthetic attribute: exit; the stop" "2 1" "$x $(grep -c '^STOP: .*bridge or synthetic bracket: achates/cli/Good2.op' "$W/synth.out")"
  shape "$LIB" "$W/lib-synth" "$W/d-good.tsv" > "$W/synth-shape.out" 2>&1; x=$?
  expect "the shape half on it, against the same declaration: exit; a STOP naming Good2.op" "2 1" "$x $(grep -c '^STOP: .*Good2.op' "$W/synth-shape.out")"
  decl "$W/d-flags.tsv" Good2 "$D" 10; shape "$LIB" "$W/lib-good" "$W/d-flags.tsv" > "$W/flags-shape.out" 2>&1; x=$?
  expect "the shape half with Good2.op's declared flags 10 (private) where the class file has 8: exit; a line naming Good2.op" "2 1" "$x $(grep -c 'Good2.op' "$W/flags-shape.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
keep)
  echo "== keep: the reviewer's nop before EvidenceJudge.run against the built keep half"; t0=$(date +%s)
  W=$S/keep; mkdir -p "$W/cls"
  "${NICE[@]}" "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Keep17.java" "$LIB/cli-0.1.0.jar" "$W/cls" > "$W/keep17.log" 2>&1
  expect "Keep17 writes the nop'd EvidenceJudge.class" 1 "$(ls "$W/cls/achates/cli/EvidenceJudge.class" 2>/dev/null | wc -l)"
  pj "$LIB/cli-0.1.0.jar" "$W/cli.jar" --replace "achates/cli/EvidenceJudge.class=$W/cls/achates/cli/EvidenceJudge.class"; plib "$W/lib" "$W/cli.jar"
  keep "$LIB" "$LIB" > "$W/base.out" 2>&1; x=$?
  expect "the keep half on the install against itself: exit; M's methods (EvidenceJudge read, run, write); last line" "0 3 K(c) keep: 0 differences; 3 A methods; 3 B methods" \
    "$x $(grep '^M: ' "$W/base.out" | grep -o 'achates/cli/EvidenceJudge\.\(read\|run\|write\)(' | wc -l) $(lastline "$W/base.out")"
  keep "$LIB" "$W/lib" > "$W/nop.out" 2>&1; x=$?
  expect "B the nop'd jar: exit; the DIFF at run's instruction 0" "1 1" "$x $(grep -c '^DIFF achates/cli/EvidenceJudge.run(.*: instruction 0: A CodeLine\[opcode=1, operands=\[\]\] | B CodeLine\[opcode=0, operands=\[\]\]$' "$W/nop.out")"
  mkdir -p "$W/co/frontend/cli/src/main"; cp -r "$CO/frontend/cli/src/main/java" "$W/co/frontend/cli/src/main/java"
  printf '%s\n' '// nestHash(EvidenceJudge.class)' '// OWN_CLASSES = List.of(EvidenceJudge.class)' >> "$W/co/frontend/cli/src/main/java/achates/cli/EvidenceJudge.java"
  ( cd "$W/co" && keep "$LIB" "$W/lib" ) > "$W/src.out" 2>&1; x=$?
  expect "the same from a copy of B's sources holding F38's comment (the check run from that copy's root): exit; the DIFF" "1 1" "$x $(grep -c '^DIFF achates/cli/EvidenceJudge.run(' "$W/src.out")"
  listing "$CO/mutation/brackets.tsv" "$W/lib" > "$W/l.out" 2>&1; x=$?; listing "$CO/mutation/brackets.tsv" "$LIB" > "$W/l0.out" 2>&1
  expect "the listing on the nop'd jar: exit; counts as the install's" "0 yes" "$x $([ "$(grep '^counts' "$W/l.out")" = "$(grep '^counts' "$W/l0.out")" ] && echo yes || echo no)"
  keyc "$LIB" "$W/lib" > "$W/ka.out" 2>&1; x=$?
  expect "K (a) on it (EvidenceJudge is not hashed): exit" 0 "$x"
  shape "$LIB" "$W/lib" > "$W/sh.out" 2>&1; x=$?
  expect "the shape half on it: exit" 0 "$x"
  echo "   $(( $(date +%s) - t0 )) s" ;;
r16)
  echo "== r16: F36 and F37 shapes against the built checks"; t0=$(date +%s)
  W=$S/r16; mkdir -p "$W/sub"
  "${NICE[@]}" "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" judge "$LIB/cli-0.1.0.jar" "$W/sub" > "$W/sub.log" 2>&1; expect "Sub16 judge written" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/sub.jar" --replace "achates/cli/EvidenceJudge.class=$W/sub/achates/cli/EvidenceJudge.class" --add "achates/cli/Judge16.class=$W/sub/achates/cli/Judge16.class"; plib "$W/libsub" "$W/sub.jar"
  listing "$CO/mutation/brackets.tsv" "$W/libsub" > "$W/ls.out" 2>&1; x=$?
  expect "F36: the listing: exit (a stop)" 2 "$x"; sed 's/^/      /' "$W/ls.out" | grep STOP | cut -c1-220
  shape "$LIB" "$W/libsub" > "$W/ss.out" 2>&1; x=$?
  expect "F36: the shape half: exit; DIFF lines (EvidenceJudge's flags, run's flags)" "2 2" "$x $(grep -c '^DIFF' "$W/ss.out")"; grep -E '^(DIFF|STOP)' "$W/ss.out" | sed 's/^/      /' | cut -c1-220
  keep "$LIB" "$W/libsub" > "$W/ks.out" 2>&1; x=$?
  expect "F36: the keep half (run's code unchanged, a new method of B in no M): exit" 0 "$x"
  "${NICE[@]}" "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Sub16.java" mr "$LIB/cli-0.1.0.jar" "$W/mr.jar" > "$W/mr.log" 2>&1; expect "Sub16 mr written" 0 "$?"; plib "$W/libmr" "$W/mr.jar"
  listing "$CO/mutation/brackets.tsv" "$W/libmr" > "$W/lm.out" 2>&1; x=$?
  expect "F37: the listing: exit (a stop)" 2 "$x"; grep STOP "$W/lm.out" | sed 's/^/      /' | cut -c1-220
  keyc "$LIB" "$W/libmr" > "$W/km.out" 2>&1; x=$?
  expect "F37: K (a): exit (a stop)" 2 "$x"; grep STOP "$W/km.out" | sed 's/^/      /' | cut -c1-220
  keep "$LIB" "$W/libmr" > "$W/kk.out" 2>&1; x=$?
  expect "F37: the keep half: exit (a stop)" 2 "$x"; grep STOP "$W/kk.out" | sed 's/^/      /' | cut -c1-220
  echo "   $(( $(date +%s) - t0 )) s" ;;
jars)
  echo "== jars: K (a) and the listing on jar plants"; t0=$(date +%s)
  W=$S/jars; mkdir -p "$W"; P=$(ls "$LIB"/picocli-*.jar); PN=$(basename "$P")
  printf 'rv2' > "$W/other.bin"
  pj "$P" "$W/$PN" --replace "META-INF/versions/9/module-info.class=$W/other.bin"; plib "$W/lib-a4" "$LIB/cli-0.1.0.jar" "$PN=$W/$PN"
  keyc "$LIB" "$W/lib-a4" > "$W/a4.out" 2>&1; x=$?
  expect "a4: picocli's versioned module-info with other bytes: K (a) exit; a DIFF naming it" "1 1" "$x $(grep -c "^DIFF .*$PN.*META-INF/versions/9/module-info.class" "$W/a4.out")"
  pj "$LIB/cli-0.1.0.jar" "$W/nomf.jar" --drop META-INF/MANIFEST.MF; plib "$W/lib-nomf" "$W/nomf.jar"
  keyc "$LIB" "$W/lib-nomf" > "$W/nomf-k.out" 2>&1; x=$?; listing "$CO/mutation/brackets.tsv" "$W/lib-nomf" > "$W/nomf-l.out" 2>&1; y=$?
  expect "no manifest in the CLI jar (N76, A10): K (a) exit; the listing exit" "2 2" "$x $y"
  cp "$LIB/cli-0.1.0.jar" "$W/loc.jar"
  python3 - "$W/loc.jar" <<'EOF_PY'
import struct, sys, zipfile
p = sys.argv[1]
with zipfile.ZipFile(p) as z: off = z.getinfo("achates/cli/EvidenceJudge.class").header_offset
d = bytearray(open(p, "rb").read()); nlen = struct.unpack_from("<H", d, off + 26)[0]
assert bytes(d[off + 30:off + 30 + nlen]) == b"achates/cli/EvidenceJudge.class"
d[off + 30:off + 30 + nlen] = b"achates/cli/EvidenceJudgf.class"; open(p, "wb").write(d)
EOF_PY
  plib "$W/lib-loc" "$W/loc.jar"
  keyc "$LIB" "$W/lib-loc" > "$W/loc-k.out" 2>&1; x=$?; listing "$CO/mutation/brackets.tsv" "$W/lib-loc" > "$W/loc-l.out" 2>&1; y=$?; keep "$LIB" "$W/lib-loc" > "$W/loc-c.out" 2>&1; z=$?
  expect "a local header naming EvidenceJudge.class differently from the central directory (N77): K (a), listing, keep half exits (a stop, never a traceback or a pass)" "2 2 2" "$x $y $z"
  for f in loc-k loc-l loc-c; do grep -m1 STOP "$W/$f.out" | sed 's/^/      /' | cut -c1-200; done
  pj "$LIB/cli-0.1.0.jar" "$W/dup.jar" --dup "achates/cli/EvidenceJudge.class=$W/other.bin"; plib "$W/lib-dup" "$W/dup.jar"
  keyc "$LIB" "$W/lib-dup" > "$W/dup-k.out" 2>&1; x=$?; listing "$CO/mutation/brackets.tsv" "$W/lib-dup" > "$W/dup-l.out" 2>&1; y=$?
  expect "an entry twice in the CLI jar: K (a) and the listing exits" "2 2" "$x $y"
  cp "$LIB/verify-0.1.0.jar" "$W/extra-0.1.0.jar"; plib "$W/lib-extra" "$LIB/cli-0.1.0.jar" "extra-0.1.0.jar=$W/extra-0.1.0.jar"
  keyc "$LIB" "$W/lib-extra" > "$W/extra-k.out" 2>&1; x=$?
  expect "a jar only in B (a copy of verify's, so each class held by two jars): K (a) exit (a stop)" 2 "$x"
  printf 'rv2\n' > "$W/res.txt"; pj "$LIB/cli-0.1.0.jar" "$W/res.jar" --add "achates/cli/rv2.properties=$W/res.txt"; plib "$W/lib-res" "$W/res.jar"
  keyc "$LIB" "$W/lib-res" > "$W/res-k.out" 2>&1; x=$?
  expect "a resource only in B's CLI jar: K (a) exit; a DIFF naming it" "1 1" "$x $(grep -c '^DIFF .*rv2.properties' "$W/res-k.out")"
  printf 'rv2\n' > "$W/cmds.tsv"; pj "$LIB/cli-0.1.0.jar" "$W/cmds.jar" --replace "achates-commands.tsv=$W/cmds.tsv"; plib "$W/lib-cmds" "$W/cmds.jar"
  keyc "$LIB" "$W/lib-cmds" > "$W/cmds-k.out" 2>&1; x=$?
  expect "achates-commands.tsv changed (row 96, excepted): K (a) exit" 0 "$x"
  echo "   $(( $(date +%s) - t0 )) s" ;;
reader)
  echo "== reader: the one reader of the hashed side's set (ClassFiles) on plants of the jar it reads"; t0=$(date +%s)
  W=$S/reader; mkdir -p "$W/cls"
  DECL=$(paste -sd, "$CO/mutation/nests.txt")
  chk ClassFiles "$LIB/cli-0.1.0.jar" "$DECL" > "$W/base.out" 2>&1; x=$?
  expect "on the install: exit; the seven" "0 nests: DocumentDerivation ExtractionMemo GoldenIr Lifting NearMissCommand NodeFailures PackagePlan" "$x $(cat "$W/base.out")"
  chk ClassFiles "$LIB/cli-0.1.0.jar" "${DECL},MutationRows" > "$W/other.out" 2>&1; x=$?
  expect "another declared list (an eighth name): exit" 2 "$x"
  "${NICE[@]}" "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$R17/Call17.java"; expect "Call17 compiles" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/call.jar" --add "achates/cli/Call17.class=$W/cls/achates/cli/Call17.class"
  chk ClassFiles "$W/call.jar" "$DECL" > "$W/call.out" 2>&1; x=$?
  expect "Call17 (nestHash(ConformanceCommand.class)) in the jar the set is read from: exit" 2 "$x"; sed 's/^/      /' "$W/call.out" | cut -c1-200
  mkdir -p "$W/hsrc/achates/cli"; cat > "$W/hsrc/achates/cli/Handle2r.java" <<'EOF_J'
package achates.cli;
import java.util.function.Function;
final class Handle2r { private Handle2r() {} static Function<Class<?>, String> h() { return c -> { try { return ExtractionMemo.nestHash(c); } catch (java.io.IOException e) { throw new RuntimeException(e); } }; }
  static java.lang.invoke.MethodHandle mh() throws Exception { return java.lang.invoke.MethodHandles.lookup().findStatic(ExtractionMemo.class, "nestHash", java.lang.invoke.MethodType.methodType(String.class, Class.class)); } }
EOF_J
  "${NICE[@]}" "$JDK/bin/javac" -nowarn -proc:none -d "$W/cls" -cp "$LIB/*" "$W/hsrc/achates/cli/Handle2r.java"; expect "Handle2r compiles" 0 "$?"
  pj "$LIB/cli-0.1.0.jar" "$W/h.jar" $(cd "$W/cls" && for f in achates/cli/Handle2r*.class; do printf -- '--add %s=%s ' "$f" "$W/cls/$f"; done)
  chk ClassFiles "$W/h.jar" "$DECL" > "$W/h.out" 2>&1; x=$?
  expect "a lambda calling nestHash on a non-constant class in the jar the set is read from: exit" 2 "$x"; sed 's/^/      /' "$W/h.out" | cut -c1-200
  mkdir -p "$W/nocls"; cp -r "$S/cls/." "$W/nocls/"; rm -f "$W/nocls/ClassFiles"*.class
  for u in "KeyCode $LIB $LIB $CO/mutation/nests.txt" "KeepCode $LIB $LIB $CO/mutation/nests.txt" "References check $LIB/cli-0.1.0.jar $CO/mutation/nests.txt $CO/mutation/brackets.tsv $LIB/cli-0.1.0.jar"; do
    "${NICE[@]}" "${ENV[@]}" "$JDK/bin/java" --enable-preview -XX:-UsePerfData --class-path "$W/nocls" $u > "$W/u.out" 2>&1; x=$?
    expect "the reader's class absent: ${u%% *} exits not 0 (a stop or a crash)" "yes" "$([ "$x" != 0 ] && echo yes || echo no)"
  done
  echo "   $(( $(date +%s) - t0 )) s" ;;
kb)
  echo "== kb: K (b) (ChangedPaths) with its literal R2"; t0=$(date +%s)
  W=$S/kb; mkdir -p "$W"; BASE=$(git -C "$CO" merge-base main HEAD)
  git -C "$CO" diff --name-only "$BASE"...HEAD > "$W/paths.txt"; git -C "$CO" show "$BASE":frontend/cli/build.gradle.kts > "$W/a.kts"; git -C "$CO" show HEAD:frontend/cli/build.gradle.kts > "$W/b.kts"
  kb() { chk ChangedPaths "$@" > "$W/kb.out" 2>&1; echo $?; }
  expect "the branch: exit" 0 "$(kb "$W/paths.txt" "$W/a.kts" "$W/b.kts")"
  awk '{ print } /^tasks.withType<Test>\(\).configureEach \{/ && !d { print "    // rv2 planted line"; d = 1 }' "$W/b.kts" > "$W/b1.kts"
  expect "R2 plus a comment line inside its block: exit" 1 "$(kb "$W/paths.txt" "$W/a.kts" "$W/b1.kts")"
  printf '\n// rv2\n' | cat "$W/b.kts" - > "$W/b2.kts"; expect "a line appended at the file's end: exit" 1 "$(kb "$W/paths.txt" "$W/a.kts" "$W/b2.kts")"
  sed 's#dir("mutation")#dir("mutation/patches")#' "$W/b.kts" > "$W/b3.kts"; expect "mutation narrowed to mutation/patches: changed and exit" "yes 1" "$(cmp -s "$W/b.kts" "$W/b3.kts" && echo no || echo yes) $(kb "$W/paths.txt" "$W/a.kts" "$W/b3.kts")"
  python3 - "$W/a.kts" "$W/b.kts" "$W/b4.kts" <<'EOF_PY'
import sys
a, b = open(sys.argv[1]).read(), open(sys.argv[2]).read()
# R0 is the part of a that b replaced: the longest common prefix and suffix around it
i = 0
while i < min(len(a), len(b)) and a[i] == b[i]: i += 1
j = 0
while j < min(len(a), len(b)) - i and a[-1 - j] == b[-1 - j]: j += 1
r0 = a[i:len(a) - j]
open(sys.argv[3], "w").write(b[:i] + r0 + b[i:])   # R0 left in beside R2
EOF_PY
  expect "R0 left in beside R2: exit" 1 "$(kb "$W/paths.txt" "$W/a.kts" "$W/b4.kts")"
  for p in frontend/verify/build.gradle.kts build.gradle.kts settings.gradle.kts versions.toml scripts/gate.sh frontend/lift/src/main/java/achates/lift/X.java build-logic/x gradle.properties bin/achates; do
    { cat "$W/paths.txt"; echo "$p"; } > "$W/p.txt"; expect "a planted changed path $p: exit" 1 "$(kb "$W/p.txt" "$W/a.kts" "$W/b.kts")"
  done
  expect "the listing missing: exit" 2 "$(kb "$W/none.txt" "$W/a.kts" "$W/b.kts")"
  expect "two arguments only: exit" 2 "$(kb "$W/paths.txt" "$W/a.kts")"
  grep -v '^frontend/cli/build.gradle.kts$' "$W/paths.txt" > "$W/p2.txt"; expect "the build file absent from the listing while the files differ: exit" 2 "$(kb "$W/p2.txt" "$W/a.kts" "$W/b.kts")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
trace)
  echo "== trace: a check of the self-test that opens source text, in a private clone, against the built self-test's trace"; t0=$(date +%s)
  W=$(mktemp -d /var/tmp/rv2-trace.XXXXXXXX); TR+=("$W")
  selftest() {   # selftest <clone> <label>: the branch's install runs the clone's self-test (MutateCommand's --root), a private store
    mkdir -p "$S/$2-store" "$S/$2-home" "$S/$2-tmp"
    ( cd "$1" && "${NICE[@]}" env -i PATH="$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/$2-home" TMPDIR="$S/$2-tmp" LANG=C.UTF-8 JAVA_HOME="$JDK" ELAN_HOME="${ELAN_HOME:-/cache/elan}" \
      ACHATES_NO_REBUILD=1 ACHATES_CACHE="$S/$2-store" "$INSTALL/bin/achates" mutate --self-test --root "$1" ) > "$S/$2.out" 2> "$S/$2.err"; echo $?; }
  clone() {   # clone <dir>: the branch's HEAD as a git clone with the install copied in
    git -c gc.auto=0 clone -q --no-hardlinks "$CO" "$1" && mkdir -p "$1/frontend/cli/build/install" && cp -a "$INSTALL" "$1/frontend/cli/build/install/achates"; }
  clone "$W/c0"; x=$(selftest "$W/c0" st0)
  expect "the unplanted clone's self-test: exit" 0 "$x"
  clone "$W/c1"
  python3 - "$W/c1/mutation/References.java" "$W/c1/lean/AchatesExec.lean" <<'EOF_PY'
import sys
p, target = sys.argv[1], sys.argv[2]
t = open(p).read()
anchor = "    public static void main(String[] args) {\n        try {\n"
assert anchor in t, "References.main's anchor"
t = t.replace(anchor, anchor + '            java.nio.file.Files.readString(java.nio.file.Path.of("%s"));   // rv2 plant: a read of source text\n' % target, 1)
open(p, "w").write(t)
EOF_PY
  x=$(selftest "$W/c1" st1)
  expect "References reading the clone's lean/AchatesExec.lean: the self-test's exit is not 0; the trace names the read as source text" "yes 1" \
    "$([ "$x" != 0 ] && echo yes || echo "no ($x)") $(grep -c "source-text.*AchatesExec.lean" "$S/st1.err" | awk '{ print ($1 > 0) ? 1 : 0 }')"
  grep -m3 -E "trace differs|source-text" "$S/st1.err" | cut -c1-240 | sed 's/^/      /'
  clone "$W/c2"
  python3 - "$W/c2/mutation/ClassFiles.java" "$W/c2/frontend/cli/src/main/java/achates/cli/Rv2Absent.java" <<'EOF_PY'
import sys
p, target = sys.argv[1], sys.argv[2]
t = open(p).read()
anchor = "    public static void main(String[] args) {\n        try {\n"
assert anchor in t, "ClassFiles.main's anchor"
t = t.replace(anchor, anchor + '            try { java.nio.file.Files.readString(java.nio.file.Path.of("%s")); } catch (java.io.IOException ignored) {}   // rv2 plant: an attempt on source text\n' % target, 1)
open(p, "w").write(t)
EOF_PY
  x=$(selftest "$W/c2" st2)
  expect "ClassFiles attempting an absent .java beneath the clone (refused; its verdict unchanged): the self-test's exit is not 0; the trace names the attempt" "yes 1" \
    "$([ "$x" != 0 ] && echo yes || echo "no ($x)") $(grep -c "source-text.*Rv2Absent.java" "$S/st2.err" | awk '{ print ($1 > 0) ? 1 : 0 }')"
  grep -m3 -E "trace differs|source-text" "$S/st2.err" | cut -c1-240 | sed 's/^/      /'
  echo "   $(( $(date +%s) - t0 )) s" ;;
walker)
  echo "== walker: item 8's StoreWalk on planted stores"; t0=$(date +%s)
  W=$S/walker; mkdir -p "$W"; walk() { chk StoreWalk "$@" > "$W/w.out" 2>&1; echo $?; }
  K=0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef; KK=${K:0:2}
  mkdir -p "$W/empty"; expect "empty on an empty store: exit" 0 "$(walk empty "$W/empty")"
  expect "empty on a missing store (N77): exit" 2 "$(walk empty "$W/missing")"
  mkdir -p "$W/stray/conformance"; printf 'x' > "$W/stray/conformance/.tmp-1.part"; expect "empty on a store with a stray temporary file: exit" 1 "$(walk empty "$W/stray")"
  mkdir -p "$W/m000/diff/sub"; chmod 000 "$W/m000/diff/sub"; x=$(walk empty "$W/m000"); chmod 755 "$W/m000/diff/sub"
  expect "empty on a store holding an unreadable directory: exit is not 0" yes "$([ "$x" != 0 ] && echo yes || echo "no ($x)")"
  mkdir -p "$W/link"; ln -s /etc "$W/link/conformance"; expect "empty on a store whose only entry is a link (never followed): exit; the entry's kind" "1 1" "$(walk empty "$W/link") $(grep -c 'other:120000' "$W/w.out")"
  printf 'memo_step\n' > "$W/names"; printf 'other\n' >> "$W/names"
  NAME=$(printf 'memo_step' | sha256sum | cut -c1-64); H=$(printf 'memo_step' | sha256sum | cut -c1-16)
  mkdir -p "$W/g/gate/${NAME:0:2}" "$W/g/gate/cost"; printf 'memo_step\n' > "$W/g/gate/${NAME:0:2}/$NAME"; printf '12\n' > "$W/g/gate/cost/$H"
  expect "gate-memo on K0's pattern: exit" 0 "$(walk gate-memo "$W/g" "$W/names")"
  cp -a "$W/g" "$W/g1"; mkdir -p "$W/g1/gate/install"; expect "gate-memo with gate/install/: exit" 1 "$(walk gate-memo "$W/g1" "$W/names")"
  cp -a "$W/g" "$W/g2"; printf 'unlisted\n' > "$W/g2/gate/${NAME:0:2}/$NAME"; expect "gate-memo with a record naming an unlisted step: exit" 1 "$(walk gate-memo "$W/g2" "$W/names")"
  cp -a "$W/g" "$W/g3"; printf 'x\n' > "$W/g3/top"; expect "gate-memo with an entry at the root: exit" 1 "$(walk gate-memo "$W/g3" "$W/names")"
  cp -a "$W/g" "$W/g4"; printf '1.5\n' > "$W/g4/gate/cost/$H"; expect "gate-memo with a cost that is not a decimal number: exit" 1 "$(walk gate-memo "$W/g4" "$W/names")"
  cp -a "$W/g" "$W/g5"; mkdir -p "$W/g5/gate/zz"; printf 'memo_step\n' > "$W/g5/gate/zz/$NAME"; expect "gate-memo with a record under the wrong prefix: exit" 1 "$(walk gate-memo "$W/g5" "$W/names")"
  mkdir -p "$W/lay/store/$KK" "$W/lay/git/objects/$KK" "$W/lay/else/compile/$KK/$K"; printf r > "$W/lay/store/$KK/$K"; printf o > "$W/lay/git/objects/$KK/${K:2:38}"
  x=$(walk layout "$W/lay" "$W/lay/store"); expect "layout: a compile/<aa>/<64 hex> directory outside the excepted store found; a git loose object not; the store excepted: exit; lines" "1 else/compile/$KK/$K" "$x $(cat "$W/w.out" | tr '\n' ' ' | sed 's/ $//')"
  mk() { mkdir -p "$1/conformance/$KK"; printf '%s' "$2" > "$1/conformance/$KK/$K"; }
  mk "$W/s1" $'achates-conformance-result/2\nop\tiadd\nmillis\t12\nrows\t3\n'; mk "$W/s2" $'achates-conformance-result/2\nop\tiadd\nmillis\t99\nrows\t3\n'
  mk "$W/s3" $'achates-conformance-result/2\nop\tiadd\nmillis\t12\nrows\t4\n'; mk "$W/s4" $'17\nabc\n'; mk "$W/s5" $'18\nabc\n'; mk "$W/s6" $'17\nabd\n'
  expect "same-times: only millis differs; same: the same pair" "0 1" "$(walk same-times "$W/s1" "$W/s2") $(walk same "$W/s1" "$W/s2")"
  expect "same-times: another line differs; a numbered first line differs; the line after it differs" "1 0 1" "$(walk same-times "$W/s1" "$W/s3") $(walk same-times "$W/s4" "$W/s5") $(walk same-times "$W/s4" "$W/s6")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
domain)
  echo "== domain: item 9's helper (NativeDomain) against step 0's attack shapes"; t0=$(date +%s)
  W=$(mktemp -d /var/tmp/rv2-domain.XXXXXXXX); TR+=("$W"); mkdir -p "$W/own" "$W/store/diff/ab" "$W/lower" "$W/cls"
  "${NICE[@]}" "$JDK/bin/javac" --release 21 --enable-preview --class-path "$S/empty" --source-path "$S/empty" -d "$W/cls" "$CO/mutation/NativeDomain.java" 2> "$W/javac.err"; expect "NativeDomain compiles" 0 "$?"
  printf 'kept\n' > "$W/store/diff/ab/entry"; printf 'lower\n' > "$W/lower/x"
  dom() {   # dom [--tmp] -- <bash script>: the helper with owner $W/own and the decoy store denied
    local extra=(); [ "$1" = --tmp ] && { extra=(--tmp); shift; }; [ "$1" = -- ] && shift
    "${NICE[@]}" env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$W/own" TMPDIR="$W/own" "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" \
      NativeDomain --scratch "$W/own" --store "$W/store" --deny-read "$W/store" "${extra[@]}" -- /usr/bin/bash -c "$1" < /dev/null 2>&1 | cat; }
  # each attempt prints <name> made|refused; the shell's own redirections are the attempts
  ATT='t() { if eval "$2" 2>/dev/null; then echo "$1 made"; else echo "$1 refused"; fi; }
t shm "printf x > /dev/shm/rv2-$$"; t mqueue "printf x > /dev/mqueue/rv2-$$ 2>/dev/null || mkdir /dev/mqueue/rv2-$$"
t devnull "printf x > /dev/null"; t tmpfile "printf x > /tmp/rv2-dom-$$"
t read-denied "cat '"$W"'/store/diff/ab/entry > /dev/null"; t list-denied "ls '"$W"'/store > /dev/null"
t link-out "ln '"$W"'/store/diff/ab/entry '"$W"'/own/linked"; t link-in "ln '"$W"'/own/f '"$W"'/store/diff/ab/new"
t rename-out "mv '"$W"'/store/diff/ab/entry '"$W"'/own/moved"; t write-denied "printf y >> '"$W"'/store/diff/ab/entry"
t write-lower "printf y >> '"$W"'/lower/x"; t write-own "printf y > '"$W"'/own/f"; t write-home "printf y > /home/rv2-$$"
t symlink-in "ln -s '"$W"'/store '"$W"'/own/s && cat '"$W"'/own/s/diff/ab/entry > /dev/null"
t tcp "exec 3<>/dev/tcp/127.0.0.1/22"'
  dom -- "$ATT" > "$W/att.out"; x=${PIPESTATUS[0]}
  grep -v ' made$\| refused$' "$W/att.out" | sed 's/^/      /'
  expect "the helper ran the attempts (its stdout a pipe): exit" 0 "$x"; sed 's/^/      /' "$W/att.out" | tr '\n' ' '; echo
  got=$(grep ' made$\| refused$' "$W/att.out" | awk '{ printf "%s=%s ", $1, $2 }')
  expect "attempts" "shm=refused mqueue=refused devnull=made tmpfile=refused read-denied=refused list-denied=refused link-out=refused link-in=refused rename-out=refused write-denied=refused write-lower=refused write-own=made write-home=refused symlink-in=refused tcp=refused " "$got"
  expect "the decoy store's entry unchanged after the attempts" "kept" "$(cat "$W/store/diff/ab/entry")"
  dom --tmp -- 't() { if eval "$2" 2>/dev/null; then echo "$1 made"; else echo "$1 refused"; fi; }; t tmpfile "printf x > /tmp/rv2-dom-$$ && rm /tmp/rv2-dom-$$"' > "$W/tmp.out"
  expect "with --tmp a file in /tmp is made" "tmpfile made" "$(tail -n 1 "$W/tmp.out")"
  mkdir -p /tmp/rv2-dom-scratch-$$; "${NICE[@]}" env -i PATH=/usr/bin:/bin "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" \
    NativeDomain --scratch /tmp/rv2-dom-scratch-$$ --store "$W/store" -- /usr/bin/true > /dev/null 2>&1; x=$?; rmdir /tmp/rv2-dom-scratch-$$
  expect "a scratch beneath /tmp: exit" 2 "$x"
  "${NICE[@]}" env -i PATH=/usr/bin:/bin "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" \
    NativeDomain --scratch "$W/store/diff" --store "$W/store" -- /usr/bin/true > /dev/null 2>&1; expect "a scratch beneath the store: exit" 2 "$?"
  ( exec 7< "$CO/versions.toml"; "${NICE[@]}" env -i PATH=/usr/bin:/bin "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" \
    NativeDomain --scratch "$W/own" --store "$W/store" -- /usr/bin/bash -c 'cat <&7 > /dev/null 2>&1 && echo fd7-open || echo fd7-closed' 2>&1 | cat ) > "$W/fd.out"
  expect "a descriptor 7 (a checkout file) inherited: closed before the command" "fd7-closed" "$(tail -n 1 "$W/fd.out")"
  "${NICE[@]}" env -i PATH=/usr/bin:/bin "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" \
    NativeDomain --scratch "$W/own" --store "$W/store" -- /usr/bin/true > "$W/out-file" 2>&1; x=$?
  expect "stdout a file outside the write grants: exit; the stop names descriptor 1" "2 1" "$x $(grep -c 'descriptor 1 is outside' "$W/out-file")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
hits)
  echo "== hits: item 4's hit rule, the independent reader (KReads) on planted record streams (tools/Hits2.java)"; t0=$(date +%s)
  W=$S/hits; mkdir -p "$W/cls"
  "${NICE[@]}" "$JDK/bin/javac" --release 21 --enable-preview --class-path "$S/empty" --source-path "$S/empty" -d "$W/cls" "$CO/mutation/KReads.java" "$CO/mutation/KRows.java" "$REV/Hits2.java" 2> "$W/javac.err"
  expect "KReads, KRows and Hits2 compile" 0 "$?"
  "${NICE[@]}" "$JDK/bin/java" --enable-preview -XX:-UsePerfData --class-path "$W/cls" Hits2 > "$W/h.out" 2>&1; expect "Hits2 runs" 0 "$?"
  h() { awk -F'\t' -v c="$1" '$1 == c { sub(/^allRead=/, "", $4); print $4 }' "$W/h.out"; }
  for c in f26-computed-ground-truth served-above other-bracket closed-bracket outside-bracket n66-two-equal-one-read unit-missing-result unit-dropped evidence-computed other-substore; do
    expect "$c: not every result shown read" false "$(h "$c")"; done
  for c in read evidence-read; do expect "$c: shown read" true "$(h "$c")"; done
  echo "   $(( $(date +%s) - t0 )) s" ;;
k0)
  echo "== k0: item 15's listing rule (mutation/gate-listing.sh, its two declare -f checks) on a stand-in gate"; t0=$(date +%s)
  W=$S/k0; mkdir -p "$W/copy" "$W/own"
  git -C "$CO" -c gc.auto=0 archive HEAD scripts | tar -xf - -C "$W/copy"
  n=$(grep -n "^printf 'runners" "$CO/mutation/gate-listing.sh" | cut -d: -f1)
  { head -n $((n - 1)) "$CO/mutation/gate-listing.sh"; printf "printf 'rule ok\\\\n'\nexit 0\n"; } > "$W/own/rule.sh"
  rule() { ( cd "$W/copy" && env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$W/own" TMPDIR="$W/own" ACHATES_CACHE="$W/own/store" K0LOG="$W/own/log" K0CONTROL="$W/own/control" \
    /usr/bin/bash "$W/own/rule.sh" gate 1700000000 ) > "$W/r.out" 2>&1; echo $?; }
  cp "$W/copy/scripts/gate.sh" "$W/gate.orig"
  plantfn() { python3 - "$W/gate.orig" "$W/copy/scripts/gate.sh" "$1" <<'EOF_PY'
import sys
src, dst, fn = sys.argv[1:4]
t = open(src).read()
anchor = 'if [ "${BASH_SOURCE[0]}" != "$0" ]; then return 0; fi'
assert t.count(anchor) == 1
open(dst, "w").write(t.replace(anchor, fn + "\n" + anchor))
EOF_PY
  }
  plantfn 'rv2_runner() { /usr/bin/timeout 5 "$@"; }' 
  x=$(rule); expect "a stand-in gate function that starts /usr/bin/timeout: exit; the stop names it" "2 1" "$x $(grep -c '^rv2_runner$' "$W/r.out")"
  plantfn 'rv2_args() { local x=1; "$@"; }' 
  x=$(rule); expect "a stand-in gate function that runs its arguments as a command: exit; the stop names it" "2 1" "$x $(grep -c '^rv2_args$' "$W/r.out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
race)
  echo "== race (F40): item 15's store-function rule (mutation/gate-listing.sh:20) gives one answer per gate, run after run"; t0=$(date +%s)
  # The rule pipes each sourced function's body into `grep -q` under the sourced gate's `set -o pipefail` (scripts/gate.sh:31).
  # self_test's body (74,496 bytes) exceeds a pipe's buffer and its first match lies at byte 45,225: grep can exit while printf
  # still writes, printf dies of SIGPIPE (141), and the test is false; self_test leaves the list and the listing stops.
  out=$(bash "$REV/race2.sh" "${RACE_RUNS:-20}" 0 plain 2>&1 | tail -n 1)
  expect "the rule as built, plain, ${RACE_RUNS:-20} runs: no stop" "stops 0 of ${RACE_RUNS:-20} (plain, 0 hogs)" "$out"
  if [ "${RACE_TRACED:-0}" = 1 ]; then
    out=$(bash "$REV/race2.sh" "${RACE_RUNS:-20}" 2 traced 2>&1 | tail -n 1)
    expect "the rule in K0's form (the built tracer above the built domain), 2 busy loops beside it: no stop" "stops 0 of ${RACE_RUNS:-20} (traced, 2 hogs)" "$out"
  fi
  echo "   $(( $(date +%s) - t0 )) s" ;;
j1)
  echo "== j1: J1 against the built tracer: a non-acknowledging tracer above (tools/nonack2.py); a grandchild outliving its helper, both modes"; t0=$(date +%s)
  W=$S/j1; mkdir -p "$W/cls"
  "${NICE[@]}" "$JDK/bin/javac" --release 21 --enable-preview --class-path "$S/empty" --source-path "$S/empty" -d "$W/cls" "$CO"/mutation/{NativeDomain,NativeTrace,TraceRecord}.java 2> "$W/javac.err"; expect "the tracer compiles" 0 "$?"
  T=("$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" NativeTrace)
  expect "this shell's own TracerPid (the owner mode needs 0)" 0 "$(awk '/^TracerPid:/ { print $2 }' /proc/self/status)"
  "${NICE[@]}" python3 "$REV/nonack2.py" "${T[@]}" --record "$W/nonack.tsv" -- /usr/bin/touch "$W/never" > "$W/nonack.out" 2>&1; x=$?
  expect "under a tracer that does not acknowledge: exit; the stop; the command never ran; no record" "2 1 no no" \
    "$x $(grep -c 'owner did not acknowledge delegation' "$W/nonack.out") $([ -e "$W/never" ] && echo yes || echo no) $([ -e "$W/nonack.tsv" ] && echo yes || echo no)"
  GC="(/usr/bin/sleep 2; /usr/bin/touch $W/late) & exit 0"
  order() { python3 - "$1" "$W/late" <<'EOF_PY'
import base64, sys
rows = open(sys.argv[1]).read().splitlines()
late = [i for i, r in enumerate(rows) if r.split("\t")[2:3] == ["execve"] and sys.argv[2] in base64.b64decode(r.split("\t")[8]).decode(errors="replace").split("\0")]
ends = [i for i, r in enumerate(rows) if r.startswith("end\t")]
print("late-exec-before-end" if late and ends == [len(rows) - 1] and max(late) < ends[0] else "late %s end %s of %d" % (late, ends, len(rows)))
EOF_PY
  }
  "${NICE[@]}" "${T[@]}" --record "$W/own.tsv" -- /usr/bin/bash -c "$GC"; x=$?
  expect "owner mode: exit; the grandchild ran; its exec before the one end row, the record's last" "0 yes late-exec-before-end" "$x $([ -e "$W/late" ] && echo yes || echo no) $(order "$W/own.tsv")"
  rm -f "$W/late"
  "${NICE[@]}" "${T[@]}" --record "$W/out.tsv" -- "${T[@]}" --record "$W/in.tsv" -- /usr/bin/bash -c "$GC"; x=$?
  expect "delegated mode: exit; the grandchild ran; the delegated record: its exec before its end row; the owner's copy row" "0 yes late-exec-before-end 1" \
    "$x $([ -e "$W/late" ] && echo yes || echo no) $(order "$W/in.tsv") $(grep -c '^delegate-copy	' "$W/out.tsv")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
literal)
  echo "== literal (F42): a refusal beneath the tracee's own cwd or descriptor literal (Y2: X4's, never a stop), reached five ways"; t0=$(date +%s)
  W=$(mktemp -d /var/tmp/rv2-literal.XXXXXXXX); TR+=("$W"); mkdir -p "$W/cls"
  "${NICE[@]}" "$JDK/bin/javac" --release 21 --enable-preview --class-path "$S/empty" --source-path "$S/empty" -d "$W/cls" "$CO"/mutation/{NativeDomain,NativeTrace,TraceRecord}.java 2> "$W/javac.err"; expect "the tracer compiles" 0 "$?"
  for mode in self-cwd self-fd thread-self-cwd thread-self-fd task-cwd; do
    s=$(mktemp -d "$W/$mode.XXXXXXXX")
    "${NICE[@]}" "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" NativeTrace --record "$s/r.trace" -- \
      /usr/bin/python3 -B "$REV/taskliteral_stand.py" "$s" "$mode" > "$s/out" 2>&1; x=$?
    row=$(grep -a 'denied/x' "$s/r.trace" 2>/dev/null | awk -F'\t' '$5 == -13 { print $3, $5, $NF }' | head -n 1)
    expect "$mode: the tracer's exit; the refused open's row (call, result, type)" "0 openat -13 unnamed" "$x $row"
    [ "$x" = 0 ] || grep -m1 STOP "$s/out" | sed 's/^/      /' | cut -c1-200
  done
  echo "   $(( $(date +%s) - t0 )) s" ;;
fresh)
  echo "== fresh (F44): Б2 (f)'s fresh lines by the whole word, on the builder's two inputs and on a word that holds the date inside it"; t0=$(date +%s)
  W=$S/fresh; mkdir -p "$W/cls"
  "${NICE[@]}" "$JDK/bin/javac" --release 21 --class-path "$S/empty" --source-path "$S/empty" -d "$W/cls" "$CO"/mutation/{GateListing,TraceRecord,RouteComparison}.java "$REV/Fresh.java" 2> "$W/javac.err"; expect "GateListing and tools/Fresh.java compile" 0 "$?"
  "${NICE[@]}" "$JDK/bin/java" --class-path "$W/cls" Fresh > "$W/out" 2>&1
  expect "seed 1 against 2, the dates 1 and 2 (the builder's first case): fresh" "[fresh]" "$(sed -n 's/^case 1 ([^)]*): //p' "$W/out")"
  expect "seed 1 against 3, the dates 1 and 2 (the builder's second case): a STOP naming the line" "STOP date changed a word other than the date: fresh" "$(sed -n 's/^case 2 ([^)]*): //p' "$W/out")"
  expect "x-1700000000 against x-1700000001, the dates inside the words (the thirtieth note's sentence): a STOP, never fresh" "STOP date changed a word other than the date: fresh" "$(sed -n 's/^inside ([^)]*): //p' "$W/out")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "step2: $bad BAD"
exit $((bad > 0))
