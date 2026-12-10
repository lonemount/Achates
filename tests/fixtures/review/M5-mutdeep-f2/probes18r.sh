#!/usr/bin/env bash
# Step 0, round 18 (reviewer, M5-mutdeep-f2, 2026-10-13): an independent confirmation of F39's repair and of the property that no check of
# the form takes the nest-hashed set from anything but the one reader. It does not re-derive the architect's pipeline; it plants the
# reviewer's nop'd EvidenceJudge.run (tools/Keep17.java) into a CLI jar and runs the repaired keep half (KeepCode18.java) against it, in
# three settings, confirming the nop stays red and that a copy of B's sources with round 16's F38 comment moves nothing; and it reads the
# five checks to confirm each takes the set from the one reader (nests18.py on main's compiled jar), from git's output, or from a declared
# file, and that none holds a reader of its own. Clean environment (env -i), private scratch under build/, nothing left in /tmp, /dev/shm
# or /dev/mqueue.
#   bash tests/fixtures/review/M5-mutdeep-f2/probes18r.sh [f39 readers]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd)
R18=$CO/docs/notes/m5-mutdeep-f2-r18; R17=$CO/docs/notes/m5-mutdeep-f2-r17; R15=$CO/docs/notes/m5-mutdeep-f2-r15; REV=$here/tools
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
LIB="$CO/frontend/cli/build/install/achates/lib"
[ -f "$LIB/cli-0.1.0.jar" ] || { echo "the install's CLI jar is not there"; exit 2; }
JDK=/opt/java/openjdk; ASM="$LIB/asm-9.10.1.jar:$LIB/asm-tree-9.10.1.jar"; ASMU="$ASM:$LIB/asm-util-9.10.1.jar"
DECLARED=GoldenIr,Lifting,PackagePlan,DocumentDerivation,ExtractionMemo,NodeFailures,NearMissCommand
READER=$R18/nests18.py
mkdir -p "$CO/build"; S=$(mktemp -d "$CO/build/r18r.XXXXXX")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8)
OTHERS=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$')
python3 -B "$R15/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$R15/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$R15/scan15.py" start /dev/mqueue "$S/mq.start"
cleanup() { chmod -R u+rwx "$S" 2>/dev/null; [ "${KEEP:-0}" = 1 ] || rm -rf "$S"; find "$R18" "$R17" "$R15" -name __pycache__ -type d -exec rm -rf {} + 2>/dev/null; }
trap cleanup EXIT
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted [$2], got [$3]"; bad=$((bad + 1)); fi; }
pj() { python3 -B -W ignore "$R17/plant17.py" jar "$@"; }
plib() { local d=$1 j; mkdir -p "$d"; for j in $OTHERS; do ln -s "$j" "$d/"; done; ln -s "$2" "$d/cli-0.1.0.jar"; }
keepcode() { "${ENV[@]}" "$JDK/bin/java" --class-path "$ASMU" "$R18/KeepCode18.java" "$1" "$2" "$DECLARED" "$READER"; }
MCOUNT='achates\.cli\.EvidenceJudge\.'
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(f39 readers)
for sec in "${secs[@]}"; do case $sec in
f39)
  echo "== f39: the repaired keep half (KeepCode18) on a nop'd EvidenceJudge.run, independently planted"
  W=$S/f39; mkdir -p "$W/cls"
  "${ENV[@]}" "$JDK/bin/java" -cp "$ASM" "$REV/Keep17.java" "$LIB/cli-0.1.0.jar" "$W/cls" > "$W/keep17.log" 2>&1
  expect "the reviewer's Keep17 writes the nop'd EvidenceJudge.class" 1 "$(ls "$W/cls/achates/cli/EvidenceJudge.class" 2>/dev/null | wc -l)"
  pj "$LIB/cli-0.1.0.jar" "$W/cli.jar" --replace "achates/cli/EvidenceJudge.class=$W/cls/achates/cli/EvidenceJudge.class"
  plib "$W/lib" "$W/cli.jar"
  # (1) the install against itself: exit 0, M = EvidenceJudge's three keep methods
  keepcode "$LIB" "$LIB" > "$W/base.out" 2>&1; x=$?
  expect "KeepCode18 on the install against itself: exit; M's methods; last line" "0 3 K (c), keep code: the same" \
    "$x $(grep '^M, by rule' "$W/base.out" | grep -o "$MCOUNT" | wc -l) $(tail -n 1 "$W/base.out")"
  # (2) B = the nop'd jar: red, instruction 0 is the nop
  keepcode "$LIB" "$W/lib" > "$W/nop.out" 2>&1; x=$?
  expect "KeepCode18 with B the nop'd jar: exit; the DIFF on run's instruction 0; last line" "1 1 K (c), keep code: 1 differences" \
    "$x $(grep -c '^DIFF achates.cli.EvidenceJudge.run.*: instruction 0: A ACONST_NULL | B NOP$' "$W/nop.out") $(tail -n 1 "$W/nop.out")"
  # (3) F38's comment in a copy of B's sources, the keep half run from that copy's root: still red (the keep half reads no source)
  mkdir -p "$W/co/frontend/cli/src/main"; cp -r "$CO/frontend/cli/src/main/java" "$W/co/frontend/cli/src/main/java"
  printf '%s\n' '// nestHash(EvidenceJudge.class)' '// OWN_CLASSES = List.of(EvidenceJudge.class)' >> "$W/co/frontend/cli/src/main/java/achates/cli/EvidenceJudge.java"
  ( cd "$W/co" && keepcode "$LIB" "$W/lib" ) > "$W/src.out" 2>&1; x=$?
  expect "the same with F38's comment in a copy of B's sources, run from that copy's root: exit; the DIFF; M's methods" "1 1 3" \
    "$x $(grep -c '^DIFF achates.cli.EvidenceJudge.run' "$W/src.out") $(grep '^M, by rule' "$W/src.out" | grep -o "$MCOUNT" | wc -l)"
  # the keep half takes no checkout argument (round 11's did) and declares no nests(Path) source reader: match code, not the comment
  expect "KeepCode18.run reads args[0..3] (A lib, B lib, declared, reader); no args[4]; no nests(Path) method declared" "0 0" \
    "$(grep -cE 'args\[4\]' "$R18/KeepCode18.java") $(grep -cE '^  static Set<String> nests\(Path' "$R18/KeepCode18.java")"
  ;;
readers)
  echo "== readers: each check takes the nest set from the one reader (or git/a declared list); none holds a reader of its own"
  expect "the listing imports nests18 and calls nests18.read" "1 1" \
    "$(grep -c '^import nests18' "$R18/refs18.py") $(grep -c 'nests18.read(' "$R18/refs18.py")"
  expect "K (a) and the keep half run the one reader as a subprocess (python3 -B <reader>)" "1 1" \
    "$(grep -c '"python3", "-B", reader.toString()' "$R18/KeyCode18.java") $(grep -c '"python3", "-B", reader.toString()' "$R18/KeepCode18.java")"
  expect "no check holds a reader of its own (def nests_from_code outside nests18.py; nestsFromCode; nests(Path) declared)" "0 0 0" \
    "$(grep -c 'def nests_from_code' "$R18/refs18.py" "$R18/classfile18.py" | awk -F: '{ s += $2 } END { print s+0 }') \
$(grep -c 'nestsFromCode' "$R18/KeyCode18.java") $(grep -cE '^  static Set<String> nests\(Path' "$R18/KeepCode18.java")"
  # the only bytes-from-file reads in the Java checks are zip entries or the declaration file; none opens worktree source text
  expect "KeyCode18/KeepCode18/Shape17 readAll only zip entries or the process's own stream; no Files.readString/readAllLines of source" "0" \
    "$(grep -hcE 'Files\.(readString|readAllLines|readAllBytes|lines|walk)\(' "$R18/KeyCode18.java" "$R18/KeepCode18.java" | awk '{ s += $1 } END { print s+0 }')"
  # kb18.sh takes the changed paths from a file (git's output), not B's text
  expect "kb18.sh reads only its one argument (the list of changed paths)" "1" \
    "$(grep -c 'done < "\$1"' "$R18/kb18.sh")"
  ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
left=$(python3 -B "$R15/scan15.py" since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r18r|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$')
expect "left in /tmp by this run" 0 "$left"
python3 -B "$R15/scan15.py" since /dev/shm "$S/shm.start" > /dev/null; a=$?; python3 -B "$R15/scan15.py" since /dev/mqueue "$S/mq.start" > /dev/null; b=$?
expect "left in /dev/shm or /dev/mqueue" "0 0" "$a $b"
echo "probes18r: $bad BAD"
exit $((bad > 0))
