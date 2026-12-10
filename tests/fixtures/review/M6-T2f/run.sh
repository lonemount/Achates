#!/usr/bin/env bash
# Reviewer set for M6-T2f, the link of KU2's seven K rows (plan/M6-tasks.md, M6-T2f; docs/reviews/M6-T2f.md, "Round 1", "Round 2"). Usage:
#   tests/fixtures/review/M6-T2f/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes and every pin under expected/ equals the fresh output; --update rewrites expected/n2f.txt, k2f.txt,
# sources.txt, hide2f.txt and comp2f.txt (read their diff).
#
# The property (docs/ir-spec.md 7.1's M6 paragraph, 7.2's KU1 to KU5, 3.2.3, L19 (d), 10g; docs/ownership.md 5.2 and 5.3; docs/naming.md,
# "Unsigned boundaries and external rows (M6)"; promise v4, soundness 5): a call of one of the seven K rows links by E2 when it is an
# invokestatic of a Methodref naming the row's exact owner, name and descriptor, the owner is a platform class read from the byte-pinned
# jar (a byte-for-byte copy of it included), and each UByte/UShort constructor argument is in range by 3.2.3 on L19's block form; the
# caller's manifest lists the row and the admitted members of its closure in `externals`; the emitted model calls the row's model and
# reads a B/S result with its ordinary boundary to I (sign-extended); and the model equals the JVM. Every other such call, an argument
# outside 3.2.3's proof, an owner read from any other element or absent, stays UNKNOWN_EXTERNAL at its instruction (a call of the
# program's own method under --closure), and a class of the jar's packages beside the jar stops the run at P2k.
#
#   1. probes/N2f.asm and R2f.asm through the product's assembler, lifted with --closure beside the pinned jar and checked: each verdict
#      pinned (expected/n2f.txt); named lines by the 3.2.3 rule that decides them (an S row result, a C element, field or parameter,
#      iand 255/65535, ixor 128, -129, an overwritten B parameter and a loop's iinc refused; B into S, iand 127/32767, ior -128, Z, a B
#      field, an S element and loop-carried B results linked).
#   2. probes/K2f.kt through the install's kotlinc, lifted with --closure and checked: kotlinc's own UByte/UShort shapes, every verdict
#      pinned (expected/k2f.txt), all accepted, externals by 5.2.
#   3. `achates lean` on both documents: each K call of an accepted method is one call of its model, and a UByte/UShort row's result is
#      read with Java.ofByte/ofShort at once, an I/J row's and a dropped one with nothing (tools/judge2f.py lean). Since the M6-F1b
#      reviewer step, as docs/naming.md's "Calls (M4)" case 2 writes it: `let bN ← <model> args` (bN the method's counter of "The
#      numbers of the temporaries"), then `let x := _root_.Java.ofByte bN`, x the IR's own local. A plant of each wrong form in a copy
#      of a package's text is caught at its method alone: the conversion left out, the wrong conversion (zero-extension, the other
#      width's), the wrong name (F1's in-place form, another local, another bN).
#   4. 10g on an edited copy of N2f's document (tools/edits2f.py): five K narrow arguments without 3.2.3's proof (rules 3, 4, 6, 7) are
#      V-JDK-2 at their nodes; two unedited proved ones leave no line.
#   5. Where the owner was read from (KU2, 7.1, soundness 5): R2f's seven calls with no jar, a byte-for-byte copy of the jar under
#      another name, the jar's own owner class files in a jar of another name, probes/Shadow2f.asm's shadows without and with
#      --closure, and the shadows before and after the jar (P2k), pinned (expected/sources.txt).
#   6. Round 1's F1 (probes/Twin2f.asm): 3.2.3 rule 7 reads the type of the instance field that the place names, not a static field of
#      the same name declared before it: the K row's argument read from an int field is UNKNOWN_EXTERNAL and the run goes on, a program
#      callee's B parameter likewise, and a byte instance field beside a static int one links.
#   7. Round 2, F1's repair in its neighbourhood: rule 7 reads the instance field of the place's class, the class that declares the
#      field by JVMS 5.4.3.2 (IR 3.1). probes/Hide2f.asm: a field hidden in a subclass under another descriptor, both ways, for the
#      UByte row and a program callee (the latter also alone); a superinterface's static field that resolution finds first (refused:
#      the JVM's ICCE); two instance fields of one name (V-CLS-1). The IR's verdicts pinned (expected/hide2f.txt), the document valid,
#      the four linked reads' places naming the declaring class. probes/Comp2f.kt: kotlinc's companion @JvmField beside a property of
#      one name and another type, pinned (expected/comp2f.txt); its getstatic of the static byte stays UNKNOWN_EXTERNAL.
#      probes/Same2f.asm: a static and an instance field of one name and one descriptor stop the run at CF2.
#   --deep: the packages built with lake against lean/ (Lake's progress lines only), and every accepted method's model against the JVM
#   under the heap-shape monitor on narrow-boundary inputs (tools/judge2f.py inputs), the shadow's program callees included; power: the
#   jar document's model of R#uint against the JVM with the shadow on the class path differs (what a link by name alone would claim), and
#   N#arith's model without its ofByte differs from the JVM; F1: each accepted witness of Twin2f against the JVM; round 2: Comp2f's
#   three int witnesses against the JVM.
# About 45 CPU s (javac, two kotlinc, the assembler, sixteen extractions, six checks, two achates lean, two validator runs, python;
# 29 CPU s in the gate's form); --deep adds about 230 CPU s more (W about 105 s on four cores).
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
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-T2f review: FAIL $t is not on PATH" >&2; exit 1; }; done
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well (a `java` first on PATH that adds JAVA_OPTS'
# -Xlog:class+load option and no other), as review/M6-T2c's.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
export ACHATES_CACHE="$tmp/cache"   # B4: no probe touches the shared store
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2f review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
for j in kotlin-stdlib kotlin-compiler-embeddable fixture asm ir; do
  [ -n "$(one $j)" ] || { echo "M6-T2f review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
kotlinc() { java "${jvm[@]}" -Xmx1g -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" "$@"; }
mkdir -p "$tmp/cls"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here/tools/Probe2f.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M6-T2f review: FAIL tools/Probe2f.java does not compile" >&2; exit 1; }
tool() { java "${jvm[@]}" -cp "$tmp/cls:$lib/*" "$@"; }
judge() { python3 "$here/tools/judge2f.py" "$@"; }
# extract <name> <compiler> <class path> <ids file> [--closure]: every id an entry; 0 when achates extract exits 0
extract() {
  local ents=() i
  while read -r i; do ents+=(--entry "$i"); done < "$4"
  "$achates" extract --compiler "$2" ${5:+"$5"} --classpath "$3" --out "$tmp/$1.json" "${ents[@]}" > "$tmp/$1.extract.txt" 2>&1
}
checked() { "$achates" check --out="$tmp/$1.manifest.json" "$tmp/$1.json" > "$tmp/$1.check.txt" 2>&1; }

echo "== 1. N2f.asm and R2f.asm through the assembler beside the pinned jar: extract --closure, check, every verdict pinned"
tool Probe2f asm "$tmp/asm" "$here/probes/N2f.asm" "$here/probes/R2f.asm" && tool Probe2f asm "$tmp/sh" "$here/probes/Shadow2f.asm" \
  && tool Probe2f asm "$tmp/tw" "$here/probes/Twin2f.asm" && [ -f "$tmp/sh/kotlin/UInt.class" ]
check $? "the assembler writes the four listings' classes, the shadow kotlin/UInt.class among them"
tool Probe2f list "$tmp/asm" > "$tmp/asm.ids"; grep '^review2f\.R#' "$tmp/asm.ids" > "$tmp/r.ids"
if extract n2f assembler "$tmp/asm:$STDLIB" "$tmp/asm.ids" --closure && checked n2f; then
  ok "achates extract --closure and check on $(wc -l < "$tmp/asm.ids") methods: $(tail -1 "$tmp/n2f.check.txt" | cut -d' ' -f2-7)"
  judge verdicts asm "$tmp/n2f.json" "$tmp/n2f.manifest.json" > "$tmp/n2f.txt"
else fail "achates extract or check on N2f and R2f: $(tail -1 "$tmp/n2f.extract.txt") $(tail -1 "$tmp/n2f.check.txt" 2> /dev/null)"; : > "$tmp/n2f.txt"; fi
pin n2f.txt
want() { grep -qxF "$3" "$tmp/$1"; check $? "$2"; }
B='kotlin.UByte#constructor-impl(B)B'; S='kotlin.UShort#constructor-impl(S)S'
want n2f.txt "3.2.3 rule 6: the UShort row's S result is not in B's range: UNKNOWN_EXTERNAL at the UByte row" \
  "asm REJECTED review2f.N#s2b(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "rule 6: the UByte row's B result is in S's range: both rows linked" \
  "asm ACCEPTED review2f.N#b2s(I)I u=0/0 ext=[$B $S] callees=[] rs=[]"
want n2f.txt "rule 7: a caload's C is not in S's range" "asm REJECTED review2f.N#charArr([C)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$S]"
want n2f.txt "rule 7: a C field is not in S's range" "asm REJECTED review2f.N#fieldC(Lreview2f/F;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$S]"
want n2f.txt "rule 7: a B field is in B's range" "asm ACCEPTED review2f.N#fieldB(Lreview2f/F;)I u=0/0 ext=[$B] callees=[] rs=[]"
want n2f.txt "rule 4: iand 255 is not in B's range" "asm REJECTED review2f.N#mask255(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "rule 4: iand 127 is in B's range" "asm ACCEPTED review2f.N#mask127(I)I u=0/0 ext=[$B] callees=[] rs=[]"
want n2f.txt "rule 4: iand 65535 is not in S's range" "asm REJECTED review2f.N#mask65535(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$S]"
want n2f.txt "rule 3: ixor with 128 is not in B's range" "asm REJECTED review2f.N#xor128(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "rule 1: -129" "asm REJECTED review2f.N#minus129()I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "L7: a B parameter's slot overwritten by an int has an assignment outside 3.2.3" \
  "asm REJECTED review2f.N#overwritten(BI)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "a loop's iinc removes the local from the B-locals (flow-insensitive)" \
  "asm REJECTED review2f.N#loopBad(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "a loop-carried local of i2b and B row results stays a B-local" "asm ACCEPTED review2f.N#loopOk(I)I u=0/0 ext=[$B] callees=[] rs=[]"
want n2f.txt "a C parameter's copy is not in S's range" "asm REJECTED review2f.N#charParam(C)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$S]"
want n2f.txt "an S parameter's copy is not in B's range" "asm REJECTED review2f.N#shortParamToB(S)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want n2f.txt "a Z parameter's copy is in every range" "asm ACCEPTED review2f.N#boolArg(Z)I u=0/0 ext=[$B] callees=[] rs=[]"
want n2f.txt "the S row's result is a proved argument of the program's S parameter (rule 6 for a lifted callee)" \
  "asm ACCEPTED review2f.N#toUserS(I)I u=0/0 ext=[$S] callees=[review2f.N#idS(S)I] rs=[]"
want n2f.txt "uintCompare's closure brings Intrinsics.compare(II)I (5.2, the jar's listing)" \
  "asm ACCEPTED review2f.R#ucmp(II)I u=00/0 ext=[kotlin.UnsignedKt#uintCompare(II)I kotlin.jvm.internal.Intrinsics#compare(II)I] callees=[] rs=[]"
want n2f.txt "ulongCompare's compare(JJ)I is no row: not in externals" \
  "asm ACCEPTED review2f.R#ulcmp(JJ)I u=00/0 ext=[kotlin.UnsignedKt#ulongCompare(JJ)I] callees=[] rs=[]"
[ "$(grep -c ' REJECTED ' "$tmp/n2f.txt")" = 12 ] && [ "$(grep -c ' ACCEPTED ' "$tmp/n2f.txt")" = 28 ]
check $? "12 of N's methods refused at a K row, the other 28 methods of N, F and R accepted"

echo "== 2. K2f.kt through kotlinc beside the pinned jar: extract --closure, check, every verdict pinned"
kotlinc -d "$tmp/kotlinc" "$here/probes/K2f.kt" > "$tmp/kotlinc.txt" 2>&1; check $? "kotlinc compiles K2f.kt"
tool Probe2f list "$tmp/kotlinc" > "$tmp/k.ids"
if extract k2f kotlinc "$tmp/kotlinc:$STDLIB" "$tmp/k.ids" --closure && checked k2f; then
  ok "achates extract --closure and check on $(wc -l < "$tmp/k.ids") methods: $(tail -1 "$tmp/k2f.check.txt" | cut -d' ' -f2-7)"
  judge verdicts kotlinc "$tmp/k2f.json" "$tmp/k2f.manifest.json" > "$tmp/k2f.txt"
else fail "achates extract or check on K2f: $(tail -1 "$tmp/k2f.extract.txt") $(tail -1 "$tmp/k2f.check.txt" 2> /dev/null)"; : > "$tmp/k2f.txt"; fi
pin k2f.txt
[ "$(grep -c ' ACCEPTED ' "$tmp/k2f.txt")" = 27 ] && [ "$(wc -l < "$tmp/k2f.txt")" = 27 ]; check $? "all 27 kotlinc methods accepted"
want k2f.txt "kotlinc's UByte + UByte: the UInt row, then i2b into the UByte row; flags of KU4" \
  "kotlinc ACCEPTED review2f.K2fKt#addB-YVftJsw(BB)B u=11/1 ext=[$B kotlin.UInt#constructor-impl(I)I] callees=[] rs=[]"
want k2f.txt "a UByte range test: the UInt row and uintCompare with its closure" \
  "kotlinc ACCEPTED review2f.K2fKt#inB-8NGXxBw(BBB)Z u=111/0 ext=[kotlin.UInt#constructor-impl(I)I kotlin.UnsignedKt#uintCompare(II)I kotlin.jvm.internal.Intrinsics#compare(II)I] callees=[] rs=[]"
want k2f.txt "KU2's baload producer" "kotlinc ACCEPTED review2f.K2fKt#firstB([B)B u=0/1 ext=[$B] callees=[] rs=[]"

echo "== 3. achates lean: each K call one call of its model, a B/S result read with ofByte/ofShort at once"
for d in n2f k2f; do
  if "$achates" lean --manifest="$tmp/$d.manifest.json" --out="$tmp/$d-pkg" "$tmp/$d.json" > "$tmp/$d.lean.txt" 2>&1; then
    judge lean "$tmp/$d-pkg/Funs.lean" "$tmp/$d.json" "$tmp/$d.manifest.json" > "$tmp/$d.lj.txt"; check $? "$d: $(tail -1 "$tmp/$d.lj.txt")"
    grep '^DIFF' "$tmp/$d.lj.txt" | head -5 | sed 's/^/   /'
  else tail -3 "$tmp/$d.lean.txt"; fail "achates lean on $d"; fi
done
grep -qx 'import AchatesExec.Jdk.Kotlin' "$tmp/n2f-pkg/Funs.lean" 2> /dev/null; check $? "the N2f package imports AchatesExec.Jdk.Kotlin"
# power (brought to "Calls (M4)" case 2 at the M6-F1b reviewer step: `let bN ← <model> args`, then `let x := Java.ofByte bN`): a
# function's first B/S row result planted in each wrong form in a copy of the package's text, caught at that method and nowhere else.
# $tmp/plant (arith's result zero-extended) is --deep's power package as well.
plant() { # plant <n2f|k2f> <out dir> <Lean function> <form>
  mkdir -p "$2" && python3 - "$tmp/$1-pkg/Funs.lean" "$2/Funs.lean" "$3" "$4" << 'EOF'
import re, sys
ls = open(sys.argv[1], encoding='utf-8').read().split('\n')
k = ls.index(next(x for x in ls if x.startswith('def ' + sys.argv[3] + ' ')))
k = next(n for n in range(k + 1, len(ls)) if re.match(r'^  let b1 ← _root_\.Jdk\.Kotlin\.u(byte|short)Constructor ', ls[n]))
call = re.match(r'^  let b1( ← .*?)((  -- line \d+)?)$', ls[k])
conv = re.match(r'^  let (t\d+) := _root_\.Java\.(ofByte|ofShort) b1((  -- line \d+)?)$', ls[k + 1])
rest, c1, x, cv, c2 = call.group(1), call.group(2), conv.group(1), conv.group(2), conv.group(3)
other = {'ofByte': 'ofShort', 'ofShort': 'ofByte'}[cv]
new = {'left-out': ['  let %s%s%s' % (x, rest, c1)],                        # the conversion left out, the result bound to the local
       'zero-extend': [ls[k], '  let %s := BitVec.setWidth 32 b1%s' % (x, c2)],  # the wrong conversion: unsigned
       'other-conv': [ls[k], '  let %s := _root_.Java.%s b1%s' % (x, other, c2)],  # the wrong conversion: the other width's
       'in-place': ['  let %s%s%s' % (x, rest, c1), '  let %s := _root_.Java.%s %s%s' % (x, cv, x, c2)],  # the wrong name: F1's form
       'other-local': [ls[k], '  let t99 := _root_.Java.%s b1%s' % (cv, c2)],    # the wrong name: another local
       'number': ['  let b2%s%s' % (rest, c1), '  let %s := _root_.Java.%s b2%s' % (x, cv, c2)]}[sys.argv[4]]  # the wrong bN
open(sys.argv[2], 'w', encoding='utf-8').write('\n'.join(ls[:k] + new + ls[k + 2:]))
EOF
}
for f in left-out:p-lo zero-extend:plant other-conv:p-oc in-place:p-ip other-local:p-ol number:p-nb; do
  plant n2f "$tmp/${f#*:}" review2f.N.arith "${f%%:*}" && judge lean "$tmp/${f#*:}/Funs.lean" "$tmp/n2f.json" "$tmp/n2f.manifest.json" > "$tmp/${f#*:}.txt"
  [ $? = 1 ] && [ "$(grep -c '^DIFF' "$tmp/${f#*:}.txt")" = 2 ] && [ "$(grep -c '^DIFF review2f\.N#arith(I)I: ' "$tmp/${f#*:}.txt")" = 2 ] \
    && grep -q "ubyteConstructor's result t1 is not read as the text says (let b1 ← _root_.Jdk.Kotlin.ubyteConstructor …, then let t1 := _root_.Java.ofByte b1)" "$tmp/${f#*:}.txt"
  check $? "power: N#arith's UByte row result planted ${f%%:*} is caught there alone"
done
for f in other-conv number; do
  plant k2f "$tmp/k-$f" 'review2f.K2fKt.«andS-HQPci0I»' "$f" && judge lean "$tmp/k-$f/Funs.lean" "$tmp/k2f.json" "$tmp/k2f.manifest.json" > "$tmp/k-$f.txt"
  [ $? = 1 ] && [ "$(grep -c '^DIFF' "$tmp/k-$f.txt")" = 2 ] && [ "$(grep -c '^DIFF review2f\.K2fKt#andS-HQPci0I(SS)S: ' "$tmp/k-$f.txt")" = 2 ]
  check $? "power: K2f's andS UShort row result planted $f is caught there alone"
done

echo "== 4. 10g: K narrow arguments without 3.2.3's proof are V-JDK-2 at their nodes"
python3 "$here/tools/edits2f.py" "$tmp/n2f.json" "$tmp/n2f-e.json" > "$tmp/edits.txt"
"$achates" validate-ir "$tmp/n2f-e.json" > "$tmp/ve.txt" 2>&1; vrc=$?
[ "$vrc" = 1 ]; check $? "validate-ir refuses the edited copy of N2f's document (exit $vrc)"
while IFS=$'\t' read -r rule id at what; do
  if [ "$rule" = ok ]; then ! grep -qF " $id " "$tmp/ve.txt"; check $? "10g: $what ($id) is valid"
  else grep -F "$rule $id " "$tmp/ve.txt" | grep -qF "$at:"; check $? "10g: $what ($id) is $rule at $at"; fi
done < "$tmp/edits.txt"

echo "== 5. where the owner was read from: no jar, a copy, the jar's classes elsewhere, shadows, P2k"
mkdir -p "$tmp/copy" "$tmp/other" && cp "$STDLIB" "$tmp/copy/stdlib-copy.jar"
python3 - "$STDLIB" "$tmp/other/kotlin-stdlib-subset.jar" << 'EOF'
import sys, zipfile
names = ['kotlin/UInt.class', 'kotlin/ULong.class', 'kotlin/UByte.class', 'kotlin/UShort.class', 'kotlin/jvm/internal/Intrinsics.class',
         'kotlin/UnsignedKt.class']
with zipfile.ZipFile(sys.argv[1]) as src, zipfile.ZipFile(sys.argv[2], 'w') as dst:
    for n in names:
        dst.writestr(n, src.read(n))
EOF
cmp -s "$STDLIB" "$tmp/copy/stdlib-copy.jar"; check $? "the copy's bytes are the pinned jar's"
: > "$tmp/sources.txt"
# owner <tag> <class path> [--closure]: R's seven methods; the IR's verdicts (and the extract's stop, without its paths)
owner() {
  if extract "$1" assembler "$2" "$tmp/r.ids" "${3:-}"; then judge verdicts "$1" "$tmp/$1.json" >> "$tmp/sources.txt"
  else echo "$1 STOP $(tail -1 "$tmp/$1.extract.txt" | sed -e "s|$tmp|<tmp>|g")" >> "$tmp/sources.txt"; fi
}
owner nojar "$tmp/asm"
owner copy "$tmp/asm:$tmp/copy/stdlib-copy.jar"
owner other "$tmp/asm:$tmp/other/kotlin-stdlib-subset.jar"
owner shadow "$tmp/asm:$tmp/sh"
owner shadowClosure "$tmp/asm:$tmp/sh" --closure
owner shadowJar "$tmp/asm:$tmp/sh:$STDLIB" --closure
owner jarShadow "$tmp/asm:$STDLIB:$tmp/sh" --closure
pin sources.txt
[ "$(grep -c '^nojar REFUSED .* rs=\[UNKNOWN_EXTERNAL:kotlin\.' "$tmp/sources.txt")" = 7 ]
check $? "no jar: each of the seven calls UNKNOWN_EXTERNAL at its K row (7.1: no platform owner, no row)"
[ "$(grep -c '^copy LIFTED review2f\.R#.* callees=\[kotlin\.' "$tmp/sources.txt")" = 7 ]
check $? "a byte-for-byte copy of the jar under another name: the seven rows linked without --closure (soundness 5)"
[ "$(grep -c '^other REFUSED .* rs=\[UNKNOWN_EXTERNAL:kotlin\.' "$tmp/sources.txt")" = 7 ]
check $? "the jar's own owner class files in a jar of another name are analysed classes: the seven calls UNKNOWN_EXTERNAL (KU2, 7.1)"
[ "$(grep -c '^shadow REFUSED .* rs=\[UNKNOWN_EXTERNAL:kotlin\.' "$tmp/sources.txt")" = 7 ]
check $? "shadows of UInt and UnsignedKt without the jar or --closure: no row by name (UNKNOWN_EXTERNAL)"
want sources.txt "with --closure the shadow UInt is the program's method, called as a callee" \
  "shadowClosure LIFTED review2f.R#uint(I)I u=0/0 ext=[] callees=[kotlin.UInt#constructor-impl(I)I] rs=[]"
want sources.txt "with --closure the shadow uintCompare is the program's method" \
  "shadowClosure LIFTED review2f.R#ucmp(II)I u=00/0 ext=[] callees=[kotlin.UnsignedKt#uintCompare(II)I] rs=[]"
grep -q '^shadowJar STOP achates extract: class path: P2k: <tmp>/sh!/kotlin/UInt.class: ' "$tmp/sources.txt" \
  && grep -q '^jarShadow STOP achates extract: class path: P2k: <tmp>/sh!/kotlin/UInt.class: ' "$tmp/sources.txt"
check $? "the shadows before and after the jar: the run stops at P2k (2.6), no document"

echo "== 6. F1: 3.2.3 rule 7 reads the instance field the place names (Twin2f.asm)"
tool Probe2f list "$tmp/tw" > "$tmp/tw.ids"
if extract twin assembler "$tmp/tw:$STDLIB" "$tmp/tw.ids" --closure; then
  ok "achates extract --closure on Twin2f's $(wc -l < "$tmp/tw.ids") methods exits 0"
  checked twin; judge verdicts twin "$tmp/twin.json" "$tmp/twin.manifest.json" > "$tmp/twin.txt"
else fail "achates extract --closure on Twin2f: $(tail -1 "$tmp/twin.extract.txt" | sed -e "s|$tmp|<tmp>|g")"; : > "$tmp/twin.txt"; fi
want twin.txt "F1: the UByte row's argument read from G's int instance field has no 3.2.3 proof (G's static b is a B): UNKNOWN_EXTERNAL" \
  "twin REJECTED review2f.T#twin(Lreview2f/G;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want twin.txt "F1: H's byte instance field (H's static b is an I) proves the UByte row's argument: linked" \
  "twin ACCEPTED review2f.T#twinOk(Lreview2f/H;)I u=0/0 ext=[$B] callees=[] rs=[]"
want twin.txt "F1: the same int field as the program's idB(B)I argument: UNKNOWN_EXTERNAL (L19 (d))" \
  "twin REJECTED review2f.T#user(Lreview2f/G;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:review2f.T#idB(B)I]"
want twin.txt "F1: wit, refused with user" \
  "twin REJECTED review2f.T#wit(I)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:review2f.T#user(Lreview2f/G;)I]"
want twin.txt "F1: witOk, accepted with twinOk" \
  "twin ACCEPTED review2f.T#witOk(I)I u=0/0 ext=[$B] callees=[review2f.H#<init>()V review2f.T#twinOk(Lreview2f/H;)I] rs=[]"
# The program callee's part alone (no K row in the run), so that it is judged even while the K row stops the whole run.
printf 'review2f.T#wit(I)I\n' > "$tmp/tw2.ids"
if extract twin2 assembler "$tmp/tw" "$tmp/tw2.ids" --closure && checked twin2; then
  judge verdicts twin2 "$tmp/twin2.json" "$tmp/twin2.manifest.json" > "$tmp/twin2.txt"
else fail "achates extract or check on Twin2f's wit: $(tail -1 "$tmp/twin2.extract.txt")"; : > "$tmp/twin2.txt"; fi
want twin2.txt "F1, without the K row: user's idB(B)I argument read from G's int field is UNKNOWN_EXTERNAL (L19 (d), rule 7)" \
  "twin2 REJECTED review2f.T#user(Lreview2f/G;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:review2f.T#idB(B)I]"

echo "== 7. Round 2: F1's repair in its neighbourhood (Hide2f.asm, Comp2f.kt, Same2f.asm)"
tool Probe2f asm "$tmp/hd" "$here/probes/Hide2f.asm" && tool Probe2f asm "$tmp/sm" "$here/probes/Same2f.asm"
check $? "the assembler writes Hide2f's and Same2f's classes"
tool Probe2f list "$tmp/hd" > "$tmp/hd.ids"
if extract hide2f assembler "$tmp/hd:$STDLIB" "$tmp/hd.ids" --closure; then
  ok "achates extract --closure on Hide2f's $(wc -l < "$tmp/hd.ids") methods exits 0"
  judge verdicts hide2f "$tmp/hide2f.json" > "$tmp/hide2f.txt"
  "$achates" validate-ir "$tmp/hide2f.json" > "$tmp/hide2f.v.txt" 2>&1; check $? "Hide2f's document is valid (V-FIELD-1, V-JDK-2, V-CALL-1)"
else fail "achates extract --closure on Hide2f: $(tail -1 "$tmp/hide2f.extract.txt" | sed -e "s|$tmp|<tmp>|g")"; : > "$tmp/hide2f.txt"; fi
pin hide2f.txt
want hide2f.txt "a getfield Q.b:B resolves to the superclass P's byte b (Q's own b is an int): rule 7 proves the UByte row's argument" \
  "hide2f LIFTED review2f.U#up(Lreview2f/Q;)I u=0/0 ext=[] callees=[$B] rs=[]"
want hide2f.txt "getfield Q.b:I is Q's own int b: UNKNOWN_EXTERNAL at the UByte row" \
  "hide2f REFUSED review2f.U#down(Lreview2f/Q;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want hide2f.txt "getfield Q2.b:I resolves to the superclass P2's int b (Q2's own b is a byte): UNKNOWN_EXTERNAL at the UByte row" \
  "hide2f REFUSED review2f.U#up2(Lreview2f/Q2;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
want hide2f.txt "the same read as the program's idB(B)I argument: UNKNOWN_EXTERNAL (L19 (d))" \
  "hide2f REFUSED review2f.U#pUp2(Lreview2f/Q2;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:review2f.U#idB(B)I]"
want hide2f.txt "getfield Q3.b:B resolves to the superinterface I3's static b before P3's byte b (JVMS 5.4.3.2; the JVM's ICCE): refused" \
  "hide2f REFUSED review2f.U#iface(Lreview2f/Q3;)I u=- ext=[] callees=[] rs=[UNSUPPORTED_INSN:getfield]"
want hide2f.txt "I4's static b is an int, so getfield Q4.b:B resolves to P3's byte b: linked" \
  "hide2f LIFTED review2f.U#iface4(Lreview2f/Q4;)I u=0/0 ext=[] callees=[$B] rs=[]"
want hide2f.txt "D2 declares byte b and then int b, both instance fields: not an object class (V-CLS-1), the int read refused" \
  "hide2f REFUSED review2f.U#dup2(Lreview2f/D2;)I u=- ext=[] callees=[] rs=[UNSUPPORTED_TYPE:Lreview2f/D2;,UNSUPPORTED_INSN:getfield]"
python3 - "$tmp/hide2f.json" << 'EOF'
import json, sys
want = {'review2f.U#up(Lreview2f/Q;)I': 'review2f.P', 'review2f.U#down2(Lreview2f/Q2;)I': 'review2f.Q2',
        'review2f.U#pUp(Lreview2f/Q;)I': 'review2f.P', 'review2f.U#iface4(Lreview2f/Q4;)I': 'review2f.P3'}
got = {}
def places(n, out):
    if isinstance(n, dict):
        if n.get('k') == 'field':
            out.append(n['class'])
        for v in n.values():
            places(v, out)
    elif isinstance(n, list):
        for v in n:
            places(v, out)
    return out
for m in json.load(open(sys.argv[1], encoding='utf-8'))['methods']:
    if m['id'] in want:
        got[m['id']] = places(m.get('body', []), [])
sys.exit(0 if all(got.get(k) == [v] for k, v in want.items()) else 1)
EOF
check $? "the field places of up, pUp, down2 and iface4 name the declaring class (P, P, Q2, P3; IR 3.1), whose instance b rule 7 reads"
# The program callee's part alone (no K row in the run), so that it is judged even if a K row stops the whole run (as in 6).
printf 'review2f.U#pUp(Lreview2f/Q;)I\nreview2f.U#pUp2(Lreview2f/Q2;)I\n' > "$tmp/hp.ids"
if extract hide2p assembler "$tmp/hd" "$tmp/hp.ids" --closure; then judge verdicts hide2p "$tmp/hide2p.json" > "$tmp/hide2p.txt"
else fail "achates extract on Hide2f's pUp and pUp2: $(tail -1 "$tmp/hide2p.extract.txt" | sed -e "s|$tmp|<tmp>|g")"; : > "$tmp/hide2p.txt"; fi
grep -qxF "hide2p LIFTED review2f.U#pUp(Lreview2f/Q;)I u=0/0 ext=[] callees=[review2f.U#idB(B)I] rs=[]" "$tmp/hide2p.txt" \
  && grep -qxF "hide2p REFUSED review2f.U#pUp2(Lreview2f/Q2;)I u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:review2f.U#idB(B)I]" "$tmp/hide2p.txt"
check $? "without the K row: pUp's P byte b links idB(B)I, pUp2's P2 int b (Q2's own b a byte) is UNKNOWN_EXTERNAL (L19 (d))"
kotlinc -d "$tmp/kc2f" "$here/probes/Comp2f.kt" > "$tmp/kc2f.txt" 2>&1; check $? "kotlinc compiles Comp2f.kt"
tool Probe2f list "$tmp/kc2f" > "$tmp/kc2f.ids"
if extract comp2f kotlinc "$tmp/kc2f:$STDLIB" "$tmp/kc2f.ids" --closure && checked comp2f; then
  ok "achates extract --closure and check on Comp2f's $(wc -l < "$tmp/kc2f.ids") methods: $(tail -1 "$tmp/comp2f.check.txt" | cut -d' ' -f2-7)"
  judge verdicts comp2f "$tmp/comp2f.json" "$tmp/comp2f.manifest.json" > "$tmp/comp2f.txt"
else fail "achates extract or check on Comp2f: $(tail -1 "$tmp/comp2f.extract.txt") $(tail -1 "$tmp/comp2f.check.txt" 2> /dev/null)"; : > "$tmp/comp2f.txt"; fi
pin comp2f.txt
want comp2f.txt "kotlinc: KF's instance byte b beside the companion's static int b proves the UByte row's argument (rule 7)" \
  "comp2f ACCEPTED review2f.Comp2fKt#kfRead(Lreview2f/KF;)B u=0/1 ext=[$B] callees=[] rs=[]"
want comp2f.txt "kotlinc: the same byte b as the program's idB(Byte) argument" \
  "comp2f ACCEPTED review2f.Comp2fKt#kfUser(Lreview2f/KF;)I u=0/0 ext=[] callees=[review2f.Comp2fKt#idB(B)I] rs=[]"
want comp2f.txt "kotlinc: the companion's static byte b (getstatic) is no field place: UNKNOWN_EXTERNAL at the UByte row" \
  "comp2f REJECTED review2f.Comp2fKt#kdStatic()B u=- ext=[] callees=[] rs=[UNKNOWN_EXTERNAL:$B]"
printf 'review2f.W#mkH(I)I\nreview2f.W#rdH(Lreview2f/SH;)I\n' > "$tmp/sm.ids"
extract same2f assembler "$tmp/sm:$STDLIB" "$tmp/sm.ids" --closure; src=$?
[ "$src" = 2 ] && grep -q 'the class file cannot be read: CF2: duplicate field b:B$' "$tmp/same2f.extract.txt" && [ ! -e "$tmp/same2f.json" ]
check $? "a static and an instance field of one name and one descriptor: the run stops at CF2 (exit $src), no document"

if [ "$deep" = 1 ]; then
  echo "== deep: the packages built, every accepted model against the JVM under the heap-shape monitor"
  if ! command -v lake > /dev/null; then fail "lake is not on PATH"; else
    # model <doc> <method> <inputs> <classpath>: 0 when achates run's outcomes equal jvm-run's (every written parameter is the manifest's)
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
    # build <doc>: achates lean (if not yet) and lake build; Lake's progress lines only
    build() {
      { [ -d "$tmp/$1-pkg" ] || "$achates" lean --manifest="$tmp/$1.manifest.json" --out="$tmp/$1-pkg" "$tmp/$1.json" > "$tmp/$1.lean.txt" 2>&1; } \
        && (cd "$tmp/$1-pkg" && lake build < /dev/null > ../$1.lake.txt 2>&1) && ! grep -qiE 'warning|error|panic' "$tmp/$1.lake.txt"
    }
    # every <doc> <classpath> [<id prefix>]: every accepted method's model against the JVM on judge2f's inputs
    every() {
      local n=0 bad=0 thr=0 m
      judge inputs "$tmp/$1.json" "$tmp/$1.manifest.json" "$tmp/$1.tsv" "${3:-}"
      for m in $(cut -f1 "$tmp/$1.tsv" | sort -u); do
        awk -F'\t' -v m="$m" '$1 == m { print $2 }' "$tmp/$1.tsv" > "$tmp/in.ndjson"
        model "$1" "$m" "$tmp/in.ndjson" "$2"; r=$?
        n=$((n + 1)); thr=$((thr + $(grep -c '"throw"' "$tmp/j.out")))
        if [ "$r" != 0 ]; then bad=$((bad + 1))   # the first three inputs whose outcomes differ: input, model, JVM
          paste "$tmp/in.ndjson" "$tmp/m.out" "$tmp/j.out" | awk -F'\t' '$2 != $3' | head -3 | tr '\t' '\n' | sed 's/^/   /'
          head -3 "$tmp/j.err" | sed 's/^/   /'; echo "   $m differs"; fi
      done
      [ "$bad" = 0 ] && [ "$n" -ge 1 ]
      check $? "$1: model = JVM, monitor quiet, on $n accepted methods and $(wc -l < "$tmp/$1.tsv") inputs ($thr throw outcomes)"
    }
    build n2f; check $? "n2f: the package builds with Lake's progress lines only"
    build k2f; check $? "k2f: the package builds with Lake's progress lines only"
    every n2f "$tmp/asm:$STDLIB"
    every k2f "$tmp/kotlinc:$STDLIB"
    # The shadow's program callees (--closure, no jar): R#uint and R#ucmp call the program's kotlin.UInt and UnsignedKt.
    printf 'review2f.R#ucmp(II)I\nreview2f.R#uint(I)I\n' > "$tmp/shm.ids"
    if extract shm assembler "$tmp/asm:$tmp/sh" "$tmp/shm.ids" --closure && checked shm && build shm; then
      grep -q '_root_.kotlin.UInt.' "$tmp/shm-pkg/Funs.lean" && ! grep -q 'Jdk.Kotlin' "$tmp/shm-pkg/Funs.lean"
      check $? "the shadow's package calls the program's kotlin.UInt function and no K model"
      every shm "$tmp/asm:$tmp/sh" review2f.R
    else fail "the shadow's document or package: $(tail -1 "$tmp/shm.extract.txt")"; fi
    # power: the jar document's model of R#uint (the row's identity) against the JVM with the shadow (x + 1) first on the class path
    grep -P '^review2f.N#arith\(I\)I\t' "$tmp/n2f.tsv" | cut -f2 > "$tmp/arith.ndjson"
    printf '{"v":"achates-value/0.1","args":[5]}\n' > "$tmp/five.ndjson"
    model n2f 'review2f.R#uint(I)I' "$tmp/five.ndjson" "$tmp/asm:$tmp/sh"; [ $? = 1 ] && grep -q '"ok":6' "$tmp/j.out" && grep -q '"ok":5' "$tmp/m.out"
    check $? "power: the row's model of R#uint differs from the JVM that runs the shadow (a link by the name alone would be unsound)"
    # power: N#arith's model with its UByte row's result zero-extended (section 3's plant): 129 for 128, the JVM -127
    cp -r "$tmp/n2f-pkg" "$tmp/n2fp-pkg" && cp "$tmp/plant/Funs.lean" "$tmp/n2fp-pkg/Funs.lean" && cp "$tmp/n2f.json" "$tmp/n2fp.json" \
      && cp "$tmp/n2f.manifest.json" "$tmp/n2fp.manifest.json" && (cd "$tmp/n2fp-pkg" && lake build < /dev/null > ../n2fp.lake.txt 2>&1) \
      && { model n2fp 'review2f.N#arith(I)I' "$tmp/arith.ndjson" "$tmp/asm:$STDLIB"; [ $? = 1 ]; }
    check $? "power: arith's model with the UByte row's result zero-extended builds and differs from the JVM"
    # F1's witnesses (int inputs; jvm-run cannot build G or H, whose static and instance fields share a name): twin's accepted
    # witOk; twin2's wit only while the branch accepts it (the repair refuses it).
    if [ -s "$tmp/twin.json" ] && build twin; then every twin "$tmp/tw:$STDLIB" review2f.T#wit
    else fail "twin: no document or package"; fi
    if grep -q '^twin2 ACCEPTED review2f.T#wit(I)I ' "$tmp/twin2.txt" && build twin2; then every twin2 "$tmp/tw" review2f.T#wit; fi
    # Round 2: Comp2f's int witnesses (jvm-run cannot build KC to KF, whose static and instance fields share a name: O1)
    if [ -s "$tmp/comp2f.json" ] && build comp2f; then every comp2f "$tmp/kc2f:$STDLIB" 'review2f.Comp2fKt#make'
    else fail "comp2f: no document or package"; fi
  fi
fi

echo "M6-T2f review: $oks ok, $fails failed"
[ "$fails" -eq 0 ]
