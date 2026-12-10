#!/usr/bin/env bash
# Reviewer fixtures for M5-T1c: the emitter for extracted constants (frontend/emit: Consts.lean from the `constants` record, the read of a
# static place, the frozen root S(F) on paths; docs/naming.md "Extracted constants (`Consts`, M5-T1a)", "Arrays (M3)"; docs/ir-spec.md 2.7,
# 3.1, 9a; docs/ownership.md 2, 6, 9; docs/reviews/M5-T1c.md). Usage:
#   tests/fixtures/review/M5-T1c/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property: for every valid document with constants, the five modules the product writes are what docs/naming.md gives for the
# record and for the facts the checker hands the emitter (Consts from the record alone: the names of the triple's UTF-8 in hex, the
# literals at the boundary type, every node once in postorder with `by decide`; a read at the access width; a frozen path read from the
# rooted global, never a parameter, a root variable or a write-back), a document without one keeps the M1 text of Consts, and the
# package computes what the JVM computes for every method the checker accepts.
#   1. the documents: tools/gen5c.py (seeds 1 to 3, --deep 1 to 20, and `edges`: a nested holder, names of BMP and supplementary
#      letters with a combining mark, every leaf type at both ends of its range, N = 1024, rows of length 0, the reader's own class as a
#      holder); `achates check` validates two of them and writes their manifests, whose verdicts are pinned (expected/verdicts.txt: the
#      shapes the checker refuses, ALIAS_RETURN, STATIC_ARRAY_WRITE, ALIAS_ARGS, AMBIGUOUS_PATH; M6-T1e reviewer step: a table rebound
#      to null on one arm and read after its check, rb38, was NULL_ELEMENTS and is accepted since M6-T1a's text, whose check.nonnull
#      refines M((S(F))) (docs/ownership.md section 4), so its package is checked against the JVM like the others);
#   2. the text: the product's five modules against review/M4-T4a's Reemit4 over the checker's facts (review/M3-T4a's Flow `objects` and
#      CheckerFacts, which the reviewer step of this task taught the static read and S(F)), byte for byte, on every document; the readers
#      of M1, M2 and M3 (Reemit, Reemit2, Reemit3) block by block (ObjectsBlocks: Consts whole by Reemit.consts, a record that reads a
#      constant left out); four other readings of the text (-Dalt=constsNamespace, constsInlineEmpty, constsUpperHex, constsNoWiden) each
#      change the bytes of a document;
#   3. the semantics: inputs of review/M4-T4b's objlines.py for every accepted method, the JVM's outcome lines (review/M4-T4b's JvmLines on
#      javac's classes of the generated Java, whose <clinit> makes the recorded values), and review/M2-T3b's Emit `objects`: the product's
#      package built against lean/ and every line asked through its entry must equal the JVM's (fixpoint mode; --deep both modes and
#      every document);
#   4. the reverse reading (tools/consts5c.py, sharing nothing with Reemit4): the product's Consts.lean and Funs.lean parsed back against
#      the record (names decoded, values and child references, order, `by decide` on the nodes only, the reads' conversions, no root
#      variable or parameter for a constant), on each built package and on a document without constants (the M1 text); seven planted
#      errors in copies are each named;
#   5. the power of check 3: planted reads and literals in the built package of `edges` (a char read widened as a short, the byte
#      minimum, the boolean true, the int maximum) each change the answers (one in the gate, four with --deep).
# Every JVM runs one at a time with -XX:ActiveProcessorCount=1. Needs java, javac (the pinned JDK 21), python3, lake, bin/achates and
# the CLI's install (frontend/cli/build/install/achates/lib). What this set reads of the tree is in `reads` and README.md.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }
export PYTHONDONTWRITEBYTECODE=1

for t in java javac python3 lake; do
  command -v "$t" > /dev/null || { echo "M5-T1c review: FAIL $t is not on PATH" >&2; exit 1; }
done
"$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T1c review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; the runs below must not start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M5-T1c review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
cp=""; for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
jc=(-J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS   # bin/achates too
r="$here/.."
javac "${jc[@]}" -nowarn -proc:none -cp "$cp" -d "$tmp/tools" "$r"/M2-T1a/tools/*.java "$r"/M2-T1d/tools/Gen.java "$r"/M1-S1/tools/Reemit.java \
  "$r"/M2-T6a/tools/Reemit2.java "$r"/M4-T4a/tools/Reemit4.java "$r"/M1-S1/tools/m4/ObjectsBlocks.java "$r"/M3-T4a/tools/Reemit3.java \
  "$r"/M3-T4a/tools/Flow.java "$r"/M3-T4a/tools/CheckerFacts.java "$r"/M2-T3b/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T1c review: FAIL the tools do not compile:" >&2; tail -20 "$tmp/javac.txt" >&2; exit 1; }

echo "== 1. the documents"
nseed=3; [ "$deep" = 1 ] && nseed=20
d="$tmp/docs"
python3 "$here/tools/gen5c.py" "$d" 1 "$nseed" edges > "$tmp/gen.txt" 2>&1 || { cat "$tmp/gen.txt"; fail "tools/gen5c.py"; }
sem=(g1 edges); [ "$deep" = 1 ] && sem=(edges $(seq -f 'g%g' 1 "$nseed"))
: > "$tmp/verdicts.txt"
for s in "${sem[@]}"; do
  if "$root/bin/achates" check --out "$d/$s/m.json" "$d/$s/doc.ir.json" > "$d/$s/check.txt" 2>&1; then
    python3 -c "import json,sys; [print(sys.argv[2], e['id'].split('#')[1], e['status'], ','.join(r['code'] for r in e.get('reasons', []))) for e in json.load(open(sys.argv[1]))['methods'] if e['status'] != 'ACCEPTED' or sys.argv[2] == 'edges']" "$d/$s/m.json" "$s" >> "$tmp/verdicts.txt"
  else tail -3 "$d/$s/check.txt"; fail "$s: achates check refuses the document (not valid, or no manifest)"; fi
done
if [ "$deep" = 0 ]; then
  if cmp -s "$tmp/verdicts.txt" "$here/expected/verdicts.txt"; then ok "g1 and edges are valid; the checker accepts every method but the seven it must refuse (expected/verdicts.txt)"
  else diff "$here/expected/verdicts.txt" "$tmp/verdicts.txt" | head -10; fail "the verdicts of g1 and edges are not expected/verdicts.txt"; fi
else
  n="$(grep -c ' REJECTED ' "$tmp/verdicts.txt")"
  [ "$n" = "$((7 * nseed))" ] && ok "--deep: every document is valid; the checker refuses seven methods of each ($n)" || fail "--deep: wanted $((7 * nseed)) refused methods, got $n"
fi

echo "== 2. the text: the product against the second readings"
docs=("$d"/*/doc.ir.json)
mkdir -p "$tmp/o"
java "${jvm[@]}" -Xss256m -cp "$cp:$tmp/tools" Flow multi \
  -- "$tmp/objects.txt" objects "$reserved" "$tmp/o/objects" "${docs[@]}" \
  -- "$tmp/b1.txt" -Dsecond=Reemit blocks "$reserved" "${docs[@]}" \
  -- "$tmp/b2.txt" -Dsecond=Reemit2 blocks "$reserved" "${docs[@]}" \
  -- "$tmp/b3.txt" -Dsecond=Reemit3 blocks "$reserved" "${docs[@]}" \
  -- "$tmp/a1.txt" -Dalt=constsNamespace objects "$reserved" "$tmp/o/a1" "$d/g1/doc.ir.json" \
  -- "$tmp/a2.txt" -Dalt=constsInlineEmpty objects "$reserved" "$tmp/o/a2" "$d/edges/doc.ir.json" \
  -- "$tmp/a3.txt" -Dalt=constsUpperHex objects "$reserved" "$tmp/o/a3" "$d/edges/doc.ir.json" \
  -- "$tmp/a4.txt" -Dalt=constsNoWiden objects "$reserved" "$tmp/o/a4" "$d/edges/doc.ir.json" > "$tmp/multi.txt" 2>&1 || { tail -20 "$tmp/multi.txt"; fail "Flow multi"; }
nd="${#docs[@]}"
grep -E '^(DIFF|EXC) ' "$tmp/objects.txt" | head -8
if grep -qx "objects same $nd, differ 0, invalid 0, product refused 0" "$tmp/objects.txt" && grep -qx 'exit 0' "$tmp/objects.txt"; then ok "the five modules of the product equal Reemit4's over the checker's facts on all $nd documents"
else fail "the product against Reemit4: wanted all $nd the same, got '$(grep '^objects same' "$tmp/objects.txt")'"; fi
for b in 1 2 3; do
  grep '^DIFF ' "$tmp/b$b.txt" | head -4
  if grep -qE "^objects judged $nd, same $nd, differ 0, product refused 0" "$tmp/b$b.txt" && grep -qx 'exit 0' "$tmp/b$b.txt"; then ok "reader $b (Reemit$([ "$b" = 1 ] || echo "$b")): Consts whole and every head and block on all $nd documents"
  else fail "reader $b block by block: got '$(grep '^objects judged' "$tmp/b$b.txt")'"; fi
done
a=0; for x in constsNamespace constsInlineEmpty constsUpperHex constsNoWiden; do
  a=$((a + 1))
  if grep -qE '^objects same 0, differ 1' "$tmp/a$a.txt" && grep -qx 'exit 1' "$tmp/a$a.txt"; then ok "power: -Dalt=$x changes the bytes ($(sed -n 's/^DIFF [^ ]* //p' "$tmp/a$a.txt"))"
  else fail "power: -Dalt=$x, wanted a difference, got '$(grep '^objects same' "$tmp/a$a.txt")'"; fi
done

echo "== 3. the semantics: the product's package against the JVM"
mkdir -p "$tmp/jc"
srcs=(); for s in "${sem[@]}"; do srcs+=("$d/$s"/java/*/R.java); done
if javac "${jc[@]}" -encoding UTF-8 -nowarn -g --release 21 -d "$tmp/jc" "${srcs[@]}" "$r/M4-T4b/tools/JvmLines.java" > "$tmp/javac-j.txt" 2>&1; then
  : > "$tmp/cases.tsv"
  for s in "${sem[@]}"; do python3 "$r/M4-T4b/tools/objlines.py" cases "$d/$s/doc.ir.json" "$d/$s/m.json" 6 m5t1c >> "$tmp/cases.tsv"; done
  java "${jvm[@]}" -cp "$tmp/jc" JvmLines "$tmp/cases.tsv" > "$tmp/jvm.tsv" 2> "$tmp/jvm.err" || { tail -3 "$tmp/jvm.err"; fail "JvmLines"; }
  mode=fixpoint; [ "$deep" = 1 ] && mode=both
  rows=0
  for s in "${sem[@]}"; do
    w="$tmp/sem/$s"; mkdir -p "$w"
    grep "^${s/edges/c6}\.R#" "$tmp/jvm.tsv" > "$w/jvm.tsv"
    : > "$w/values.txt"; printf 'import Funs\n' > "$w/Check.lean"
    ( cd "$root" && java "${jvm[@]}" -Dobjects.rejected=allowed -cp "$cp:$tmp/tools" Emit objects "$mode" "$w/out" "$d/$s/doc.ir.json" "$w/Check.lean" "$w/values.txt" "$w/jvm.tsv" ) > "$w/emit.txt" 2>&1
    grep -v '^ok   ' "$w/emit.txt" | grep -v '^note ' | grep -v ' ok, 0 failed' | head -10
    want=1; [ "$mode" = both ] && want=2
    if grep -q "^$want ok, 0 failed" "$w/emit.txt"; then rows=$((rows + $(wc -l < "$w/jvm.tsv"))); ok "$s ($mode): $(grep '^ok   ' "$w/emit.txt" | head -1 | sed 's/^ok   [^:]*: //')"
    else fail "$s: the model of an accepted method answers otherwise than the JVM, or the package does not build"; fi
  done
  [ "$rows" -ge 380 ] || fail "check 3 asked $rows lines, fewer than 380"
else cat "$tmp/javac-j.txt" | head; fail "javac of the generated Java"; fi

echo "== 4. the reverse reading of each built package (tools/consts5c.py)"
for s in "${sem[@]}"; do
  pk="$tmp/sem/$s/out/objects-fixpoint"
  [ -f "$pk/Consts.lean" ] || { fail "$s: no built package (check 3)"; continue; }
  python3 "$here/tools/consts5c.py" "$d/$s/doc.ir.json" "$pk" > "$tmp/c5-$s.txt" 2>&1 && cat "$tmp/c5-$s.txt" || { cat "$tmp/c5-$s.txt" | head -6; fail "$s: the reverse reading"; }
done
python3 - "$tmp/nocst" <<'PY'
import json, os, sys
os.makedirs(sys.argv[1], exist_ok=True)
doc = {"schema": "achates-ir/0.1", "methods": [{"id": "p.A#f(I)I", "compiler": "javac", "params": [{"name": "a", "type": "I", "nullable": False, "unsigned": False}],
       "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [], "body": [{"k": "return", "value": {"k": "load", "place": {"k": "local", "name": "a"}}}]}]}
json.dump(doc, open(sys.argv[1] + "/doc.ir.json", "w"))
PY
if "$root/bin/achates" check --out "$tmp/nocst/m.json" "$tmp/nocst/doc.ir.json" > /dev/null 2>&1 && "$root/bin/achates" lean --manifest "$tmp/nocst/m.json" --out "$tmp/nocst/pkg" "$tmp/nocst/doc.ir.json" > /dev/null 2>&1; then
  python3 "$here/tools/consts5c.py" "$tmp/nocst/doc.ir.json" "$tmp/nocst/pkg" || fail "a document without constants: Consts.lean is not the M1 text"
else fail "achates check or lean on a document without constants"; fi
pl=0
for p in order child upper native nowiden node leaf; do
  c="$tmp/plant-$p"; mkdir -p "$c"; cp "$tmp/sem/edges/out/objects-fixpoint"/{Consts,Funs}.lean "$c/" 2>/dev/null
  [ "$p" = child ] || [ "$p" = leaf ] || [ "$p" = node ] && cp "$tmp/sem/g1/out/objects-fixpoint"/{Consts,Funs}.lean "$c/" 2>/dev/null
  src="$d/edges/doc.ir.json"; [ "$p" = child ] || [ "$p" = leaf ] || [ "$p" = node ] && src="$d/g1/doc.ir.json"
  python3 "$here/tools/plant5c.py" "$c" "$p" > "$c/plant.txt" 2>&1 || { cat "$c/plant.txt"; fail "plant $p"; continue; }
  if python3 "$here/tools/consts5c.py" "$src" "$c" > "$c/out.txt" 2>&1; then fail "power: plant $p is not named by the reverse reading"
  else pl=$((pl + 1)); fi
done
[ "$pl" = 7 ] && ok "power: the reverse reading names each of the seven planted errors (order, child, upper, native, nowiden, node, leaf)"

echo "== 5. the power of check 3: planted reads and literals in the built package of edges"
plants=(widen); [ "$deep" = 1 ] && plants=(widen bytemin bool intmax)
pk="$tmp/sem/edges/out/objects-fixpoint"
if [ -f "$pk/Check.lean" ]; then
  want="$(cut -f3 "$tmp/sem/edges/jvm.tsv")"
  for p in "${plants[@]}"; do
    c="$tmp/p5-$p"; cp -r "$pk" "$c"
    python3 "$here/tools/plant5c.py" "$c" "$p" > "$c/plant.txt" 2>&1 || { cat "$c/plant.txt"; fail "plant $p"; continue; }
    ( cd "$c" && lake build Gen ) > "$c/build.txt" 2>&1 || { tail -5 "$c/build.txt"; fail "plant $p: the planted package does not build"; continue; }
    ( cd "$c" && lake env lean -M 3500 Check.lean ) > "$c/run.txt" 2>&1
    got="$(sed 's/^info: [^ ]*:[0-9]*:[0-9]*: //' "$c/run.txt" | grep -v '^$')"
    if [ -n "$got" ] && [ "$got" != "$want" ]; then ok "power: plant $p changes $(diff <(echo "$want") <(echo "$got") | grep -c '^>') of $(echo "$want" | wc -l) answers"
    else tail -5 "$c/run.txt"; fail "power: plant $p, the answers are unchanged (or none)"; fi
  done
else fail "no built package of edges (check 3)"; fi

if [ "$fails" = 0 ]; then echo "M5-T1c review fixtures: all ok"; exit 0; fi
echo "M5-T1c review fixtures: $fails FAILED" >&2
exit 1
