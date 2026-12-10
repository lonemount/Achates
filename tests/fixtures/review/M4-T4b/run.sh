#!/usr/bin/env bash
# Reviewer fixtures for M4-T4b (the emitter and the bridge for objects: frontend/emit, lean/AchatesExec/Bridge; docs/naming.md "Objects,
# calls and exceptions (M4)", PLAN §6.3, docs/ownership.md section 9). Usage, from anywhere:
#   tests/fixtures/review/M4-T4b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java and javac (the pinned JDK 21), python3, lake,
# bin/achates (validate-ir) and the CLI's install (frontend/cli/build/install/achates/lib: the product's emit, own and ir jars), and
# junit-jupiter-api in a Gradle cache (the builder's documents are built by frontend/emit's test classes).
#
# The property: for every document, the five modules the product writes are what docs/naming.md gives for the facts the checker hands the
# emitter (docs/ownership.md section 9), and the package they make computes what the JVM computes for every method the checker accepts.
# Written at the reviewer step before round 1 (plan/M4-tasks.md, M4-T4b), where the second readings of the older sets learned the object forms.
#   1. F1 (finding): the product against review/M4-T4a's approved pins (the second reading with the set's stand-in checker), byte for
#      byte. M4-T4a's verdict holds M4-T4b's emitter to them "unless the text changes first", and recorded F6 (the dropped reference-result
#      call is numbered) for M4-T2b's checker. A document with a leaf class that the checker takes as open is judged against Reemit4 over
#      the checker's facts until M4-T16d (All, LeafKind).
#   2. the documents of M4: the product's five modules against review/M4-T4a's Reemit4 over the checker's facts (review/M3-T4a's
#      CheckerFacts: the product checker's type classes, manifest and resolution), byte for byte, on the spec's six M4 examples, the
#      builder's documents of this branch (BuilderDocs: frontend/emit's ObjectPathsRunTest, NodesOfM4Test), review/M4-T4a's 17 documents,
#      the M4-T2b probes, the M4-T3a fixtures and random documents of the M4-T3a author's generator (30; --deep 300);
#   3. power of check 2: two other readings of sentences its documents reach change the bytes (-Dalt=copyValueFirst, wbDirect);
#   4. F2 (finding): java/k's constructors write a field of another parameter (the manifest lists it in `writes` and `updated`) and their
#      callers read it after the construction; the product's package (review/M2-T3b's Emit `objects`: built, each method's entry called
#      with the input line) must answer as the JVM does (tools/CtorWritesJvm.java) for every method the checker accepts. A method the
#      checker rejects claims nothing and is not asked.
# Round 1 (2026-10-07), after the builder's fixes of F1 and F2:
#   5. java/k2 (tools/ctorwrites2.py, the IR by hand): constructors that write two declared parameters, arguments at paths (a field, an
#      element, two below one root), `this(…)` with permuted arguments, a loop, a join, a `return` inside a loop, an outlined body, a
#      dropped construction; the manifest's writes pinned (expected/k2-writes.txt), the IR's heap semantics (tools/objlines.py: the M4-T3a
#      prototype's HeapVM) equal to the JVM (tools/JvmLines.java) on every input both run, and the product's package equal to the JVM;
#   6. the Lean bridge's object reader and writer (Bridge.decodeInput/decodeOutcome, encodeInput/encodeOutcome over Ty.obj schemas) against
#      review/M4-T15a's codec2.py (the text's reading of value-format 2, 5, 9) on ten fixed probes and random tables and lines (20 tables;
#      --deep 300), and three other readings of the text told apart from the bridge (tools/bridgecases.py);
#   7. random documents of the M4-T3a author's generator: every accepted method's bridge lines (six inputs each) equal the IR's heap
#      semantics (2 documents; --deep 40).
# Every JVM runs one at a time with -XX:ActiveProcessorCount=1 (decision "M2-plan2" item 5).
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
  command -v "$t" > /dev/null || { echo "M4-T4b review: FAIL $t is not on PATH" >&2; exit 1; }
done
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M4-T4b review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
gen="$root/frontend/emit/src/test/java/achates/emit"
cp=""; for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
jc=(-J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS   # bin/achates (validate-ir, check) too
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
junit=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -z "$junit" ] && junit="$(find "$c/modules-2/files-2.1/org.junit.jupiter/junit-jupiter-api" -name "junit-jupiter-api-$(version junit).jar" 2>/dev/null | head -1)"
done
[ -n "$junit" ] || { echo "M4-T4b review: FAIL junit-jupiter-api $(version junit) is in no Gradle cache" >&2; exit 1; }
r="$here/.."
# review/M3-T4a's driver (Flow, CheckerFacts) with the second readings, review/M2-T3b's Emit, and the builder's test classes for BuilderDocs
javac "${jc[@]}" -nowarn -proc:none -cp "$cp:$junit" -sourcepath "$root/frontend/emit/src/test/java" -d "$tmp/tools" \
  "$r"/M2-T1a/tools/*.java "$r"/M2-T1d/tools/Gen.java "$r"/M1-S1/tools/Reemit.java "$r"/M2-T6a/tools/Reemit2.java "$r"/M4-T4a/tools/Reemit4.java \
  "$r"/M1-S1/tools/m4/ObjectsBlocks.java "$r"/M3-T4a/tools/Reemit3.java "$r"/M3-T4a/tools/Flow.java "$r"/M3-T4a/tools/CheckerFacts.java \
  "$r"/M3-T4a/tools/BuilderDocs.java "$gen/ObjectPathsRunTest.java" "$gen/NodesOfM4Test.java" "$r"/M2-T3b/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T4b review: FAIL the tools do not compile:" >&2; tail -20 "$tmp/javac.txt" >&2; exit 1; }

nrand=30; [ "$deep" = 1 ] && nrand=300
od="$tmp/objdocs"
python3 "$r/M3-T4a/tools/objdocs.py" "$od" spec probes t3a random "$nrand" > "$tmp/objdocs.txt" 2>&1 || { cat "$tmp/objdocs.txt"; fail "review/M3-T4a/tools/objdocs.py"; }
mkdir -p "$tmp/objout" "$tmp/alt1" "$tmp/alt2"
java "${jvm[@]}" -Xss256m -cp "$cp:$tmp/tools:$junit" Flow multi \
  -- "$tmp/builder.txt" builder "$od/builder" \
  -- "$tmp/pins.txt" pins "$reserved" "$r/M4-T4a" \
  -- "$tmp/objects.txt" objects "$reserved" "$tmp/objout" "$od/spec" "$od/builder" "$r/M4-T4a/documents" "$od/probes" "$od/t3a" "$od/random" \
  -- "$tmp/alt1.txt" -Dalt=copyValueFirst objects "$reserved" "$tmp/alt1" "$r/M4-T4a/documents/CopyOrder.ir.json" \
  -- "$tmp/alt2.txt" -Dalt=wbDirect objects "$reserved" "$tmp/alt2" "$od/spec/m4-objects.ir.json" > "$tmp/multi.txt" 2>&1 || { tail -20 "$tmp/multi.txt"; fail "Flow multi"; }

echo "== 1. F1: the product against review/M4-T4a's approved pins"
grep -v '^exit ' "$tmp/pins.txt" | grep -v '^pins same' | head -14
# every document of review/M4-T4a (17), the two with a leaf class among them, counted as the same whether judged against the pin or (until
# M4-T16d) against Reemit4 over the checker's facts; the reviewer step's `16 ... 2 | 18 ... 0` miscounted them (round 1, the builder's note)
npins="$(find "$r/M4-T4a/documents" -name '*.ir.json' | wc -l)"
if grep -qxE "pins same $npins, differ 0, until M4-T16d (2|0)" "$tmp/pins.txt" && grep -qx 'exit 0' "$tmp/pins.txt"; then ok "$(grep '^pins same' "$tmp/pins.txt")"
else fail "F1: wanted every document of review/M4-T4a equal to its pin (All and LeafKind against the checker's facts until M4-T16d); got '$(grep '^pins same' "$tmp/pins.txt")'"; fi

echo "== 2. the documents of M4: the product against Reemit4 over the checker's facts, byte for byte"
grep -qx 'builder documents: 4' "$tmp/builder.txt" && ok "the builder's documents (BuilderDocs: frontend/emit's ObjectPathsRunTest and NodesOfM4Test): 4" || { cat "$tmp/builder.txt" | tail -5; fail "BuilderDocs"; }
grep -E '^(DIFF|EXC) ' "$tmp/objects.txt" | head -12
# at least the documents of this branch's base (the probes and the generator's documents can grow with main): 187 in the gate, 436 with --deep
least=187; [ "$deep" = 1 ] && least=436
summary="$(grep '^objects same' "$tmp/objects.txt")"
if [[ "$summary" =~ ^objects\ same\ ([0-9]+),\ differ\ 0,\ invalid\ ([0-9]+),\ product\ refused\ 2$ ]] && [ "${BASH_REMATCH[1]}" -ge "$least" ] && grep -qx 'exit 0' "$tmp/objects.txt"; then
  ok "6 examples, 4 of the builder, 17 of review/M4-T4a, the M4-T2b probes, 13 M4-T3a fixtures, $nrand random, the generator's invalid ones left out ($summary)"
else fail "the documents of M4: wanted at least $least the same, none different, 2 refused; got '$summary'"; fi
grep -qx 'product refused: j02_two_rounds_over_the_limit_noproto n03_value_constructor_on_a_parameter_rests_on_L33_nomodel' "$tmp/objects.txt" \
  && ok "the two documents the product refuses are M4-T2b's limit probe (no manifest) and its pinned CRASH of the checker (N3 of that review)" \
  || fail "the documents the product refuses: $(grep '^product refused' "$tmp/objects.txt")"

echo "== 3. power of check 2: other readings of sentences its documents reach change the bytes"
differs() { if grep -qE "^objects same [0-9]+, differ [1-9]" "$2" && grep -qx 'exit 1' "$2"; then ok "$1 ($(grep '^objects same' "$2"))"; else fail "$1: wanted a difference, got '$(grep '^objects same' "$2")'"; fi; }
differs "-Dalt=copyValueFirst (a copy's value read before the slot's path) on CopyOrder" "$tmp/alt1.txt"
differs "-Dalt=wbDirect (the builder's hand form of a write-back) on m4-objects" "$tmp/alt2.txt"

echo "== 4. F2: a constructor that writes another parameter, and its callers, against the JVM"
f2="$tmp/f2"
mkdir -p "$f2"
python3 "$here/tools/ctorwrites.py" "$f2/CtorWrites.ir.json" && "$root/bin/achates" validate-ir "$f2/CtorWrites.ir.json" > "$f2/validate.txt" 2>&1 || { cat "$f2/validate.txt"; fail "F2: the document is not valid"; }
if javac "${jc[@]}" -nowarn -g --release 21 -d "$f2/jc" "$here"/java/k/*.java "$here/tools/CtorWritesJvm.java" > "$f2/javac.txt" 2>&1; then
  java "${jvm[@]}" -cp "$f2/jc" CtorWritesJvm > "$f2/bridge.tsv"
  : > "$f2/values.txt"; printf 'import Funs\n' > "$f2/Check.lean"
  ( cd "$root" && java "${jvm[@]}" -Dobjects.rejected=allowed -cp "$cp:$tmp/tools" Emit objects fixpoint "$f2/out" "$f2/CtorWrites.ir.json" "$f2/Check.lean" "$f2/values.txt" "$f2/bridge.tsv" ) > "$f2/emit.txt" 2>&1
  grep -v '^ok   ' "$f2/emit.txt" | head -12
  if grep -q '^1 ok, 0 failed' "$f2/emit.txt"; then ok "F2: $(grep '^ok   ' "$f2/emit.txt" | sed 's/^ok   //')"
  else fail "F2: the methods the checker accepts answer otherwise than the JVM (the constructor's write of w is lost; its callers read the old w.n)"; fi
else cat "$f2/javac.txt"; fail "F2: javac of java/k"; fi

# ---- round 1 (2026-10-07): the builder's fixes and the bridge, against the JVM, the IR's heap semantics and the text's value format
heapcols() { python3 - "$1" "$2" <<'PY'
import sys
# the rows of both files that have the same method and input: their outcomes must be equal (the hand-written IR against javac's program)
a = {tuple(l.split('\t')[:2]): l.rstrip('\n').split('\t')[2] for l in open(sys.argv[1]) if l.strip()}
b = {tuple(l.split('\t')[:2]): l.rstrip('\n').split('\t')[2] for l in open(sys.argv[2]) if l.strip()}
both = [k for k in a if k in b]
bad = [k for k in both if a[k] != b[k]]
for k in bad[:4]: print('   %s %s\n     heap %s\n     jvm  %s' % (k[0], k[1], a[k], b[k]))
print('agree %d, differ %d' % (len(both) - len(bad), len(bad)))
PY
}
echo "== 5. the constructors' written parameters in more shapes (java/k2), against the JVM and the IR's heap semantics"
k2="$tmp/k2"; mkdir -p "$k2"
nk2=12; [ "$deep" = 1 ] && nk2=60
if python3 "$here/tools/ctorwrites2.py" "$k2/k2.ir.json" && "$root/bin/achates" validate-ir "$k2/k2.ir.json" > "$k2/validate.txt" 2>&1 \
   && "$root/bin/achates" check --out "$k2/m.json" "$k2/k2.ir.json" > "$k2/check.txt" 2>&1; then
  python3 -c "import json,sys; [print(e['id'], e['status'], 'writes=[%s]' % ','.join(e.get('writes', []))) for e in json.load(open(sys.argv[1]))['methods']]" "$k2/m.json" > "$k2/writes.txt"
  if cmp -s "$k2/writes.txt" "$here/expected/k2-writes.txt"; then ok "the checker accepts the 15 methods of java/k2 with the writes of docs/ownership.md section 8 (expected/k2-writes.txt)"
  else diff "$here/expected/k2-writes.txt" "$k2/writes.txt" | head -8; fail "java/k2's manifest is not expected/k2-writes.txt"; fi
  python3 "$here/tools/objlines.py" cases "$k2/k2.ir.json" "$k2/m.json" "$nk2" r1 > "$k2/cases.tsv"
  python3 "$here/tools/objlines.py" heap "$k2/k2.ir.json" "$k2/m.json" "$nk2" r1 > "$k2/heap.tsv" 2> "$k2/heap.err"
  # an input the heap interpreter does not finish (an edge int as a loop's bound) is no row; a method it cannot run (an outlined block) keeps all
  awk -F'\t' 'NR==FNR{ok[$1"\t"$2]=1; had[$1]=1; next} (($1"\t"$2) in ok) || !($1 in had)' "$k2/heap.tsv" "$k2/cases.tsv" > "$k2/asked.tsv"
  if javac "${jc[@]}" -nowarn -g --release 21 -d "$k2/jc" "$here"/java/k2/*.java "$here/tools/JvmLines.java" > "$k2/javac.txt" 2>&1; then
    java "${jvm[@]}" -cp "$k2/jc" JvmLines "$k2/asked.tsv" > "$k2/jvm.tsv"
    agree="$(heapcols "$k2/heap.tsv" "$k2/jvm.tsv")"
    if [[ "$(tail -1 <<< "$agree")" =~ ^agree\ ([0-9]+),\ differ\ 0$ ]] && [ "${BASH_REMATCH[1]}" -ge 100 ]; then ok "the IR of java/k2 is javac's program: heap and JVM $(tail -1 <<< "$agree") of $(wc -l < "$k2/jvm.tsv") rows"
    else echo "$agree"; fail "java/k2: the heap interpreter and the JVM differ (the hand-written IR is not the program)"; fi
    : > "$k2/values.txt"; printf 'import Funs\n' > "$k2/Check.lean"
    ( cd "$root" && java "${jvm[@]}" -cp "$cp:$tmp/tools" Emit objects fixpoint "$k2/out" "$k2/k2.ir.json" "$k2/Check.lean" "$k2/values.txt" "$k2/jvm.tsv" ) > "$k2/emit.txt" 2>&1
    grep -v '^ok   ' "$k2/emit.txt" | grep -v '^1 ok' | head -12
    if grep -q '^1 ok, 0 failed' "$k2/emit.txt"; then ok "java/k2: $(grep '^ok   ' "$k2/emit.txt" | sed 's/^ok   //')"
    else fail "java/k2: the model of an accepted method answers otherwise than the JVM"; fi
  else cat "$k2/javac.txt"; fail "java/k2: javac"; fi
else cat "$k2/validate.txt" "$k2/check.txt" 2>/dev/null | head; fail "java/k2: the document is not valid or has no manifest"; fi

echo "== 6. the Lean bridge's object reader and writer against the text's reading of docs/value-format.md (review/M4-T15a's codec2.py)"
bc="$tmp/bc"; mkdir -p "$bc"
nt=20; [ "$deep" = 1 ] && nt=300
for a in "" missingFirst lineOrder depth33; do python3 "$here/tools/bridgecases.py" 20261007 "$nt" 30 "$bc/Cases.lean" "$bc/want$a.txt" $a > "$bc/gen$a.txt"; done
if ( cd "$root/lean" && lake env lean -M 3500 "$bc/Cases.lean" ) > "$bc/lean.txt" 2>&1; then
  grep '^case ' "$bc/lean.txt" > "$bc/got.txt"
  nd="$(diff "$bc/got.txt" "$bc/want.txt" | grep -c '^<')"
  if [ "$(wc -l < "$bc/got.txt")" = "$(wc -l < "$bc/want.txt")" ] && [ "$nd" = 0 ]; then ok "every verdict and canonical line equal ($(cat "$bc/gen.txt"); errors, their order, the members' order, the depth bound)"
  else diff "$bc/got.txt" "$bc/want.txt" | head -8; fail "the Lean bridge differs from the text's reading on $nd cases"; fi
  for a in missingFirst lineOrder depth33; do
    n="$(diff "$bc/got.txt" "$bc/want$a.txt" | grep -c '^<')"
    [ "$n" -gt 0 ] && ok "power: the reading '$a' differs from the bridge on $n cases" || fail "power: the reading '$a' is not told apart from the bridge"
  done
else tail -5 "$bc/lean.txt"; fail "the cases' Lean file does not run"; fi

echo "== 7. the generator's random documents: every accepted method's bridge lines against the IR's heap semantics"
n7=2; [ "$deep" = 1 ] && n7=40
rows7=0; docs7=0
for f in $(ls "$od/random"/*.ir.json | head -n "$n7"); do
  s="$(basename "$f" .ir.json)"; w="$tmp/r7/$s"; mkdir -p "$w"
  "$root/bin/achates" check --out "$w/m.json" "$f" > "$w/check.txt" 2>&1 || continue   # the generator's invalid document: check 2 counts it
  python3 "$here/tools/objlines.py" heap "$f" "$w/m.json" 6 r7 > "$w/heap.tsv" 2> "$w/heap.err"
  [ -s "$w/heap.tsv" ] || continue
  : > "$w/values.txt"; printf 'import Funs\n' > "$w/Check.lean"
  ( cd "$root" && java "${jvm[@]}" -Dobjects.rejected=allowed -cp "$cp:$tmp/tools" Emit objects fixpoint "$w/out" "$f" "$w/Check.lean" "$w/values.txt" "$w/heap.tsv" ) > "$w/emit.txt" 2>&1
  if grep -q '^1 ok, 0 failed' "$w/emit.txt"; then docs7=$((docs7 + 1)); rows7=$((rows7 + $(wc -l < "$w/heap.tsv")))
  else grep -v '^ok   ' "$w/emit.txt" | head -10; fail "random document $s: the model of an accepted method answers otherwise than the IR's heap semantics"; fi
done
[ "$docs7" -ge 2 ] && ok "$docs7 random documents, $rows7 bridge lines equal the heap interpreter's" || fail "check 7 ran on fewer than two documents ($docs7)"

if [ "$fails" = 0 ]; then echo "M4-T4b review: all checks pass"; exit 0; fi
echo "M4-T4b review: $fails check(s) FAILED"
exit 1
