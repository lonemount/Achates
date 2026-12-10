#!/usr/bin/env bash
# Reviewer set for M6-T1c, the lifter that fills the flags (plan/M6-tasks.md, M6-T1c; docs/reviews/M6-T1c.md, "Round 1"). Usage:
#   tests/fixtures/review/M6-T1c/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes and every pin under expected/ equals the fresh output; --update rewrites expected/facts1c.tsv and
# expected/twoarg.txt (read their diff).
#
# The property (docs/ir-spec.md 6a, KN1 to KN3 and KN5; L29 with its M6 row; section 7): the lifter writes into each kotlinc document
# exactly the flags that main's reader (frontend/kotlin's MetadataFacts) gives the analysed classes' members, placed after the IR's
# leading `this`, on the lifted methods and the class records' instance fields, and no flag in a document of another compiler; and a
# call of L29's two-argument signatures whose message is not a text entry is refused (UNKNOWN_EXTERNAL at the call, an ordinary call
# of a platform method, 7.1), never an end of the extraction.
#
#   1. probes/Shapes1c.kt and Parts1c.kt (helper programs, no fixture marker) through the install's kotlinc; tools/Dump1c.java runs
#      the install's reader over the class files (pinned: expected/facts1c.tsv); every concrete method is lifted with
#      `achates extract --compiler kotlinc --closure`, and tools/judge1c.py holds each lifted method and class record to the reader.
#   2. the same classes lifted as javac's: no flag at all (KN1); and that document judged against the reader shows the differences
#      (a plant: the lifter that writes no flag is caught).
#   3. plants on the kotlinc document (one flag cleared, a flag moved onto the receiver, a flag moved one slot, a field flag cleared,
#      a flag added): each is caught.
#   4. tools/goldens1c.py: every IR golden against expected/flags-fx.tsv (the reader on the fixtures' class files, the step before
#      round 1; README says how it is made): the gate compares each golden with the lifter, so this is the lifter on the kotlinc
#      fixtures; javac's, ECJ's and the assembler's goldens carry no flag. Two plants on the pin are caught. M6-T4e's reviewer step
#      after the dry run: the pin holds review/M6-T4e/Round4e.kt's flags (a node at a parameter, a result, a field); once group B's
#      activation writes that golden, four plants of a node's flag are caught (before it, a note). M6-F1b's reviewer step: the pin's
#      lines for M6-F1b's 30 Kotlin fixtures (expected/decl1b.txt, the first unsigned flags of the goldens) are the flags that
#      tools/decl1b.py derives from their declarations (6a's member lists, guards and placement); three plants on the pin are seen by
#      it, and three on check 4's new readings (an unsigned result, an unsigned field, a nullable field).
#   5. F1 (the step before round 1, section 8): probes/TwoArgNoText.asm and TwoArgForms.asm, assembled by review/M6-T5's
#      tools/Asm5.java and lifted with `achates extract --compiler assembler --closure` on the install's kotlin-stdlib: exit 0, and
#      each method's outcome (tools/forms1c.py) is expected/twoarg.txt.
#   6. round 2 (after the activation): probes/Act1c.kt, group N's constructs where a flag the lifter writes decides the verdict, and
#      plan/M6.md's adversarial question (metadata that says non-null while the bytecode can deliver null): the reader pinned
#      (expected/facts-act1c.tsv), the document held to it, every verdict pinned (tools/act1c.py, expected/act1c.txt: each line read
#      against the texts in docs/reviews/M6-T1c.md, "Round 2"), and the same document with its flags cleared moves 14 verdict lines.
#      --deep: every accepted method's model against the JVM under the heap-shape monitor on tools/act1c.tsv (null at each flagged
#      slot), and a plant on E2's boundary line (passOn's arms swapped) is seen.
#   7. round 3: probes/Act1c3.kt, docs/naming.md's M6 entries (E2's boundary line and conditional write-back, E3's placeholders) on
#      shapes that review/M3-T4a's documents/m6 do not hold, and the staleness E2's present arm relies on (docs/ownership.md 4): every
#      verdict pinned (expected/act1c3.txt, read in docs/reviews/M6-T1c.md, "Round 3"); review/M4-T4a's Reemit4, the text's reading,
#      driven by review/M3-T4a's Flow (mode m6), gives the product's Lean of every accepted method, and three other readings differ.
#      --deep: every accepted method's model against the JVM under the heap-shape monitor (tools/act1c3.tsv), a plant on passPair's
#      second write-back is seen, and probes/Act1c3J.java (Java's M(p), E3 on javac roots) by the text's reading and against the JVM.
#   --deep: check 1 on every review set's probe-only .kt files (tools/kprobes.sh's list), each set's classes in one extraction.
# About 38 CPU s (two kotlinc-free JVMs for the tools, three kotlinc, six extractions, three checks, javac and Flow, python); --deep
# adds about 410 CPU s.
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
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-T1c review: FAIL $t is not on PATH" >&2; exit 1; }; done
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well (a `java` first on PATH that adds JAVA_OPTS'
# -Xlog:class+load option and no other), as review/M6-T1a's.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
export ACHATES_CACHE="$tmp/cache"   # B4: no probe touches the shared store
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T1c review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
for j in kotlin kotlin-metadata-jvm kotlin-stdlib kotlin-compiler-embeddable fixture asm asm-tree ir; do
  [ -n "$(one $j)" ] || { echo "M6-T1c review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
kotlinc() { java "${jvm[@]}" -Xmx1g -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" "$@"; }
mkdir -p "$tmp/cls"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here/tools/Dump1c.java" "$here/tools/List1c.java" \
  "$here/../M6-T5/tools/Asm5.java" > "$tmp/javac.txt" 2>&1 || { cat "$tmp/javac.txt"; echo "M6-T1c review: FAIL the tools do not compile" >&2; exit 1; }
tool() { java "${jvm[@]}" -cp "$tmp/cls:$lib/*" "$@"; }
# lift <compiler> <class path> <out.json> <ids file>: every id an entry, with --closure; the exit status is extract's.
lift() {
  local ents=() i
  while read -r i; do ents+=(--entry "$i"); done < "$4"
  "$achates" extract --compiler "$1" --closure --classpath "$2" --out "$3" "${ents[@]}" > "$3.log" 2>&1
}

echo "== 1. the probes' kotlinc documents against the install's reader (tools/judge1c.py)"
if kotlinc -d "$tmp/k" "$here/probes/Shapes1c.kt" "$here/probes/Parts1c.kt" > "$tmp/kotlinc.txt" 2>&1; then
  tool Dump1c "$tmp/k" > "$tmp/facts1c.tsv" 2> "$tmp/dump.txt"
  pin facts1c.tsv
  tool List1c "$tmp/k" > "$tmp/ids.txt"
  lift kotlinc "$tmp/k" "$tmp/k.json" "$tmp/ids.txt"; xrc=$?
  check $xrc "achates extract --compiler kotlinc --closure on the $(wc -l < "$tmp/ids.txt") concrete methods (exit $xrc)"
  if [ "$xrc" = 0 ]; then
    python3 "$here/tools/judge1c.py" kotlinc "$tmp/facts1c.tsv" "$tmp/k.json" > "$tmp/judge.txt"; jrc=$?
    head -20 "$tmp/judge.txt" | grep '^DIFF' | sed 's/^/   /'
    s="$(tail -1 "$tmp/judge.txt")"
    [[ "$s" =~ ^kotlinc:\ ([0-9]+)\ lifted,\ ([0-9]+)\ fields,\ ([0-9]+)\ true\ flags,\ 0\ difference\(s\)$ ]] && [ "$jrc" = 0 ] \
      && [ "${BASH_REMATCH[1]}" -ge 100 ] && [ "${BASH_REMATCH[2]}" -ge 26 ] && [ "${BASH_REMATCH[3]}" -ge 103 ]
    check $? "every lifted method and class record carries exactly the reader's flags, after the IR's this (6a, Placement; KN3): $s (floors 100, 26, 103)"
    # Named shapes, each read in the document (a sample of what judge1c.py holds everywhere).
    python3 - "$tmp/k.json" > "$tmp/named.txt" << 'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
m = {x['id']: x for x in d['methods']}
c = {x['name']: {f['name']: f for f in x['fields']} for x in d.get('classes', [])}
def flags(i): x = m[i]; return [(p['name'], p['nullable'], p['unsigned']) for p in x['params']], (x['ret']['nullable'], x['ret']['unsigned'])
print('member', flags('review1c.Box#member(J[II)[I'))
print('memberExt', flags('review1c.Box#memberExt([II)I'))
print('ext', flags('review1c.Shapes1cKt#ext([IJ)I'))
print('os', flags('review1c.Obj#os([I)I'))
print('om', flags('review1c.Obj#om([I)I'))
print('inner', 'review1c.Outer$In#<init>(Lreview1c/Outer;[I)V' in m and flags('review1c.Outer$In#<init>(Lreview1c/Outer;[I)V'), c['review1c.Outer$In']['a']['nullable'])
print('sub', flags('review1c.Sub#f([I)[I'), flags('review1c.Base#f([I)[I'), c['review1c.Sub']['r']['nullable'], c['review1c.Base']['r']['nullable'])
print('part', flags('review1c.MF1c__Parts1cKt#partOne([I)[I'), 'review1c.MF1c#partOne([I)[I' in m and flags('review1c.MF1c#partOne([I)[I'))
print('fields', [(n, f['nullable'], f['unsigned']) for n, f in sorted(c['review1c.Box'].items())])
EOF
    want() { grep -qxF "$2" "$tmp/named.txt"; check $? "$1"; }
    want "a wide slot before the flagged array: Box#member's a, not w or n; the receiver never (KN2's placement; KN5)" \
      "member ([('this', False, False), ('w', False, False), ('a', True, False), ('n', False, False)], (True, False))"
    want "a member extension's receiver is descriptor parameter 0, after the dispatch receiver (6a's table)" \
      "memberExt ([('this', False, False), ('_this_memberExt', True, False), ('n', False, False)], (False, False))"
    want "a top-level extension's nullable receiver is descriptor parameter 0" \
      "ext ([('_this_ext', True, False), ('n', False, False)], (False, False))"
    want "an object's @JvmStatic member is static: its flag is on IR parameter 0; the instance member's on 1" \
      "os ([('a', True, False)], (False, False))"
    want "the object's instance member" "om ([('this', False, False), ('a', True, False)], (False, False))"
    want "an inner class's constructor has a hidden outer parameter: no fact (KN2's arity), while its field keeps its own" \
      "inner ([('this', False, False), ('this_0', False, False), ('a', False, False)], (False, False)) True"
    want "an override that narrows the return reads its own class's fact (Sub#f's return unflagged, Base#f's flagged); Sub.r is non-null" \
      "sub ([('this', False, False), ('a', True, False)], (False, False)) ([('this', False, False), ('a', True, False)], (True, False)) False True"
    want "a multi-file part (kind 5) has facts; the facade (kind 4) is lifted with none" \
      "part ([('a', True, False)], (True, False)) ([('a', False, False)], (False, False))"
    want "Box's instance fields: row, late, jf, custom nullable; bits, wide unsigned; fixed, li and the delegate unflagged" \
      "fields [('bits', False, True), ('custom', True, False), ('del\$delegate', False, False), ('fixed', False, False), ('jf', True, False), ('late', True, False), ('li', False, False), ('row', True, False), ('wide', False, True)]"

    echo "== 2. the same classes as javac's document (KN1: only a document whose every method is kotlinc's)"
    lift javac "$tmp/k" "$tmp/j.json" "$tmp/ids.txt"; xrc=$?
    check $xrc "achates extract --compiler javac --closure on the same methods (exit $xrc)"
    python3 "$here/tools/judge1c.py" javac "$tmp/facts1c.tsv" "$tmp/j.json" --none > "$tmp/judge-j.txt"
    check $? "javac's document carries no flag: $(tail -1 "$tmp/judge-j.txt")"
    python3 "$here/tools/judge1c.py" javac-vs-reader "$tmp/facts1c.tsv" "$tmp/j.json" > "$tmp/judge-jr.txt"
    [ $? = 1 ] && [[ "$(tail -1 "$tmp/judge-jr.txt")" =~ \ ([0-9]+)\ difference\(s\)$ ]] && [ "${BASH_REMATCH[1]}" -ge 40 ]
    check $? "power: the flagless document against the reader (a lifter that writes no flag): $(tail -1 "$tmp/judge-jr.txt")"

    echo "== 3. plants on the kotlinc document, each caught by tools/judge1c.py"
    python3 - "$tmp/k.json" "$tmp" << 'EOF'
import copy, json, sys
d = json.load(open(sys.argv[1])); out = sys.argv[2]
def plant(name, fn):
    e = copy.deepcopy(d); fn({m['id']: m for m in e['methods']}, {c['name']: c for c in e.get('classes', [])})
    json.dump(e, open(f"{out}/plant-{name}.json", 'w'))
def clear(m, c): m['review1c.Shapes1cKt#top([I[IJ)[I']['params'][0]['nullable'] = False
def onReceiver(m, c): p = m['review1c.Box#take(Lreview1c/Box;)I']['params']; p[0]['nullable'], p[1]['nullable'] = True, False
def shifted(m, c): p = m['review1c.Box#member(J[II)[I']['params']; p[2]['nullable'], p[3]['nullable'] = False, True
def field(m, c): next(f for f in c['review1c.Pair1c']['fields'] if f['name'] == 'b')['nullable'] = False
def added(m, c): m['review1c.Shapes1cKt#readRow(Lreview1c/Box;)I']['params'][0]['nullable'] = True
for n, fn in (('clear', clear), ('receiver', onReceiver), ('shifted', shifted), ('field', field), ('added', added)): plant(n, fn)
EOF
    for p in clear receiver shifted field added; do
      python3 "$here/tools/judge1c.py" "plant-$p" "$tmp/facts1c.tsv" "$tmp/plant-$p.json" > "$tmp/plant-$p.txt"
      [ $? = 1 ] && grep -q ' 1 difference(s)$' "$tmp/plant-$p.txt"; check $? "plant $p: $(grep -m1 '^DIFF' "$tmp/plant-$p.txt")"
    done
  fi
else
  head -20 "$tmp/kotlinc.txt"; fail "the probes do not compile"
fi

echo "== 4. every IR golden against the reader on the fixtures' class files (tools/goldens1c.py, expected/flags-fx.tsv)"
python3 "$here/tools/goldens1c.py" "$root" "$here/expected/flags-fx.tsv" > "$tmp/goldens.txt"; grc=$?
grep '^DIFF' "$tmp/goldens.txt" | head -20 | sed 's/^/   /'
s="$(grep '^goldens: ' "$tmp/goldens.txt")"
[[ "$s" =~ ^goldens:\ ([0-9]+)\ IR\ goldens\ \(([0-9]+)\ kotlinc\),\ [0-9]+\ lifted\ methods,\ [0-9]+\ fields,\ ([0-9]+)\ true\ flags,\ 0\ difference ]] \
  && [ "$grc" = 0 ] && [ "${BASH_REMATCH[2]}" -ge 496 ] && [ "${BASH_REMATCH[3]}" -ge 58 ]
check $? "each golden's flags are the reader's, kotlinc's only: $s (floors since the activation: 496 kotlinc goldens, 58 true flags)"
grep -v 'OwnNullReturnKt#maybe' "$here/expected/flags-fx.tsv" > "$tmp/fx-drop.tsv"
python3 "$here/tools/goldens1c.py" "$root" "$tmp/fx-drop.tsv" > "$tmp/goldens-drop.txt"
[ $? = 1 ] && grep -q 'OwnNullReturnKt#maybe(I)\[I: golden \[.ret:nullable.\] reader \[\]' "$tmp/goldens-drop.txt"
check $? "power: the pin without OwnNullReturnKt#maybe's line leaves the golden's flag unexplained"
{ cat "$here/expected/flags-fx.tsv"; printf 'kotlin/ownership/OwnNullReturn/ownership/OwnNullReturnKt.class\townership/OwnNullReturnKt#maybe(I)[I\tret:nullable,p0:unsigned\n'; } > "$tmp/fx-add.tsv"
python3 "$here/tools/goldens1c.py" "$root" "$tmp/fx-add.tsv" > "$tmp/goldens-add.txt"
[ $? = 1 ] && grep -q 'OwnNullReturnKt#maybe(I)\[I: golden' "$tmp/goldens-add.txt"
check $? "power: a reader flag the golden lacks is seen"
# M6-T4e's reviewer step after the dry run: a node is a type at a parameter, a result and a field (docs/ownership.md 3.1, "The boundary
# (promise v4)"), and KN3's placement flags it as any class type ("Set `nullable` only when the metadata value is marked nullable and
# the descriptor position is an array or class type", ir-spec 6a). The pin holds review/M6-T4e/Round4e.kt's five lines (HN's constructor
# and its field `s: S?`, `retXM(...): XM?`, `retXA(...): XA?`, `bang(s: K?)`). Once that golden exists (group B's activation), the pin
# without the line of a node's flag leaves the golden's flag unexplained, at a node parameter, an intermediate node's result and a node
# field, and a flag on a node parameter that the golden lacks (`chain(k: K)`) is seen; before it, a note.
g4e="$root/tests/fixtures/expected/ir/kotlinc/review/M6-T4e/Round4e.ir.json"
if [ -f "$g4e" ]; then
  for kf in 'Round4eKt#bang(Lreview4er/K;)I p0:nullable' 'Round4eKt#retXM(Lreview4er/HX;)Lreview4er/XM; ret:nullable' 'HN.s:Lreview4er/S; field:nullable'; do
    k="review4er/${kf% *}"; f="${kf#* }"
    grep -qF "	$k	$f" "$here/expected/flags-fx.tsv" && grep -vF "	$k	" "$here/expected/flags-fx.tsv" > "$tmp/fx-node.tsv" \
      && { python3 "$here/tools/goldens1c.py" "$root" "$tmp/fx-node.tsv" > "$tmp/goldens-node.txt"; [ $? = 1 ]; } \
      && grep -qxF "DIFF kotlinc/review/M6-T4e/Round4e $k: golden ['$f'] reader []" "$tmp/goldens-node.txt" \
      && [ "$(grep -c '^DIFF ' "$tmp/goldens-node.txt")" = 1 ]
    check $? "power: the pin without $k's $f (a node's flag) leaves the golden's flag unexplained"
  done
  { cat "$here/expected/flags-fx.tsv"; printf 'review/M6-T4e/Round4e/review4er/Round4eKt.class\treview4er/Round4eKt#chain(Lreview4er/K;)I\tp0:nullable\n'; } > "$tmp/fx-node.tsv"
  python3 "$here/tools/goldens1c.py" "$root" "$tmp/fx-node.tsv" > "$tmp/goldens-node.txt"
  [ $? = 1 ] && grep -qxF "DIFF kotlinc/review/M6-T4e/Round4e review4er/Round4eKt#chain(Lreview4er/K;)I: golden [] reader ['p0:nullable']" "$tmp/goldens-node.txt"
  check $? "power: a reader flag on a node parameter that the golden lacks is seen (chain(k: K))"
else
  echo "     note: the four plants on a node's flag wait for group B's activation (no golden of review/M6-T4e/Round4e.kt)"
fi

# M6-F1b reviewer step: the first unsigned flags of the fixtures' goldens (M6-F1b's 30 Kotlin fixtures, expected/decl1b.txt). The pin's
# lines for them are the recipe's (README); tools/decl1b.py derives each of their members' flags from the declarations by 6a (KN1's member
# lists, KN2's guards, KN3's placement), not from metadata, and must give the pin's lines, no more and no fewer.
fx1b=()
export DECL1B_CACHE="$tmp/decl1b-javap.json"   # one javap over the class files; the plants read it again
while read -r f; do fx1b+=("$root/tests/fixtures/$f"); done < "$here/expected/decl1b.txt"
# the class files: the gate's build of the fixtures (build/fixtures/kotlinc, what `achates fixtures golden` lifts; `reads` declares them)
missing=0; while read -r f; do [ -d "$root/build/fixtures/kotlinc/${f%.kt}" ] || missing=$((missing + 1)); done < "$here/expected/decl1b.txt"
if [ "$missing" = 0 ]; then
  python3 "$here/tools/decl1b.py" "$root/build/fixtures/kotlinc" "$here/expected/flags-fx.tsv" "${fx1b[@]}" > "$tmp/decl1b.txt"; drc=$?
  grep '^DIFF\|^UNMATCHED' "$tmp/decl1b.txt" | head -20 | sed 's/^/   /'
  s="$(tail -1 "$tmp/decl1b.txt")"
  [[ "$s" =~ ^decl1b:\ 30\ fixtures,\ ([0-9]+)\ members,\ ([0-9]+)\ with\ a\ reader\ flag,\ 0\ difference\(s\),\ 0\ unmatched$ ]] \
    && [ "$drc" = 0 ] && [ "${BASH_REMATCH[1]}" -ge 1027 ] && [ "${BASH_REMATCH[2]}" -ge 286 ]
  check $? "M6-F1b's Kotlin fixtures: the pin's flags are the declarations' (tools/decl1b.py): $s (floors 1027 members, 286 flagged)"
  # power: a line dropped, a flag the declaration lacks (u2i returns Int), a flag on the wrong value (mixed's p0 moved to the signed p1)
  K=kotlin/tricky/KtUnsignedConv/tricky/KtUnsignedConvKt.class
  grep -vF "	tricky/KtUnsignedConvKt#i2u(I)I	" "$here/expected/flags-fx.tsv" > "$tmp/d1.tsv"
  sed 's|^\('"$K"'	tricky/KtUnsignedConvKt#u2i-WZ4Q5Ns(I)I	p0:unsigned\)$|\1,ret:unsigned|' "$here/expected/flags-fx.tsv" > "$tmp/d2.tsv"
  sed 's|\(spec/KtUnsignedTypesKt#mixed-0ljlvdc(IIJB)J	\)p0:unsigned,|\1p1:unsigned,|' "$here/expected/flags-fx.tsv" > "$tmp/d3.tsv"
  for pl in "d1|tricky/KtUnsignedConvKt#i2u(I)I: declarations ['ret:unsigned'] reader []|a line dropped" \
            "d2|tricky/KtUnsignedConvKt#u2i-WZ4Q5Ns(I)I: declarations ['p0:unsigned'] reader ['p0:unsigned', 'ret:unsigned']|a flag the declaration lacks" \
            "d3|spec/KtUnsignedTypesKt#mixed-0ljlvdc(IIJB)J: declarations ['p0:unsigned', 'p2:unsigned', 'p3:unsigned', 'ret:unsigned'] reader ['p1:unsigned', 'p2:unsigned', 'p3:unsigned', 'ret:unsigned']|a flag on the wrong value"; do
    IFS='|' read -r t want what <<< "$pl"
    ! cmp -s "$tmp/$t.tsv" "$here/expected/flags-fx.tsv" && { python3 "$here/tools/decl1b.py" "$root/build/fixtures/kotlinc" "$tmp/$t.tsv" "${fx1b[@]}" > "$tmp/$t.txt"; [ $? = 1 ]; } \
      && [ "$(grep -c '^DIFF ' "$tmp/$t.txt")" = 1 ] && grep -q "^DIFF kotlin/[a-z]*/[A-Za-z]* $(printf '%s' "$want" | sed 's/[][]/\\&/g')$" "$tmp/$t.txt"
    check $? "power: decl1b sees $what in the pin ($t)"
  done
  # power of check 4 on the new readings: the pin without an unsigned result, an unsigned field and a nullable field of M6-F1b's goldens
  for kf in 'kotlinc/kotlin/tricky/KtUnsignedConv|tricky/KtUnsignedConvKt#i2u(I)I|ret:unsigned' 'kotlinc/kotlin/spec/KtUnsignedTypes|spec/UBox.u:I|field:unsigned' \
            'kotlinc/kotlin/tricky/KtSafeCall|tricky/Holder.w:[I|field:nullable'; do
    IFS='|' read -r g k f <<< "$kf"
    grep -vF "	$k	$f" "$here/expected/flags-fx.tsv" > "$tmp/fx-1b.tsv" && ! cmp -s "$tmp/fx-1b.tsv" "$here/expected/flags-fx.tsv" \
      && { python3 "$here/tools/goldens1c.py" "$root" "$tmp/fx-1b.tsv" > "$tmp/goldens-1b.txt"; [ $? = 1 ]; } \
      && grep -qxF "DIFF $g $k: golden ['$f'] reader []" "$tmp/goldens-1b.txt" && [ "$(grep -c '^DIFF ' "$tmp/goldens-1b.txt")" = 1 ]
    check $? "power: the pin without $k's $f (M6-F1b) leaves the golden's flag unexplained"
  done
else
  fail "M6-F1b's Kotlin fixtures: $missing of them have no class files under build/fixtures/kotlinc (run \`achates fixtures build --out build/fixtures\`)"
fi

echo "== 5. F1: L29's two-argument calls whose message is not a text entry (probes/TwoArgNoText.asm, TwoArgForms.asm)"
: > "$tmp/twoarg.txt"
for p in TwoArgNoText TwoArgForms; do
  if tool Asm5 "$here/probes/$p.asm" "$tmp/asm-$p" > "$tmp/$p.ids" 2> "$tmp/$p.asm.txt"; then
    lift assembler "$tmp/asm-$p:$STDLIB" "$tmp/$p.json" "$tmp/$p.ids"; xrc=$?
    check $xrc "achates extract --compiler assembler --closure on $p's $(wc -l < "$tmp/$p.ids") methods (exit $xrc; section 7: a refusal, never a stop)"
    [ "$xrc" = 0 ] && python3 "$here/tools/forms1c.py" "$p" "$tmp/$p.json" >> "$tmp/twoarg.txt"
  else
    cat "$tmp/$p.asm.txt"; fail "$p.asm does not assemble"
  fi
done
pin twoarg.txt
want2() { grep -qxF "$2" "$tmp/twoarg.txt"; check $? "$1"; }
want2 "the adopted checkNotNull(Object, String) with a null message: an ordinary call, refused at the call (L29, 7.1)" \
  "TwoArgNoText review.TwoArgNoText#cnn2Null([I)V | refused UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V@2"
want2 "checkNotNullParameter with a null message (an extraction stop since M3): refused the same way" \
  "TwoArgNoText review.TwoArgNoText#paramNull([I)V | refused UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V@2"
want2 "the caller is refused through its callee (7.1's closure)" \
  "TwoArgNoText review.TwoArgNoText#callsCnn2Null([I)I | refused UNKNOWN_EXTERNAL:review.TwoArgNoText#cnn2Null([I)V@1"
want2 "the adopted row with its text entry is check.nonnull (N7)" "TwoArgNoText review.TwoArgNoText#cnn2Ldc([I)V | lifted check.nonnull,return"
want2 "a null message crossing a join: refused at the call, which is a leader" \
  "TwoArgForms review.TwoArgForms#nullJoin([IZ)V | refused UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V@10"
want2 "an ldc that falls into the call at a leader is refused by step 1 alone (earlier refusals keep their reasons)" \
  "TwoArgForms review.TwoArgForms#ldcJoin([IZ)V | refused UNSUPPORTED_INSN:ldc@9"

echo "== 6. round 2: group N's constructs with the lifter's own flags (probes/Act1c.kt; expected/act1c.txt, read in the record)"
if kotlinc -d "$tmp/a" "$here/probes/Act1c.kt" > "$tmp/kotlinc-a.txt" 2>&1; then
  tool Dump1c "$tmp/a" > "$tmp/facts-act1c.tsv" 2> /dev/null
  pin facts-act1c.tsv
  tool List1c "$tmp/a" > "$tmp/a.ids"
  lift kotlinc "$tmp/a" "$tmp/a.json" "$tmp/a.ids"; xrc=$?
  check $xrc "achates extract --compiler kotlinc --closure on Act1c's $(wc -l < "$tmp/a.ids") concrete methods (exit $xrc)"
  python3 "$here/tools/judge1c.py" act1c "$tmp/facts-act1c.tsv" "$tmp/a.json" > "$tmp/judge-a.txt"; jrc=$?
  grep '^DIFF' "$tmp/judge-a.txt" | head -5 | sed 's/^/   /'
  [[ "$(tail -1 "$tmp/judge-a.txt")" =~ ^act1c:\ ([0-9]+)\ lifted,\ ([0-9]+)\ fields,\ ([0-9]+)\ true\ flags,\ 0\ difference\(s\)$ ]] && [ "$jrc" = 0 ] \
    && [ "${BASH_REMATCH[3]}" -ge 18 ]
  check $? "the document carries exactly the reader's flags: $(tail -1 "$tmp/judge-a.txt") (floor 18 flags)"
  "$achates" check --out="$tmp/a.manifest.json" "$tmp/a.json" > "$tmp/check-a.txt" 2>&1; crc=$?
  check $crc "achates check on the document (exit $crc)"
  python3 "$here/tools/act1c.py" "$tmp/a.json" "$tmp/a.manifest.json" > "$tmp/act1c.txt"
  pin act1c.txt
  want6() { grep -qxF "$2" "$tmp/act1c.txt"; check $? "$1"; }
  want6 "E2's boundary, an argument: an M(p) binding passed to a nullable parameter is accepted (5.0)" \
    "ACCEPTED review1c2.Act1cKt#passOn([I)I p0 assumes nonnull(a),unshared(a)"
  want6 "a nullable result and its caller's !!: accepted, check.nonnull at the use" "ACCEPTED review1c2.Act1cKt#useMaybeBang(I)I - assumes -"
  want6 "null stored in a nullable field: accepted (KN3's field slot)" "ACCEPTED review1c2.Act1cKt#storeN(Lreview1c2/Cell;I)V - assumes nonnull(c),unshared(c)"
  want6 "M6-T3b's \$default has no fact (KN2): a caller's null for its reference parameter is NULL_ELEMENTS" \
    "REJECTED review1c2.Act1cKt#callsDflt()I - NULL_ELEMENTS"
  want6 "the adversarial question: a lateinit field is null after the constructor: NULLABLE_FIELD (field-nonnull)" \
    "REJECTED review1c2.Late1c#<init>()V - NULLABLE_FIELD"
  want6 "the adversarial question: a nullable-bounded type parameter has no flag, so its null argument is NULL_ELEMENTS" \
    "REJECTED review1c2.Act1cKt#callsBoundedNull()I - NULL_ELEMENTS"
  want6 "the adversarial question: Array<IntArray?>'s rows carry no flag (D12): a null row written is NULL_ELEMENTS" \
    "REJECTED review1c2.Act1cKt#storeRowNull([[I)V - NULL_ELEMENTS"
  want6 "the adversarial question: a static @JvmField holding null keeps L38's refusal (KN3: a static field has no slot)" \
    "REJECTED review1c2.Act1cKt#readNil()I - CLINIT_SIDE_EFFECT"
  # power: the same document with every flag cleared (main's lifter) moves the verdicts that the flags decide
  python3 - "$tmp/a.json" "$tmp/a0.json" << 'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
for m in d['methods']:
    for p in m.get('params', []): p['nullable'] = False
    if 'ret' in m: m['ret']['nullable'] = False
for c in d.get('classes', []):
    for f in c['fields']: f['nullable'] = False
json.dump(d, open(sys.argv[2], 'w'))
EOF
  "$achates" check --out="$tmp/a0.manifest.json" "$tmp/a0.json" > /dev/null 2>&1
  python3 "$here/tools/act1c.py" "$tmp/a0.json" "$tmp/a0.manifest.json" | cut -d' ' -f1,2,4- > "$tmp/act1c-0.txt"
  moved="$(cut -d' ' -f1,2,4- "$tmp/act1c.txt" | diff - "$tmp/act1c-0.txt" | grep -c '^>')"
  [ "$moved" -ge 13 ] && grep -qxF "REJECTED review1c2.Act1cKt#passNull()I NULL_ELEMENTS" "$tmp/act1c-0.txt"
  check $? "power: the document without its flags moves $moved verdicts (passNull NULL_ELEMENTS, storeN and clearV NULLABLE_FIELD, ...)"
  if [ "$deep" = 1 ]; then
    echo "== deep 6: every accepted method of Act1c, the model against the JVM under the heap-shape monitor (tools/act1c.tsv)"
    if ! command -v lake > /dev/null; then fail "lake is not on PATH"
    elif "$achates" lean --manifest="$tmp/a.manifest.json" --out="$tmp/apkg" "$tmp/a.json" > "$tmp/lean-a.txt" 2>&1 \
         && (cd "$tmp/apkg" && lake build < /dev/null > ../lake-a.txt 2>&1); then
      # model <method> <inputs>: run.out vs jvm.out; the writes are the manifest's, as parameter indices
      model() {
        local wr wa=()
        wr="$(python3 - "$tmp/a.manifest.json" "$tmp/a.json" "$1" << 'EOF'
import json, sys
e = [e for e in json.load(open(sys.argv[1]))["methods"] if e["id"] == sys.argv[3]]
if not e or e[0]["status"] != "ACCEPTED": print("REJECTED"); sys.exit(0)
names = [p["name"] for p in [x for x in json.load(open(sys.argv[2]))["methods"] if x["id"] == sys.argv[3]][0]["params"]]
print(",".join(str(names.index(n)) for n in e[0].get("writes", [])))
EOF
)"
        [ "$wr" = REJECTED ] && return 2
        [ -n "$wr" ] && wa=(--writes="$wr")
        "$achates" run --ir="$tmp/a.json" --lean-exe="$tmp/apkg/.lake/build/bin/main" --method="$1" --inputs="$2" > "$tmp/m.out" 2> "$tmp/m.err"
        "$achates" jvm-run --heap-check --no-cache --ir="$tmp/a.json" --classpath="$tmp/a:$STDLIB" --method="$1" "${wa[@]}" --inputs="$2" > "$tmp/j.out" 2> "$tmp/j.err" \
          && cmp -s "$tmp/m.out" "$tmp/j.out"
      }
      n=0; bad=0; nulls=0
      for m in $(cut -f1 "$here/tools/act1c.tsv" | sort -u); do
        awk -F'\t' -v m="$m" '$1 == m { print $2 }' "$here/tools/act1c.tsv" > "$tmp/in.ndjson"
        model "$m" "$tmp/in.ndjson"; r=$?
        n=$((n + 1)); nulls=$((nulls + $(grep -c 'null' "$tmp/in.ndjson")))
        if [ "$r" != 0 ]; then bad=$((bad + 1)); paste -d'\n' "$tmp/in.ndjson" "$tmp/m.out" "$tmp/j.out" | head -9 | sed 's/^/   /'; head -3 "$tmp/j.err" | sed 's/^/   /'
          [ "$r" = 2 ] && echo "   $m is not accepted"; echo "   $m differs"; fi
      done
      # every accepted method of the probe but the object's private constructor has inputs
      grep '^ACCEPTED ' "$tmp/act1c.txt" | cut -d' ' -f2 | grep -v 'Statics1c#<init>' | sort > "$tmp/acc.txt"
      cut -f1 "$here/tools/act1c.tsv" | sort -u | comm -23 "$tmp/acc.txt" - > "$tmp/noin.txt"
      [ "$bad" = 0 ] && [ ! -s "$tmp/noin.txt" ] && [ "$n" -ge 24 ]
      check $? "model = JVM, monitor quiet, on $n accepted methods and $(wc -l < "$here/tools/act1c.tsv") inputs ($nulls with a null), every accepted method read$( [ -s "$tmp/noin.txt" ] && echo "; without inputs: $(tr '\n' ' ' < "$tmp/noin.txt")")"
      # power: E2's boundary line of passOn with its arms swapped (a non-null argument passed on as none) is seen
      sed -i 's|^  let maybe1 ← if _root_.Java.isnull a then .ok _root_.Option.none else (do .ok «#P0»)  -- line 42$|  let maybe1 ← if _root_.Java.isnull a then .ok «#P0» else (do .ok _root_.Option.none)  -- line 42|' "$tmp/apkg/Funs.lean"
      grep -q 'isnull a then .ok «#P0» else (do .ok _root_.Option.none)  -- line 42$' "$tmp/apkg/Funs.lean" && (cd "$tmp/apkg" && lake build < /dev/null > ../lake-p.txt 2>&1)
      grep -P "^review1c2.Act1cKt#passOn\(\[I\)I\t" "$here/tools/act1c.tsv" | cut -f2 > "$tmp/in.ndjson"
      model 'review1c2.Act1cKt#passOn([I)I' "$tmp/in.ndjson"; [ $? = 1 ]
      check $? "power: passOn's boundary line with its arms swapped differs from the JVM"
    else tail -5 "$tmp/lean-a.txt" "$tmp/lake-a.txt"; fail "achates lean or lake build on Act1c"; fi
  fi
else
  head -20 "$tmp/kotlinc-a.txt"; fail "probes/Act1c.kt does not compile"
fi

echo "== 7. round 3: docs/naming.md's M6 entries on new shapes, and the staleness E2 relies on (probes/Act1c3.kt; expected/act1c3.txt, read in the record)"
if kotlinc -d "$tmp/r3" "$here/probes/Act1c3.kt" > "$tmp/kotlinc-r3.txt" 2>&1; then
  tool List1c "$tmp/r3" > "$tmp/r3.ids"
  lift kotlinc "$tmp/r3" "$tmp/r3.json" "$tmp/r3.ids"; xrc=$?
  check $xrc "achates extract --compiler kotlinc --closure on Act1c3's $(wc -l < "$tmp/r3.ids") concrete methods (exit $xrc)"
  "$achates" check --out="$tmp/r3.manifest.json" "$tmp/r3.json" > "$tmp/check-r3.txt" 2>&1; crc=$?
  check $crc "achates check on the document (exit $crc)"
  python3 "$here/tools/act1c.py" "$tmp/r3.json" "$tmp/r3.manifest.json" > "$tmp/act1c3.txt"
  pin act1c3.txt
  want7() { grep -qxF "$2" "$tmp/act1c3.txt"; check $? "$1"; }
  want7 "stale (ownership 4, event 2 by a callee's summary write): the snapshot after its slot is replaced, at a boundary: AMBIGUOUS_PATH" \
    "REJECTED review1c3.Act1c3Kt#staleCallee(Lreview1c3/Box;)I - AMBIGUOUS_PATH"
  want7 "stale: the slot replaced by a store" "REJECTED review1c3.Act1c3Kt#staleStore(Lreview1c3/Box;)I - AMBIGUOUS_PATH"
  want7 "stale: the slot cleared (a null store)" "REJECTED review1c3.Act1c3Kt#staleClear(Lreview1c3/Box;)I - AMBIGUOUS_PATH"
  want7 "stale: the slot replaced in a loop" "REJECTED review1c3.Act1c3Kt#staleLoop(Lreview1c3/Box;I)I - AMBIGUOUS_PATH"
  want7 "stale (event 3): the previous iteration's object at a boundary" "REJECTED review1c3.Act1c3Kt#prevIterPass(I)I - AMBIGUOUS_PATH"
  want7 "not stale: the object written through the slot by a callee is the snapshot's, so E2's present arm reads it" \
    "ACCEPTED review1c3.Act1c3Kt#sameObj(Lreview1c3/Box;)I - assumes nonnull(b),unshared(b)"
  want7 "E2 and E3 in a constructor: M(A(0)) moved into a nullable field" "ACCEPTED review1c3.HoldC#<init>(I)V - assumes -"
  want7 "E2: two conditional write-backs into one root" "ACCEPTED review1c3.Act1c3Kt#passPair(Lreview1c3/Pair2;)I - assumes nonnull(p),unshared(p)"
  # The text's reading: review/M4-T4a's Reemit4 (written from docs/naming.md, the M6 entries included) over the product checker's facts,
  # driven by review/M3-T4a's Flow (mode m6, as its check 10), against the product's Lean of every accepted method of the document.
  rv="$root/tests/fixtures/review"; gen="$root/frontend/emit/src/test/java/achates/emit"
  reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
  fcp=""; for j in "$lib"/*.jar; do fcp="$fcp${fcp:+:}$j"; done
  if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -cp "$fcp" -d "$tmp/flow" \
       "$rv/M2-T1a/tools/Spec2.java" "$rv/M1-S1/tools/Reemit.java" "$rv/M2-T6a/tools/Reemit2.java" "$rv/M4-T4a/tools/Reemit4.java" \
       "$rv/M1-S1/tools/m4/ObjectsBlocks.java" "$rv/M3-T4a/tools/Reemit3.java" "$rv/M3-T4a/tools/Flow.java" "$rv/M3-T4a/tools/CheckerFacts.java" \
       "$gen/RandomFlow.java" "$gen/Rng.java" "$gen/Samples.java" > "$tmp/javac-flow.txt" 2>&1; then
    java "${jvm[@]}" -Xss256m -cp "$fcp:$tmp/flow" Flow multi \
      -- "$tmp/r3-m6.txt" m6 "$reserved" "$tmp/r3out" "$tmp/r3.json" \
      -- "$tmp/r3-wbroot.txt" -Dalt=wbRootTest m6 "$reserved" "$tmp/r3wbroot" "$tmp/r3.json" \
      -- "$tmp/r3-wbunc.txt" -Dalt=wbUnconditional m6 "$reserved" "$tmp/r3wbunc" "$tmp/r3.json" \
      -- "$tmp/r3-e3live.txt" -Dalt=e3Live m6 "$reserved" "$tmp/r3e3live" "$tmp/r3.json" > "$tmp/r3-multi.txt" 2>&1
    grep -E ': reemit4 |^(INVALID|PRODUCT) ' "$tmp/r3-m6.txt" | sed 's/^/     /'
    grep -qxF 'm6 documents 1, reemit4 same 1, differ 0, reemit3 same 1, differ 0, invalid 0' "$tmp/r3-m6.txt"
    check $? "the text's reading gives the product's Lean of every accepted method (Reemit4 in full, Reemit3 block by block)"
    for alt in wbroot:"the write-back's test on the root, not the argument's snapshot" wbunc:"the write-back with no conditional (before E2)" \
               e3live:"placeholders only for a root live at the entry"; do
      grep -qxF 'm6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0' "$tmp/r3-${alt%%:*}.txt"
      check $? "power: ${alt#*:} differs on the document"
    done
  else head -5 "$tmp/javac-flow.txt"; fail "review/M3-T4a's Flow and review/M4-T4a's Reemit4 do not compile"; fi
  if [ "$deep" = 1 ]; then
    echo "== deep 7: every accepted method of Act1c3, the model against the JVM under the heap-shape monitor (tools/act1c3.tsv)"
    # modelin <ir> <manifest> <main> <classes> <method> <inputs>: both runs exit 0, one line per input, the same lines; the writes are the
    # manifest's, as indices of the declared parameters (a constructor's receiver is none); exit 2 for a method that is not accepted
    modelin() {
      local wr wa=()
      wr="$(python3 - "$2" "$1" "$5" << 'EOF'
import json, sys
e = [e for e in json.load(open(sys.argv[1]))["methods"] if e["id"] == sys.argv[3]]
if not e or e[0]["status"] != "ACCEPTED": print("REJECTED"); sys.exit(0)
names = [p["name"] for p in [x for x in json.load(open(sys.argv[2]))["methods"] if x["id"] == sys.argv[3]][0]["params"]]
if "#<init>" in sys.argv[3]: names = names[1:]
print(",".join(str(names.index(n)) for n in e[0].get("writes", [])))
EOF
)"
      [ "$wr" = REJECTED ] && return 2
      [ -n "$wr" ] && wa=(--writes="$wr")
      "$achates" run --ir="$1" --lean-exe="$3" --method="$5" --inputs="$6" > "$tmp/m.out" 2> "$tmp/m.err" \
        && "$achates" jvm-run --heap-check --no-cache --ir="$1" --classpath="$4:$STDLIB" --method="$5" "${wa[@]}" --inputs="$6" > "$tmp/j.out" 2> "$tmp/j.err" \
        && [ "$(wc -l < "$tmp/m.out")" = "$(wc -l < "$6")" ] && cmp -s "$tmp/m.out" "$tmp/j.out"
    }
    if ! command -v lake > /dev/null; then fail "lake is not on PATH"
    elif "$achates" lean --manifest="$tmp/r3.manifest.json" --out="$tmp/r3pkg" "$tmp/r3.json" > "$tmp/lean-r3.txt" 2>&1 \
         && (cd "$tmp/r3pkg" && lake build < /dev/null > ../lake-r3.txt 2>&1); then
      exe="$tmp/r3pkg/.lake/build/bin/main"
      n=0; bad=0; nulls=0
      for m in $(cut -f1 "$here/tools/act1c3.tsv" | sort -u); do
        awk -F'\t' -v m="$m" '$1 == m { print $2 }' "$here/tools/act1c3.tsv" > "$tmp/in.ndjson"
        modelin "$tmp/r3.json" "$tmp/r3.manifest.json" "$exe" "$tmp/r3" "$m" "$tmp/in.ndjson"; r=$?
        n=$((n + 1)); nulls=$((nulls + $(grep -c 'null' "$tmp/in.ndjson")))
        if [ "$r" != 0 ]; then bad=$((bad + 1)); paste -d'\n' "$tmp/in.ndjson" "$tmp/m.out" "$tmp/j.out" | head -9 | sed 's/^/   /'; head -3 "$tmp/m.err" "$tmp/j.err" | sed 's/^/   /'
          [ "$r" = 2 ] && echo "   $m is not accepted"; echo "   $m differs"; fi
      done
      grep '^ACCEPTED ' "$tmp/act1c3.txt" | cut -d' ' -f2 | sort > "$tmp/acc3.txt"
      cut -f1 "$here/tools/act1c3.tsv" | sort -u | comm -23 "$tmp/acc3.txt" - > "$tmp/noin3.txt"
      [ "$bad" = 0 ] && [ ! -s "$tmp/noin3.txt" ] && [ "$n" -ge 27 ]
      check $? "model = JVM, monitor quiet, on $n accepted methods and $(wc -l < "$here/tools/act1c3.tsv") inputs ($nulls with a null), every accepted method read$( [ -s "$tmp/noin3.txt" ] && echo "; without inputs: $(tr '\n' ' ' < "$tmp/noin3.txt")")"
      # power: passPair's second write-back tested on the first argument's snapshot (the wrong M(p)) is seen
      sed -i -E 's/^(  let «#P0» ← if _root_\.Java\.isnull )t2( then \.ok «#P0» else \(do let obj2 ← _root_\.Java\.putfield «#P0» \(fun c v => \{ c with «#b» := v \}\) wb2;)/\1t1\2/' "$tmp/r3pkg/Funs.lean"
      grep -q 'isnull t1 then .ok «#P0» else (do let obj2 ← _root_.Java.putfield «#P0» (fun c v => { c with «#b» := v }) wb2;' "$tmp/r3pkg/Funs.lean" \
        && (cd "$tmp/r3pkg" && lake build < /dev/null > ../lake-r3p.txt 2>&1)
      grep -P "^review1c3.Act1c3Kt#passPair\(Lreview1c3/Pair2;\)I\t" "$here/tools/act1c3.tsv" | cut -f2 > "$tmp/in.ndjson"
      modelin "$tmp/r3.json" "$tmp/r3.manifest.json" "$exe" "$tmp/r3" 'review1c3.Act1c3Kt#passPair(Lreview1c3/Pair2;)I' "$tmp/in.ndjson"; [ $? = 1 ]
      check $? "power: passPair's second write-back tested on the first argument's snapshot differs from the JVM"
    else tail -5 "$tmp/lean-r3.txt" "$tmp/lake-r3.txt"; fail "achates lean or lake build on Act1c3"; fi
    # Java's M(p) (probes/Act1c3J.java, KN4 (b)): E3's placeholders in a javac document, by the text's reading and against the JVM
    if javac -nowarn -d "$tmp/r3j" "$here/probes/Act1c3J.java" > "$tmp/javac-r3j.txt" 2>&1; then
      tool List1c "$tmp/r3j" > "$tmp/r3j.ids"
      lift javac "$tmp/r3j" "$tmp/r3j.json" "$tmp/r3j.ids"; xrc=$?
      "$achates" check --out="$tmp/r3j.manifest.json" "$tmp/r3j.json" > "$tmp/check-r3j.txt" 2>&1; crc=$?
      python3 "$here/tools/act1c.py" "$tmp/r3j.json" "$tmp/r3j.manifest.json" > "$tmp/act1c3j.txt"
      [ "$xrc" = 0 ] && [ "$crc" = 0 ] && [ "$(grep -c '^ACCEPTED ' "$tmp/act1c3j.txt")" = "$(wc -l < "$tmp/act1c3j.txt")" ] && [ -s "$tmp/act1c3j.txt" ]
      check $? "Act1c3J: extract --compiler javac and check exit 0, every method accepted ($(grep -c '^ACCEPTED ' "$tmp/act1c3j.txt") of $(wc -l < "$tmp/act1c3j.txt"))"
      java "${jvm[@]}" -Xss256m -cp "$fcp:$tmp/flow" Flow multi -- "$tmp/r3j-m6.txt" m6 "$reserved" "$tmp/r3jout" "$tmp/r3j.json" > "$tmp/r3j-multi.txt" 2>&1
      grep -qxF 'm6 documents 1, reemit4 same 1, differ 0, reemit3 same 1, differ 0, invalid 0' "$tmp/r3j-m6.txt"
      check $? "Act1c3J: the text's reading gives the product's Lean (placeholders of a multianewarray, an object and a long[] root)"
      if "$achates" lean --manifest="$tmp/r3j.manifest.json" --out="$tmp/r3jpkg" "$tmp/r3j.json" > "$tmp/lean-r3j.txt" 2>&1 \
         && (cd "$tmp/r3jpkg" && lake build < /dev/null > ../lake-r3j.txt 2>&1); then
        grep -qxF '  let «#A0» := (_root_.Option.none : _root_.JArrayRef (_root_.JArrayRef _root_.JInt))' "$tmp/r3jpkg/Funs.lean"
        check $? "Act1c3J: multi's placeholder has the root's Lean reference type, a row type"
        n=0; bad=0
        for m in $(cut -f1 "$here/tools/act1c3j.tsv" | sort -u); do
          awk -F'\t' -v m="$m" '$1 == m { print $2 }' "$here/tools/act1c3j.tsv" > "$tmp/in.ndjson"
          modelin "$tmp/r3j.json" "$tmp/r3j.manifest.json" "$tmp/r3jpkg/.lake/build/bin/main" "$tmp/r3j" "$m" "$tmp/in.ndjson"; r=$?
          n=$((n + 1))
          if [ "$r" != 0 ]; then bad=$((bad + 1)); paste -d'\n' "$tmp/in.ndjson" "$tmp/m.out" "$tmp/j.out" | head -9 | sed 's/^/   /'; echo "   $m differs (exit $r)"; fi
        done
        cut -d' ' -f2 "$tmp/act1c3j.txt" | sort > "$tmp/acc3j.txt"
        cut -f1 "$here/tools/act1c3j.tsv" | sort -u | comm -23 "$tmp/acc3j.txt" - > "$tmp/noin3j.txt"
        [ "$bad" = 0 ] && [ ! -s "$tmp/noin3j.txt" ] && [ "$n" -ge 5 ]
        check $? "Act1c3J: model = JVM, monitor quiet, on $n accepted methods and $(wc -l < "$here/tools/act1c3j.tsv") inputs, every accepted method read"
      else tail -5 "$tmp/lean-r3j.txt" "$tmp/lake-r3j.txt"; fail "achates lean or lake build on Act1c3J"; fi
    else head -10 "$tmp/javac-r3j.txt"; fail "probes/Act1c3J.java does not compile"; fi
  fi
else
  head -20 "$tmp/kotlinc-r3.txt"; fail "probes/Act1c3.kt does not compile"
fi

if [ "$deep" = 1 ]; then
  echo "== deep: check 1 on every review set's probe-only .kt files"
  for set in $(find "$root/tests/fixtures/review" -name '*.kt' | sed "s|$root/tests/fixtures/review/||" | cut -d/ -f1 | sort -u); do
    files=()
    for f in $(find "$root/tests/fixtures/review/$set" -name '*.kt' | sort); do grep -q '^// achates-fixture' "$f" || files+=("$f"); done
    [ ${#files[@]} = 0 ] && continue
    dirs=()
    if kotlinc -d "$tmp/d/$set/all" "${files[@]}" > "$tmp/d-$set.txt" 2>&1; then dirs=("$tmp/d/$set/all")
    else for f in "${files[@]}"; do n="$(basename "$f" .kt)"; kotlinc -d "$tmp/d/$set/$n" "$f" > "$tmp/d-$set-$n.txt" 2>&1 && dirs+=("$tmp/d/$set/$n"); done; fi
    for d in "${dirs[@]}"; do
      n="$set/$(basename "$d")"
      tool Dump1c "$d" > "$d.tsv" 2> /dev/null; tool List1c "$d" > "$d.ids"
      [ -s "$d.ids" ] || continue
      lift kotlinc "$d" "$d.json" "$d.ids"; xrc=$?
      if [ "$xrc" != 0 ]; then fail "deep $n: achates extract exit $xrc: $(tail -1 "$d.json.log")"; continue; fi
      python3 "$here/tools/judge1c.py" "$n" "$d.tsv" "$d.json" > "$d.judge"; check $? "deep $(tail -1 "$d.judge")"
      grep '^DIFF' "$d.judge" | head -5 | sed 's/^/   /'
    done
  done
fi

if [ "$fails" = 0 ]; then echo "M6-T1c review: all $oks checks pass"; exit 0; fi
echo "M6-T1c review: $fails check(s) FAILED"
exit 1
