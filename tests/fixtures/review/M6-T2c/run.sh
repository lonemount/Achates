#!/usr/bin/env bash
# Reviewer set for M6-T2c, the lifter's link of KU2's seven J rows (plan/M6-tasks.md, M6-T2c; docs/reviews/M6-T2c.md, "Round 1"). Usage:
#   tests/fixtures/review/M6-T2c/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes and every pin under expected/ equals the fresh output; --update rewrites expected/table.txt and
# expected/verdicts.txt (read their diff).
#
# The property (docs/ir-spec.md 7.2, E1 to E3 and KU2 to KU5, section 4's rows, 10g; docs/ownership.md 3, 5.2 and 5.3; docs/naming.md,
# "Unsigned boundaries and external rows (M6)"): a call of one of the seven J rows links by E2 unchanged (invokestatic of a Methodref
# naming the row's exact owner, name and descriptor), with no JDK record; the caller's manifest lists the row and the admitted members of
# its E3 closure in `externals`, transitively; the emitted model calls the row's model; and the model equals the JVM, the row's own
# ArithmeticException included. Every other spelling (another opcode or constant kind, another descriptor, a lookalike owner, the signed
# helpers of the closures, a G method with no row) stays UNKNOWN_EXTERNAL at its instruction, or a call of the program's own method.
# Since M6-T2f's reviewer step (docs/reviews/M6-T2f.md, "Step before round 1") the seven K rows are in the table and link too (KU2,
# KU5 after approved v4 and M6-T2f); before it this set pinned them UNKNOWN_EXTERNAL.
#
#   1. The product's table (tools/Probe2c.java table, pinned: expected/table.txt) against docs/jdk-model-closure.txt and docs/naming.md
#      (tools/judge2c.py table).
#   2. probes/J2c.java, Look.java and look/Integer.java through javac and ECJ, probes/K2c.kt and K2cDecl.kt through the install's
#      kotlinc, probes/E2c.asm and Shadow.asm through the product's assembler: every method lifted with `achates extract --closure`
#      and checked; every verdict, flag, externals list and reason pinned (expected/verdicts.txt); named lines read in the record;
#      ECJ's lines equal javac's.
#   3. Every accepted entry's externals and callees by ownership 5.2 (tools/judge2c.py externals).
#   4. `achates lean` on the javac document: each J call is one call of its model, its module imported (tools/judge2c.py leancalls).
#   5. Plants: the table without divideUnsigned's toUnsignedLong and a manifest without it are caught, and the table without a K row,
#      with a K model swapped or with ulongCompare's compare(JJ)I edge; an edited copy of the javac document (a dispatch, a descriptor
#      or owner no row has, the signed Integer.compare, ulongCompare's compare(JJ)I edge, wrong argument types or count, J arguments to
#      a K row, a UByte constructor argument with no 3.2.3 proof, a wide result local, a true unsigned flag in a javac document) is
#      refused by the rules of 10g, each at its method; an activated K row and a proved UByte constructor argument leave no line.
#   --deep: the four packages built with lake against lean/, and every accepted method's model against the JVM under the heap-shape
#   monitor on edge inputs (tools/judge2c.py inputs: 0, ±1, MIN, MAX and their neighbours, null and short arrays); a plant
#   (the first divideUnsigned of the javac package's Funs.lean called as remainderUnsigned) is seen.
#   6. Round 2 (docs/reviews/M6-T2c.md, "Round 2"): probes/Dead2c.java through javac and ECJ (rows in arms that no execution reaches;
#      ownership 5.2: "reachable or not") and probes/Clash2c.java with clash/Integer.java through javac (a program class Jdk.Integer whose
#      Lean names are two J models'), lifted, checked, pinned (expected/round2.txt) and judged by 5.2; the clash's emitted text; a second
#      edited copy of the javac document (B, C and J arguments of an (II)I row, toUnsignedLong's result into an I local, a dispatch
#      after the return, a row call as an argument), each refused by the rule of 10g or 3.2 at its node.
#   --deep, round 2: each package that must build is read by the gate's rules for the build of generated code (Lake's progress lines
#   only, imports, the four words, --list, the fixpoint count), with a planted warning seen; Dead2c's models against the JVM; the
#   clash's package fails to build with both names already declared (docs/naming.md: nothing silently replaced).
# About 41 CPU s (javac, ECJ, kotlinc, seven extractions and checks, two achates lean, two validator runs, python); --deep adds about
# 690 CPU s more (W 355 to 430 s on four cores).
set -u
export PYTHONDONTWRITEBYTECODE=1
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
check() { if [ "$1" -eq 0 ]; then ok "$2"; else fail "$2"; fi; }
pin() { # pin <name>: compare $tmp/<name> with expected/<name>, or rewrite it
  if [ "$update" -eq 1 ]; then cp "$tmp/$1" "$here/expected/$1"; ok "pin $1 rewritten"; return; fi
  if diff -u "$here/expected/$1" "$tmp/$1" > "$tmp/$1.diff"; then ok "pin $1 unchanged"; else fail "pin $1 differs"; head -40 "$tmp/$1.diff"; fi
}
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-T2c review: FAIL $t is not on PATH" >&2; exit 1; }; done
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well (a `java` first on PATH that adds JAVA_OPTS'
# -Xlog:class+load option and no other), as review/M6-T1c's.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
export ACHATES_CACHE="$tmp/cache"   # B4: no probe touches the shared store
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2c review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
for j in kotlin-stdlib kotlin-compiler-embeddable ecj fixture asm ir; do
  [ -n "$(one $j)" ] || { echo "M6-T2c review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
kotlinc() { java "${jvm[@]}" -Xmx1g -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" "$@"; }
mkdir -p "$tmp/cls"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here/tools/Probe2c.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M6-T2c review: FAIL tools/Probe2c.java does not compile" >&2; exit 1; }
tool() { java "${jvm[@]}" -cp "$tmp/cls:$lib/*" "$@"; }
judge() { python3 "$here/tools/judge2c.py" "$@"; }
# lift <compiler> <class path> <name> <ids file>: every id an entry, with --closure, then `achates check`; 0 when both exit 0.
lift() {
  local ents=() i
  while read -r i; do ents+=(--entry "$i"); done < "$4"
  "$achates" extract --compiler "$1" --closure --classpath "$2" --out "$tmp/$3.json" "${ents[@]}" > "$tmp/$3.extract.txt" 2>&1 || return 1
  "$achates" check --out="$tmp/$3.manifest.json" "$tmp/$3.json" > "$tmp/$3.check.txt" 2>&1
}

echo "== 1. the product's admitted table against docs/jdk-model-closure.txt and docs/naming.md"
tool Probe2c table > "$tmp/table.txt"
pin table.txt
judge table "$tmp/table.txt" "$root/docs/jdk-model-closure.txt" "$root/docs/naming.md" > "$tmp/table-judge.txt"; check $? "$(tail -1 "$tmp/table-judge.txt")"
grep '^DIFF' "$tmp/table-judge.txt" | head -10 | sed 's/^/   /'

echo "== 2. the probes through javac, ECJ, kotlinc and the assembler: extract --closure, check, every verdict pinned"
: > "$tmp/verdicts.txt"
docs=()
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --release 21 -g -nowarn -proc:none -d "$tmp/javac" "$here/probes/J2c.java" "$here/probes/Look.java" \
  "$here/probes/look/Integer.java" > "$tmp/javac-p.txt" 2>&1; check $? "javac compiles the Java probes"
java "${jvm[@]}" -jar "$(one ecj)" --release 21 -g -nowarn -proc:none -d "$tmp/ecj" "$here/probes/J2c.java" "$here/probes/Look.java" \
  "$here/probes/look/Integer.java" > "$tmp/ecj-p.txt" 2>&1; check $? "ECJ compiles the Java probes"
kotlinc -d "$tmp/kotlinc" "$here/probes/K2c.kt" "$here/probes/K2cDecl.kt" > "$tmp/kotlinc-p.txt" 2>&1; check $? "kotlinc compiles the Kotlin probes"
tool Probe2c asm "$here/probes/E2c.asm" "$tmp/assembler" > /dev/null && tool Probe2c asm "$here/probes/Shadow.asm" "$tmp/assembler" > /dev/null \
  && [ -f "$tmp/assembler/java/lang/Integer.class" ]
check $? "the assembler writes the listings' classes, java/lang/Integer.class among them"
for c in javac ecj kotlinc assembler; do tool Probe2c list "$tmp/$c" > "$tmp/$c.ids"; done
for c in javac ecj kotlinc assembler; do
  cp="$tmp/$c"; [ "$c" = kotlinc ] && cp="$tmp/$c:$STDLIB"
  if lift "$c" "$cp" "$c" "$tmp/$c.ids"; then
    ok "achates extract --compiler $c --closure and achates check on $(wc -l < "$tmp/$c.ids") methods: $(tail -1 "$tmp/$c.check.txt" | cut -d' ' -f2-7)"
    judge verdicts "$c" "$tmp/$c.json" "$tmp/$c.manifest.json" >> "$tmp/verdicts.txt"
    docs+=("$c")
  else fail "achates extract or check on the $c probes: $(tail -1 "$tmp/$c.extract.txt") $(tail -1 "$tmp/$c.check.txt" 2> /dev/null)"; fi
done
pin verdicts.txt
want() { grep -qxF "$2" "$tmp/verdicts.txt"; check $? "$1"; }
want "Integer.divideUnsigned links; its closure's toUnsignedLong is in externals (5.2, E3 row 02); no JDK callee" \
  "javac ACCEPTED review2c.J2c#di(II)I u=00/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
want "Integer.compareUnsigned: the signed Integer.compare of its closure is no row, so not in externals" \
  "javac ACCEPTED review2c.J2c#ci(II)I u=00/0 ext=[java.lang.Integer#compareUnsigned(II)I] callees=[] rs=[]"
want "Long.compareUnsigned: likewise without Long.compare" \
  "javac ACCEPTED review2c.J2c#cl(JJ)I u=00/0 ext=[java.lang.Long#compareUnsigned(JJ)I] callees=[] rs=[]"
want "a dropped Long.remainderUnsigned (pop2) still links" \
  "javac ACCEPTED review2c.J2c#dropL(JJ)I u=00/0 ext=[java.lang.Long#remainderUnsigned(JJ)J] callees=[] rs=[]"
want "a wrapper's externals: its callees' rows and closures (5.2, transitive)" \
  "javac ACCEPTED review2c.J2c#viaBoth(IIJJ)J u=0000/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J java.lang.Long#compareUnsigned(JJ)I] callees=[review2c.J2c#helper(II)I review2c.J2c#helperL(JJ)J] rs=[]"
want "M5's rows beside a J row, sorted by bytes" \
  "javac ACCEPTED review2c.J2c#grow([II)[I u=00/0 ext=[java.lang.Integer#remainderUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J java.lang.Math#min(II)I java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V java.util.Arrays#copyOf([II)[I] callees=[] rs=[]"
want "a lookalike owner is a program method (E2: the exact owner), the real row beside it a row" \
  "javac ACCEPTED review2c.Look#look(II)I u=00/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[review2c.look.Integer#divideUnsigned(II)I] rs=[]"
want "kotlinc: UInt / UInt is the J row, both parameters and the return unsigned (KU4, KU5)" \
  "kotlinc ACCEPTED review2c.K2cKt#divU-feOb9K0(II)I u=11/1 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
want "kotlinc: ULong.mod is Long.remainderUnsigned" \
  "kotlinc ACCEPTED review2c.K2cKt#modUL-PWzV0Is(JJ)J u=11/1 ext=[java.lang.Long#remainderUnsigned(JJ)J] callees=[] rs=[]"
want "kotlinc: UInt < UInt is Integer.compareUnsigned, the Boolean return unflagged" \
  "kotlinc ACCEPTED review2c.K2cKt#ltU-feOb9K0(II)Z u=11/0 ext=[java.lang.Integer#compareUnsigned(II)I] callees=[] rs=[]"
want "kotlinc: an unsigned property read through its getter (a lifted callee), divided; the object parameter unflagged" \
  "kotlinc ACCEPTED review2c.K2cKt#boxDiv-Qn1smSk(Lreview2c/Box2c;I)I u=01/1 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[review2c.Box2c#getU-pVg5ArA()I] rs=[]"
want "kotlinc: a value class over UInt is no unsigned classifier (KN3); its division links" \
  "kotlinc ACCEPTED review2c.K2cDeclKt#halfOf-kKKLCJ4(II)I u=01/1 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
# M6-T2f's reviewer step (docs/reviews/M6-T2f.md): after approved v4 and M6-T2f the K rows link (KU2, KU5); these three were
# UNKNOWN_EXTERNAL at their K call before. What stays unknown on the K side: G methods with no row (KU1, "One owner").
want "kotlinc: UInt + UInt links the UInt constructor, a K row (KU2, KU5 after v4 and M6-T2f), flags 11/1 (KU4)" \
  "kotlinc ACCEPTED review2c.K2cKt#addU-feOb9K0(II)I u=11/1 ext=[kotlin.UInt#constructor-impl(I)I] callees=[] rs=[]"
want "kotlinc: a UByte comparison links Intrinsics.compare(II)I, a K row (KU2, KU5), the Boolean return unflagged" \
  "kotlinc ACCEPTED review2c.K2cKt#narrowCmp-YVftJsw(BB)Z u=11/0 ext=[kotlin.jvm.internal.Intrinsics#compare(II)I] callees=[] rs=[]"
want "kotlinc: a range test links uintCompare; its closure's Intrinsics.compare(II)I, a row, is in externals (5.2)" \
  "kotlinc ACCEPTED review2c.K2cKt#rangeU-WZ4Q5Ns(I)Z u=1/0 ext=[kotlin.UnsignedKt#uintCompare(II)I kotlin.jvm.internal.Intrinsics#compare(II)I] callees=[] rs=[]"
want "kotlinc: UInt.equals-impl0, in G with no row, stays UNKNOWN_EXTERNAL (KU1, \"One owner\")" \
  "kotlinc REJECTED review2c.Meters#equals-impl0(II)Z u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:kotlin.UInt#equals-impl0(II)Z]"
want "kotlinc: UInt.hashCode-impl, in G with no row, stays UNKNOWN_EXTERNAL (KU1, \"One owner\")" \
  "kotlinc REJECTED review2c.Meters#hashCode-impl(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:kotlin.UInt#hashCode-impl(I)I]"
want "assembler: an InterfaceMethodref of the row is no link (E2 (2))" \
  "assembler REJECTED review2c.E2c#itf(II)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:java.lang.Integer#divideUnsigned(II)I]"
want "assembler: invokevirtual of the row is no link (E2 (1))" \
  "assembler REJECTED review2c.E2c#virtNull(II)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:java.lang.Integer#divideUnsigned(II)I]"
want "assembler: invokeinterface of the row is no link (E2 (1))" \
  "assembler REJECTED review2c.E2c#ifaceNull(II)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:java.lang.Integer#divideUnsigned(II)I]"
want "assembler: the signed Integer.compare is no row" \
  "assembler REJECTED review2c.E2c#compareSigned(II)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:java.lang.Integer#compare(II)I]"
want "assembler: a wrong descriptor of Long.compareUnsigned is no row" \
  "assembler REJECTED review2c.E2c#wrongRet(JJ)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:java.lang.Long#compareUnsigned(JJ)J]"
want "assembler: Z arguments to an (II)I row link (3.3: a narrow value is read as I)" \
  "assembler ACCEPTED review2c.E2c#zdiv(ZZ)I u=00/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
want "assembler: a caller beside a class-path java/lang/Integer links to the row (the image's class), the class not analysed" \
  "assembler ACCEPTED review2c.Sh#sh(II)I u=00/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
! grep -q '^assembler [A-Z]* java\.' "$tmp/verdicts.txt"; check $? "assembler: no record of a java.* method (the shadow is not analysed; E2: no JDK record)"
diff <(grep '^javac ' "$tmp/verdicts.txt" | cut -d' ' -f2-) <(grep '^ecj ' "$tmp/verdicts.txt" | cut -d' ' -f2-) > "$tmp/ecj.diff"
check $? "ECJ's $(grep -c '^ecj ' "$tmp/verdicts.txt") verdict lines equal javac's"

echo "== 3. externals and callees by docs/ownership.md 5.2, read independently"
for c in "${docs[@]}"; do
  judge externals "$tmp/table.txt" "$tmp/$c.json" "$tmp/$c.manifest.json" > "$tmp/$c.ext.txt"; check $? "$c: $(tail -1 "$tmp/$c.ext.txt")"
  grep '^DIFF' "$tmp/$c.ext.txt" | head -5 | sed 's/^/   /'
done

echo "== 4. the emitted calls (achates lean on the javac document)"
if "$achates" lean --manifest="$tmp/javac.manifest.json" --out="$tmp/javac-pkg" "$tmp/javac.json" > "$tmp/javac.lean.txt" 2>&1; then
  judge leancalls "$tmp/table.txt" "$tmp/javac.json" "$tmp/javac.manifest.json" "$tmp/javac-pkg/Funs.lean" "$tmp/javac-pkg" > "$tmp/lc.txt"
  check $? "$(tail -1 "$tmp/lc.txt")"
else tail -3 "$tmp/javac.lean.txt"; fail "achates lean on the javac document"; fi

echo "== 5. plants"
python3 - "$tmp/table.txt" "$tmp/table-p.txt" << 'EOF'
import sys
out = [l.replace(',java.lang.Integer#toUnsignedLong(I)J', '') if l.startswith('java.lang.Integer#divideUnsigned(II)I\t') else l
       for l in open(sys.argv[1], encoding='utf-8')]
open(sys.argv[2], 'w', encoding='utf-8').writelines(out)
EOF
judge table "$tmp/table-p.txt" "$root/docs/jdk-model-closure.txt" "$root/docs/naming.md" > "$tmp/table-p-judge.txt"
[ $? = 1 ] && grep -q '^DIFF java.lang.Integer#divideUnsigned(II)I: closure' "$tmp/table-p-judge.txt"
check $? "power: a table whose divideUnsigned omits toUnsignedLong from its closure differs from the listing"
# M6-T2f's reviewer step: the K part of the table (KU2, KU5): a K row left out, a K model swapped, a closure edge that is no row
for k in 'drop:kotlin.UnsignedKt#uintCompare(II)I:named in naming.md, not in the table' \
         'model:kotlin.UByte#constructor-impl(B)B:product' \
         'edge:kotlin.UnsignedKt#ulongCompare(JJ)I:closure'; do
  python3 - "$tmp/table.txt" "$tmp/table-k.txt" "${k%%:*}" << 'EOF'
import sys
how, out = sys.argv[3], []
for l in open(sys.argv[1], encoding='utf-8'):
    if how == 'drop' and l.startswith('kotlin.UnsignedKt#uintCompare(II)I\t'):
        continue
    if how == 'model' and l.startswith('kotlin.UByte#constructor-impl(B)B\t'):
        l = l.replace('Jdk.Kotlin.ubyteConstructor', 'Jdk.Kotlin.ushortConstructor')
    if how == 'edge' and l.startswith('kotlin.UnsignedKt#ulongCompare(JJ)I\t'):
        l = l.rstrip('\n') + ',kotlin.jvm.internal.Intrinsics#compare(JJ)I\n'
    out.append(l)
open(sys.argv[2], 'w', encoding='utf-8').writelines(out)
EOF
  r="${k#*:}"
  judge table "$tmp/table-k.txt" "$root/docs/jdk-model-closure.txt" "$root/docs/naming.md" > "$tmp/table-k-judge.txt"
  [ $? = 1 ] && grep -qF "DIFF ${r%%:*}: ${r#*:}" "$tmp/table-k-judge.txt"
  check $? "power (K): a table with ${k%%:*} at ${r%%:*} differs from the listing or naming.md"
done
python3 - "$tmp/javac.manifest.json" "$tmp/javac-p.manifest.json" << 'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
for e in d['methods']:
    if e['id'] == 'review2c.J2c#viaHelper(II)I':
        e['externals'] = [x for x in e['externals'] if 'toUnsignedLong' not in x]
json.dump(d, open(sys.argv[2], 'w'))
EOF
judge externals "$tmp/table.txt" "$tmp/javac.json" "$tmp/javac-p.manifest.json" > "$tmp/ext-p.txt"
[ $? = 1 ] && [ "$(grep -c '^DIFF' "$tmp/ext-p.txt")" = 1 ]
check $? "power: a manifest whose wrapper lacks its callee's toUnsignedLong differs by 5.2"
# 10g on an edited copy of the javac document: one edit per method, one validator run; each edit refused by the rule the text names.
python3 - "$tmp/javac.json" "$tmp/javac-p.json" > "$tmp/edits.txt" << 'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
m = {x['id']: x for x in d['methods']}
def first_call(node):
    if isinstance(node, dict):
        if node.get('k') == 'call':
            return node
        node = list(node.values())
    if isinstance(node, list):
        for v in node:
            c = first_call(v)
            if c:
                return c
def edit(i, rule, fn, what):
    fn(m['review2c.J2c#' + i])
    print('%s\treview2c.J2c#%s\t%s' % (rule, i, what))
edit('di(II)I', 'V-JDK-1', lambda x: first_call(x['body']).__setitem__('dispatch', 'exact'), 'a dispatch on a row call')
edit('ri(II)I', 'V-CALL-2', lambda x: first_call(x['body']).__setitem__('target', 'java.lang.Integer#divideUnsigned(JJ)J'), 'a descriptor no row has')
edit('wi(I)J', 'V-CALL-2', lambda x: first_call(x['body']).__setitem__('target', 'java.lang.Long#toUnsignedLong(I)J'), 'another owner')
edit('ci(II)I', 'V-CALL-2', lambda x: first_call(x['body']).__setitem__('target', 'java.lang.Integer#compare(II)I'), "the closure's signed compare")
# M6-T2f's reviewer step: the K rows are activated (KU5), so a K row is no longer V-CALL-2; ulongCompare's closure edge compare(JJ)I,
# no row, is (7.1: "Intrinsics.compare(JJ)I as a direct call" keeps the refusal). The `ok` edits below must leave no line.
edit('dropI(II)I', 'V-CALL-2', lambda x: first_call(x['body']).__setitem__('target', 'kotlin.jvm.internal.Intrinsics#compare(JJ)I'),
     "ulongCompare's closure edge compare(JJ)I, no row")
edit('dropRI(II)I', 'ok', lambda x: first_call(x['body']).__setitem__('target', 'kotlin.UnsignedKt#uintCompare(II)I'),
     'an activated K row (uintCompare) with I arguments, its result dropped')
edit('dropDL(JJ)I', 'V-JDK-1', lambda x: first_call(x['body']).__setitem__('target', 'kotlin.UnsignedKt#uintCompare(II)I'),
     'J arguments to the K row uintCompare(II)I')
def ubyte(x, i, arg):
    c = x['body'][i]['value']
    c['target'] = 'kotlin.UByte#constructor-impl(B)B'
    c['args'] = [{"k": "load", "place": {"k": "local", "name": arg}}]
edit('nest(III)I', 'V-JDK-2', lambda x: ubyte(x, 1, 't1'), "the UByte constructor on an I result with no 3.2.3 proof (remainderUnsigned's)")
edit('byteArgs(BS)I', 'ok', lambda x: ubyte(x, 2, 'a_1'), "the UByte constructor on a B parameter's ofByte copy (3.2.3, KU2), its B result into an I local")
edit('dl(JJ)J', 'V-JDK-1', lambda x: first_call(x['body']).__setitem__('target', 'java.lang.Integer#divideUnsigned(II)I'), 'J arguments to an (II)I row')
edit('dropW(I)I', 'V-CALL-1', lambda x: first_call(x['body'])['args'].append(dict(first_call(x['body'])['args'][0])), 'one argument too many')
edit('cl(JJ)I', 'V-ASG-1', lambda x: x['locals'][0].__setitem__('type', 'J'), "Long.compareUnsigned's I result into a J local")
edit('mixWide(JIJ)J', 'V-FLAG-1', lambda x: x['params'][0].__setitem__('unsigned', True), 'a true unsigned flag in a javac document')
json.dump(d, open(sys.argv[2], 'w'))
EOF
"$achates" validate-ir "$tmp/javac-p.json" > "$tmp/vp.txt" 2>&1; vrc=$?
[ "$vrc" = 1 ]; check $? "validate-ir refuses the edited copy of the javac document (exit $vrc)"
while IFS=$'\t' read -r rule id what; do
  if [ "$rule" = ok ]; then ! grep -qF " $id " "$tmp/vp.txt"; check $? "10g: $what ($id) is valid"
  else grep -qF "$rule $id " "$tmp/vp.txt"; check $? "10g: $what ($id) is $rule"; fi
done < "$tmp/edits.txt"

echo "== 6. round 2: rows in arms no execution reaches (5.2: reachable or not), a program class Jdk.Integer, more 10g edits"
: > "$tmp/round2.txt"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --release 21 -g -nowarn -proc:none -d "$tmp/javac-dead" "$here/probes/Dead2c.java" \
  > "$tmp/javac-d.txt" 2>&1 \
  && javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --release 21 -g -nowarn -proc:none -d "$tmp/javac-clash" "$here/probes/Clash2c.java" \
       "$here/probes/clash/Integer.java" >> "$tmp/javac-d.txt" 2>&1
check $? "javac compiles Dead2c.java, and Clash2c.java with clash/Integer.java"
java "${jvm[@]}" -jar "$(one ecj)" --release 21 -g -nowarn -proc:none -d "$tmp/ecj-dead" "$here/probes/Dead2c.java" > "$tmp/ecj-d.txt" 2>&1
check $? "ECJ compiles Dead2c.java"
for d in javac:dead ecj:dead javac:clash; do
  c="${d%%:*}"; n="$c-${d#*:}"
  tool Probe2c list "$tmp/$n" > "$tmp/$n.ids"
  if lift "$c" "$tmp/$n" "$n" "$tmp/$n.ids"; then
    ok "achates extract --compiler $c --closure and achates check on $(wc -l < "$tmp/$n.ids") methods of $n: $(tail -1 "$tmp/$n.check.txt" | cut -d' ' -f2-7)"
    judge verdicts "$c" "$tmp/$n.json" "$tmp/$n.manifest.json" >> "$tmp/round2.txt"
    judge externals "$tmp/table.txt" "$tmp/$n.json" "$tmp/$n.manifest.json" > "$tmp/$n.ext.txt"; check $? "$n: $(tail -1 "$tmp/$n.ext.txt")"
    grep '^DIFF' "$tmp/$n.ext.txt" | head -5 | sed 's/^/   /'
    [ "${d#*:}" = dead ] && docs+=("$n")   # --deep runs these models against the JVM
  else fail "achates extract or check on $n: $(tail -1 "$tmp/$n.extract.txt") $(tail -1 "$tmp/$n.check.txt" 2> /dev/null)"; fi
done
pin round2.txt
want2() { grep -qxF "$2" "$tmp/round2.txt"; check $? "$1"; }
want2 "a row in the dead arm only is in externals (5.2: reachable or not), with its closure" \
  "javac ACCEPTED review2c.Dead2c#deadArm([III)I u=000/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
want2 "a callee called in the dead arm only: its row is in externals, the callee in callees" \
  "javac ACCEPTED review2c.Dead2c#deadCallee([IJJ)J u=000/0 ext=[java.lang.Long#remainderUnsigned(JJ)J] callees=[review2c.Dead2c#helperL(JJ)J] rs=[]"
want2 "rows nested in the dead arm" \
  "javac ACCEPTED review2c.Dead2c#deadNested([III)I u=000/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[] rs=[]"
want2 "the program's Jdk.Integer is a lifted callee, the real row beside it a row (E2: the exact owner)" \
  "javac ACCEPTED review2c.Clash2c#both(II)I u=00/0 ext=[java.lang.Integer#divideUnsigned(II)I java.lang.Integer#toUnsignedLong(I)J] callees=[Jdk.Integer#divideUnsigned(II)I] rs=[]"
want2 "the program's Jdk.Integer#toUnsignedLong is a lifted callee beside the row of the same name and descriptor" \
  "javac ACCEPTED review2c.Clash2c#wide(I)J u=0/0 ext=[java.lang.Integer#toUnsignedLong(I)J] callees=[Jdk.Integer#toUnsignedLong(I)J] rs=[]"
diff <(grep '^javac ACCEPTED review2c.Dead2c' "$tmp/round2.txt" | cut -d' ' -f2-) <(grep '^ecj ' "$tmp/round2.txt" | cut -d' ' -f2-) > "$tmp/ecj2.diff" \
  && [ "$(grep -c '^ecj ACCEPTED ' "$tmp/round2.txt")" = 7 ]
check $? "ECJ's Dead2c lines equal javac's, all seven accepted (the constructor included)"
# The emitted package of the clash: it imports the J models' module and declares their two names (the build fails: --deep).
if "$achates" lean --manifest="$tmp/javac-clash.manifest.json" --out="$tmp/javac-clash-pkg" "$tmp/javac-clash.json" > "$tmp/clash.lean.txt" 2>&1; then
  f="$tmp/javac-clash-pkg/Funs.lean"
  grep -qx 'import AchatesExec.Jdk.Integer' "$f" && grep -q '^def Jdk.Integer.divideUnsigned ' "$f" && grep -q '^def Jdk.Integer.toUnsignedLong ' "$f" \
    && [ "$(grep -c '_root_.Jdk.Integer.divideUnsigned a b' "$f")" = 3 ] && [ "$(grep -c '_root_.Jdk.Integer.toUnsignedLong a' "$f")" = 2 ]
  check $? "achates lean on the clash: AchatesExec.Jdk.Integer imported, Jdk.Integer.divideUnsigned and toUnsignedLong declared, five calls of the names"
else tail -3 "$tmp/clash.lean.txt"; fail "achates lean on the clash document"; fi
# 10g on a second edited copy of the javac document, one edit per method, one validator run: each refused by the rule the text
# names, at the node the edit made (10g: "I/J arguments have those expression types"; "a dispatch or wrong external signature fails
# V-JDK-1"; "Calls in unreachable statement arrays obey these same rules"; 3.2: a call is no expression).
python3 - "$tmp/javac.json" "$tmp/javac-q.json" > "$tmp/edits-q.txt" << 'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
m = {x['id']: x for x in d['methods']}
def call(i, k):
    s = m['review2c.J2c#' + i]['body'][k]
    return s['value'] if s['k'] == 'assign' else s
def load(n):
    return {"k": "load", "place": {"k": "local", "name": n}}
def edit(i, rule, at, fn, what):
    fn()
    print('%s\treview2c.J2c#%s\t%s\t%s' % (rule, i, at, what))
edit('byteArgs(BS)I', 'V-JDK-1', '/body/2/value/args/0', lambda: call('byteArgs(BS)I', 2)['args'].__setitem__(0, load('a')),
     'a B parameter straight into an (II)I row, without its copy')
edit('charArgs(CC)I', 'V-JDK-1', '/body/2/value/args/1', lambda: call('charArgs(CC)I', 2)['args'].__setitem__(1, load('b')),
     'a C parameter straight into an (II)I row')
edit('di(II)I', 'V-JDK-1', '/body/0/value/args/1', lambda: call('di(II)I', 0)['args'].__setitem__(1, {"k": "const", "type": "J", "value": "3"}),
     'a J constant as an argument of an (II)I row')
edit('wi(I)J', 'V-ASG-1', '/body/0/value', lambda: m['review2c.J2c#wi(I)J']['locals'][0].__setitem__('type', 'I'),
     "toUnsignedLong's J result into an I local")
edit('dropI(II)I', 'V-JDK-1', '/body/2/dispatch', lambda: m['review2c.J2c#dropI(II)I']['body'].append(
     {"k": "call", "target": "java.lang.Integer#divideUnsigned(II)I", "dispatch": "exact", "args": [load('a'), load('b')]}),
     'a dispatch on a row call after the return (unreachable)')
edit('ri(II)I', 'V-KIND-1', '/body/0/value/args/0/k', lambda: call('ri(II)I', 0)['args'].__setitem__(0,
     {"k": "call", "target": "java.lang.Integer#divideUnsigned(II)I", "args": [load('a'), load('b')]}),
     "a row call as another row call's argument")
json.dump(d, open(sys.argv[2], 'w'))
EOF
"$achates" validate-ir "$tmp/javac-q.json" > "$tmp/vq.txt" 2>&1; vrc=$?
[ "$vrc" = 1 ]; check $? "validate-ir refuses the second edited copy of the javac document (exit $vrc)"
while IFS=$'\t' read -r rule id at what; do
  grep -F "$rule $id " "$tmp/vq.txt" | grep -qF "$at:"; check $? "10g: $what ($id) is $rule at $at"
done < "$tmp/edits-q.txt"

if [ "$deep" = 1 ]; then
  echo "== deep: every accepted model against the JVM under the heap-shape monitor"
  if ! command -v lake > /dev/null; then fail "lake is not on PATH"; else
    # Round 2. bgc <package> <lake log> <achates lean log>: the gate's build of generated code (docs/testing.md; docs/naming.md,
    # "What the emitter cannot see": any output of the build but Lake's progress lines is a failure), read here, on a package that calls
    # the J models (plan/M6-tasks.md's gate table: M6-T2c changes that step by the calls of the rows; no fixture calls one yet). No
    # warning, error or PANIC line; every import AchatesExec, an existing AchatesExec.Jdk module or the package's own; none of the four
    # words; `main --list` lists every modeled method; the fixpoint check's count equals the text's partial_fixpoint lines.
    bgc() {
      local p="$1" bad=0 i nm nl out cnt
      if grep -qiE 'warning|error|panic' "$2"; then echo "   $p: the build printed"; grep -iE 'warning|error|panic' "$2" | head -3 | sed 's/^/   /'; bad=1; fi
      while read -r i; do
        case "$i" in
          AchatesExec|AchatesExec.Sem|Types|Consts|Funs|Ir|Bridge) ;;   # M12-T4: Main imports Ir, Ir AchatesExec.Sem (naming.md "The package")
          AchatesExec.Jdk.*) [ -f "$root/lean/AchatesExec/Jdk/${i#AchatesExec.Jdk.}.lean" ] || { echo "   $p: import $i"; bad=1; } ;;
          *) echo "   $p: import $i"; bad=1 ;;
        esac
      done < <(cat "$p"/{Types,Consts,Funs,Ir,Bridge,Main}.lean | sed -n 's/^import //p')   # the six executable modules; Tv (proofs) is none
      if grep -qiE 'sorry|axiom|implemented_by|unsafe' "$p"/{Types,Consts,Funs,Ir,Bridge,Main}.lean; then echo "   $p: a forbidden word"; bad=1; fi
      nm="$(sed -nE 's/^[^:]*: ([0-9]+) method\(s\) modeled.*/\1/p' "$3")"
      nl="$("$p/.lake/build/bin/main" --list | wc -l)"
      if [ -z "$nm" ] || [ "$nl" != "$nm" ]; then echo "   $p: --list gives $nl lines, achates lean modeled ${nm:-?}"; bad=1; fi
      printf 'import Main\nimport AchatesProof.FixpointCheck\n\n#assert_all_jresult_fixpoints_in Types Consts Funs Ir Bridge Main\n' > "$p/.lake/FixpointCheck.lean"
      out="$(cd "$p" && lake env lean .lake/FixpointCheck.lean 2>&1)"
      cnt="$(sed -nE 's/^jresult fixpoints checked: [0-9]+ in Types, Consts, Funs, Ir, Bridge, Main; partial_fixpoint functions: ([0-9]+)$/\1/p' <<< "$out")"
      if [ "$(wc -l <<< "$out")" != 1 ] || [ -z "$cnt" ] || [ "$cnt" != "$(cat "$p"/{Types,Consts,Funs,Ir,Bridge,Main}.lean | grep -c '^partial_fixpoint')" ]; then
        echo "   $p: the fixpoint check: $(head -3 <<< "$out")"; bad=1; fi
      return "$bad"
    }
    (cd "$root/lean" && lake build AchatesProof.FixpointCheck < /dev/null > "$tmp/fixpoint-lib.txt" 2>&1)
    check $? "lake build AchatesProof.FixpointCheck in lean/ (what the fixpoint check imports)"
    # model <doc> <method> <inputs> <classpath>: run.out vs jvm.out; the writes are the manifest's, as parameter indices
    model() {
      local wr wa=()
      wr="$(python3 - "$tmp/$1.manifest.json" "$tmp/$1.json" "$2" << 'EOF'
import json, sys
e = [e for e in json.load(open(sys.argv[1]))["methods"] if e["id"] == sys.argv[3]][0]
names = [p["name"] for p in [x for x in json.load(open(sys.argv[2]))["methods"] if x["id"] == sys.argv[3]][0]["params"]]
print(",".join(str(names.index(n)) for n in e.get("writes", [])))
EOF
)"
      [ -n "$wr" ] && wa=(--writes="$wr")
      "$achates" run --ir="$tmp/$1.json" --lean-exe="$tmp/$1-pkg/.lake/build/bin/main" --method="$2" --inputs="$3" > "$tmp/m.out" 2> "$tmp/m.err"
      "$achates" jvm-run --heap-check --no-cache --ir="$tmp/$1.json" --classpath="$4" --method="$2" "${wa[@]}" --inputs="$3" > "$tmp/j.out" 2> "$tmp/j.err" \
        && cmp -s "$tmp/m.out" "$tmp/j.out"
    }
    for c in "${docs[@]}"; do
      cp="$tmp/$c"; [ "$c" = kotlinc ] && cp="$tmp/$c:$STDLIB"
      if { [ -d "$tmp/$c-pkg" ] || "$achates" lean --manifest="$tmp/$c.manifest.json" --out="$tmp/$c-pkg" "$tmp/$c.json" > "$tmp/$c.lean.txt" 2>&1; } \
           && (cd "$tmp/$c-pkg" && lake build < /dev/null > ../$c.lake.txt 2>&1); then
        bgc "$tmp/$c-pkg" "$tmp/$c.lake.txt" "$tmp/$c.lean.txt"
        check $? "$c: the build of generated code's rules hold on the package (Lake's progress lines only, imports, the four words, --list, the fixpoint count)"
        judge inputs "$tmp/$c.json" "$tmp/$c.manifest.json" "$tmp/$c.tsv"
        # Kotlin's value-class box and accessors need an object of the value class, which the harness does not build: left out.
        grep -v 'review2c\.Meters#\(box-impl\|<init>\|unbox-impl\|getV-\)' "$tmp/$c.tsv" > "$tmp/$c.in.tsv"
        n=0; bad=0; thr=0
        for m in $(cut -f1 "$tmp/$c.in.tsv" | sort -u); do
          awk -F'\t' -v m="$m" '$1 == m { print $2 }' "$tmp/$c.in.tsv" > "$tmp/in.ndjson"
          model "$c" "$m" "$tmp/in.ndjson" "$cp"; r=$?
          n=$((n + 1)); thr=$((thr + $(grep -c '"throw":"java.lang.ArithmeticException"' "$tmp/j.out")))
          if [ "$r" != 0 ]; then bad=$((bad + 1)); paste -d'\n' "$tmp/in.ndjson" "$tmp/m.out" "$tmp/j.out" | head -9 | sed 's/^/   /'; head -3 "$tmp/j.err" | sed 's/^/   /'
            echo "   $m differs"; fi
        done
        [ "$bad" = 0 ] && [ "$n" -ge 6 ]
        check $? "$c: model = JVM, monitor quiet, on $n accepted methods and $(wc -l < "$tmp/$c.in.tsv") inputs ($thr ArithmeticException outcomes)"
      else tail -5 "$tmp/$c.lean.txt" "$tmp/$c.lake.txt" 2> /dev/null; fail "$c: achates lean or lake build"; fi
    done
    # Round 2: the clash's package does not build; Lean reports both names already declared (docs/naming.md: the build of generated
    # code fails, nothing is silently replaced), and no executable is written.
    if [ -d "$tmp/javac-clash-pkg" ]; then
      (cd "$tmp/javac-clash-pkg" && lake build < /dev/null > ../clash.lake.txt 2>&1); crc=$?
      [ "$crc" != 0 ] && grep -q '`Jdk.Integer.divideUnsigned` has already been declared' "$tmp/clash.lake.txt" \
        && grep -q '`Jdk.Integer.toUnsignedLong` has already been declared' "$tmp/clash.lake.txt" && [ ! -e "$tmp/javac-clash-pkg/.lake/build/bin/main" ]
      check $? "the clash's package fails to build (exit $crc): Jdk.Integer.divideUnsigned and toUnsignedLong already declared, no executable"
    else fail "no package of the clash document"; fi
    # power (round 2): a package whose build prints a warning (a deprecated definition planted after the emitted text) fails bgc
    printf '\n@[deprecated (since := "2026-10-22")] def review2c.plantedOld : Nat := 1\ndef review2c.plantedNew : Nat := review2c.plantedOld\n' \
      >> "$tmp/javac-dead-pkg/Funs.lean"
    (cd "$tmp/javac-dead-pkg" && lake build < /dev/null > ../plant-w.lake.txt 2>&1) \
      && ! bgc "$tmp/javac-dead-pkg" "$tmp/plant-w.lake.txt" "$tmp/javac-dead.lean.txt" > "$tmp/plant-w.txt" && grep -q 'the build printed' "$tmp/plant-w.txt"
    check $? "power: a build that prints a warning (a planted deprecated definition; Lake exits 0) fails the build-of-generated-code reading"
    # power: the javac package's first call of Integer.divideUnsigned (di's) made a call of remainderUnsigned
    f="$tmp/javac-pkg/Funs.lean"
    python3 - "$f" << 'EOF'
import sys
s = open(sys.argv[1], encoding='utf-8').read()
open(sys.argv[1], 'w', encoding='utf-8').write(s.replace('_root_.Jdk.Integer.divideUnsigned a b  -- line 12', '_root_.Jdk.Integer.remainderUnsigned a b  -- line 12', 1))
EOF
    grep -q 'remainderUnsigned a b  -- line 12$' "$f" && (cd "$tmp/javac-pkg" && lake build < /dev/null > ../lake-p.txt 2>&1)
    grep -P '^review2c.J2c#di\(II\)I\t' "$tmp/javac.in.tsv" | cut -f2 > "$tmp/in.ndjson"
    model javac 'review2c.J2c#di(II)I' "$tmp/in.ndjson" "$tmp/javac"; [ $? = 1 ]
    check $? "power: di's model with remainderUnsigned for divideUnsigned differs from the JVM"
  fi
fi

echo "M6-T2c review: $oks ok, $fails failed"
[ "$fails" -eq 0 ]
