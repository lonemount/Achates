#!/usr/bin/env bash
# M12-T7a rounds 1 and 2 (docs/reviews/M12-T7a.md): the statement's whole claim.
# The property: a theorem Sem.tv that builds says something about the method: the function has a value on every entry the
# JVM can reach inside A, the words are assumptions.md section 4's, and the semantics accepts section 1's values.
#
#   run.sh [<repo root>]          the gate's part (about 30 CPU s): F1 on the lifter's own document, its controls, the JVM's
#                                 outcome, the checker against Sem.shapeOk on 14 corner classes (round 2), and the words
#                                 differential on a sample of 40 golden packages
#   run.sh --deep [<repo root>]   also every instance of F1 and the controls on two more documents (31 plants: round 1's 19
#                                 and round 2's 12 on the repaired arm and the tag checks), the five theorems of src/q,
#                                 the words differential and the class scan over every golden package, and F2: the
#                                 theorems of the largest golden document (about 10 min of wall)
#
# Needs bin/achates (built), javac and java of the pinned JDK, and the checkout's lean/.lake (AchatesProof built).
# No timed assertion. Every judged line is `PASS: ...` or `FAIL ...`; lines starting `evidence:` are printed, not judged.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
"$root/bin/achates" --version > /dev/null || { echo "M12-T7a review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7a-review.XXXXXX")"
echo "M12-T7a review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }

# package <name> <entry>...: javac, extract, check, lean for src/<name>; the package is $work/<name>/pkg
package() {
  local name="$1"; shift
  local d="$work/$name" entries=() e
  mkdir -p "$d/classes"
  for e in "$@"; do entries+=("--entry=$e"); done
  # `also`: one more source directory of the set (src/u is its own other/Unknown.java beside src/x's package w)
  javac -d "$d/classes" $(find "$here/src/$name" ${also:+"$here/src/$also"} -name '*.java' | LC_ALL=C sort) > "$d/javac.log" 2>&1 \
    && "$root/bin/achates" extract --closure --compiler=javac --classpath="$d/classes" --out="$d/ir.json" "${entries[@]}" > "$d/extract.log" 2>&1 \
    && "$root/bin/achates" check --out="$d/manifest.json" "$d/ir.json" > "$d/check.log" 2>&1 \
    && "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$d/manifest.json" --out "$d/pkg" "$d/ir.json" > "$d/lean.log" 2>&1
}

# ---- the documents: the lifter's for an abstract class, and its twin with the class final ----
get='a.M#get(La/Abs;)I'
if package real "$get" && package twin "$get"; then pass "the tools write both documents and packages (src/real, src/twin)"
else fail tools "javac, extract, check or lean failed: see $work/real and $work/twin"; echo "M12-T7a review: $fails failure(s)"; exit 1; fi

# the checker refuses the real method today (ownership section 3: an abstract class is open), and accepts the twin
python3 - "$work" "$get" <<'PY' && pass "the checker refuses $get with UNSUPPORTED_TYPE:La/Abs; and accepts the twin; the documents differ by the kind of a.Abs only" || fail documents "see the lines above"
import json, sys
work, get = sys.argv[1], sys.argv[2]
real, twin = (json.load(open(f'{work}/{k}/ir.json', encoding='utf-8')) for k in ('real', 'twin'))
mr, mt = (json.load(open(f'{work}/{k}/manifest.json', encoding='utf-8')) for k in ('real', 'twin'))
bad = []
entry = {e['id']: e for e in mr['methods']}[get]
if entry.get('reasons') != [{'code': 'UNSUPPORTED_TYPE', 'detail': 'La/Abs;'}]: bad.append(f'real manifest: {entry}')
entry = {e['id']: e for e in mt['methods']}[get]
if entry.get('reasons') or entry.get('assumes') != ['nonnull(p0)', 'unshared(p0)', 'clinit_ok', 'no_stack_overflow', 'no_oom']: bad.append(f'twin manifest: {entry}')
if [c['name'] for c in real['classes']] != ['a.Abs'] or real['classes'][0]['kind'] != 'abstract': bad.append(f"real classes: {real['classes']}")
real['classes'][0]['kind'] = 'final'
if real != twin: bad.append('the documents differ in more than the kind of a.Abs')
for b in bad: print('  ' + b)
sys.exit(1 if bad else 0)
PY

# the JVM's outcome on the argument it can pass: an object of a subclass
out="$(java -cp "$work/real/classes" a.Run 2>&1)"
if [ "$out" = 'get(new D(5, 7)) = 5' ]; then pass "the JVM returns 5 for get(new D(5, 7))"; else fail jvm "$out"; fi

# ---- round 2: the repaired arm against the checker, on the lifter's own document of 14 corner classes (src/q) ----
# A class is an exact-class type to Sem.shapeOk exactly when the checker takes it as a plain class or a variant, and a
# node exactly when the checker takes it as a node; tools/classes.py has the table the texts give.
q_entries=()
for m in 'fin(Lq/Fin;)I' 'rec(Lq/Rec;)I' 'leaf(Lq/Leaf;)I' 't(Lq/T;)I' 't1(Lq/T1;)I' 's(Lq/S;)I' 's1(Lq/S1;)I' 'r(Lq/R;)I' \
         'a(Lq/A;)I' 'b(Lq/B;)I' 'base(Lq/Base;)I' 'finalD(Lq/FinalD;)I' 'abs0(Lq/Abs0;)I' 'i(Lq/I;)I'; do q_entries+=("q.M#$m"); done
if package q "${q_entries[@]}" && python3 "$here/tools/classes.py" write "$work/q"; then
  bash "$root/scripts/lake.sh" --root "$root" env lean "$work/q/Classes.lean" > "$work/q/Classes.out" 2>&1
  if python3 "$here/tools/classes.py" judge "$work/q"; then
    pass "the checker and Sem.shapeOk agree with the texts on the 14 classes of src/q: 4 exact-class types, 1 node, 9 that are no type"
  else fail classes "see the lines above ($work/q/Classes.out, $work/q/manifest.json)"; fi
else fail tools-q "javac, extract, check or lean failed: see $work/q"; fi

# ---- F1 and the controls ----
mode=gate; [ "$deep" = 1 ] && mode=deep
if [ "$deep" = 1 ]; then
  # src/x and src/u (since C2-T1n; tools/plants.py's header): src/w's document with the classes that the plants put below or
  # above another class, each named by a method of its own; in src/u one of them is below a library class
  x_entries=()
  for m in 'onlyFinal(Lw/Fin;)I' 'viaField(Lw/H;)I' 'variantOnly(Lw/V1;)I' 'nodeParam(Lw/N;)I' 'leafParam(Lw/Leaf;)I' \
           'sinkBase(Lw/Base;)I' 'sinkSub(Lw/Sub;)I' 'sinkV3(Lw/V3;)I' 'sinkUnknown(Lother/Unknown;)I'; do x_entries+=("w.M#$m"); done
  if package w 'w.M#onlyFinal(Lw/Fin;)I' 'w.M#viaField(Lw/H;)I' 'w.M#variantOnly(Lw/V1;)I' 'w.M#nodeParam(Lw/N;)I' \
     && package c 'c.K#<init>(I)V' 'c.K#get()I' 'c.K#bump()V' \
     && package x "${x_entries[@]}" && grep -q ': 9 method(s), 9 accepted, 0 rejected' "$work/x/check.log" \
     && { also=x/w package u "${x_entries[@]}"; grep -q ': 9 method(s), 8 accepted, 1 rejected' "$work/u/check.log"; } \
     && grep -q '^not emitted w.M#sinkUnknown(Lother/Unknown;)I: \[UNSUPPORTED_TYPE\]$' "$work/u/lean.log"; then
    pass "the tools write the deep documents (src/w, src/c; src/x, nine methods accepted; src/u, the method of the class below a library class refused, eight accepted)"
  else fail tools-deep "javac, extract, check or lean failed, or src/x or src/u is not accepted as expected: see $work/w, $work/c, $work/x and $work/u"; mode=gate; fi
fi
python3 "$here/tools/plants.py" "$root" "$work" "$mode" > "$work/plants.txt" 2>&1; rc=$?
grep -E '^(PASS|FAIL|plant package)' "$work/plants.txt"
fails=$((fails + $(grep -c '^FAIL' "$work/plants.txt")))
[ "$rc" = 0 ] || grep -q '^FAIL' "$work/plants.txt" || fail plants "plants.py ended with $rc: $(tail -2 "$work/plants.txt" | tr '\n' ' ')"

# evidence for F1 while its plant builds: what the semantics and the function do on the JVM's entry (printed, not judged)
plant="$work/F1-real-document"
if [ -f "$plant/.lake/build/lib/lean/Tv.olean" ]; then
  bash "$root/scripts/lake.sh" --root "$root" -C "$plant" env lean "$here/lean/Witness.lean" 2>&1 | tr '\n' ' ' | sed 's/evidence:/\nevidence:/g; s/  */ /g'; echo
fi

# ---- the words: Sem.expectedWords against the emitter's lists (the checker's manifests) on golden packages ----
sel=sample; [ "$deep" = 1 ] && sel=all
n="$(python3 "$here/tools/words.py" "$root" "$work/words" "$sel")" || { fail words "words.py failed"; n=0; }
ls "$work/words"/B*.lean 2>/dev/null | xargs -r -P "${JOBS:-2}" -I{} sh -c 'bash "$0/scripts/lake.sh" --root "$0" env lean "$1" > "$1.out" 2>&1 || echo "$1" >> "$2/words/failed"' "$root" {} "$work"
done_n="$(cat "$work/words"/*.out 2>/dev/null | grep -c '^DONE ')"
bad_n="$(cat "$work/words"/*.out 2>/dev/null | grep -c '^MISMATCH \|^BADCLASS ')"
entries="$(cat "$work/words"/*.out 2>/dev/null | awk '/^DONE /{s+=$3} END {print s+0}')"
if [ -e "$work/words/failed" ]; then fail words "a batch did not evaluate: $(head -2 "$work/words/failed" | tr '\n' ' ')"
elif [ "$n" -gt 0 ] && [ "$done_n" = "$n" ] && [ "$bad_n" = 0 ]; then
  pass "Sem.expectedWords equals the emitted words of every accepted method ($entries entries of $n golden packages, $sel), and every achates_class of them is a plain class or a variant"
else fail words "$done_n of $n packages evaluated, $bad_n MISMATCH/BADCLASS line(s): $(cat "$work/words"/*.out | grep '^MISMATCH \|^BADCLASS ' | head -3 | cut -c1-300 | tr '\n' ' ')"; fi

# ---- round 2 (deep): the five theorems of src/q's accepted methods build (a final class, a record, a leaf class, a
#      node and a variant: what the repaired arm must keep) ----
if [ "$deep" = 1 ] && [ -d "$work/q/pkg" ]; then
  if bash "$root/scripts/lake.sh" --root "$root" -C "$work/q/pkg" build Types Consts Funs Ir Tv > "$work/q/build.log" 2>&1 \
     && [ "$(grep -c '^theorem ' "$work/q/pkg/Tv.lean")" = 5 ]; then
    pass "C-base-q: the 5 theorems of src/q's accepted methods build"
    # what they rest on: the three standard axioms only (the table and the shared certificates add none)
    bash "$root/scripts/lake.sh" --root "$root" -C "$work/q/pkg" env lean "$here/lean/Axioms.lean" > "$work/q/axioms.out" 2>&1
    lines="$(grep -c "^'q\.M\.[a-z0-9]*\.tv' depends on axioms: \[" "$work/q/axioms.out")"
    other="$(grep -o '\[.*\]' "$work/q/axioms.out" | tr -d '[]' | tr ',' '\n' | sed 's/^ *//; s/ *$//' | grep -v -x -e propext -e Classical.choice -e Quot.sound | LC_ALL=C sort -u | tr '\n' ' ')"
    if [ "$lines" = 5 ] && [ "$(wc -l < "$work/q/axioms.out")" = 5 ] && [ -z "$other" ]; then
      pass "the 5 theorems of src/q rest on propext, Classical.choice and Quot.sound alone"
    else fail axioms-q "$lines of 5 axiom lines; other axioms: ${other:-none} ($work/q/axioms.out)"; fi
  else fail C-base-q "the package of src/q does not build with 5 theorems ($work/q/build.log)"; fi
fi

# ---- F2 (deep): the largest golden document (75 class records, 22 nodes), whose 52 theorems build on main ----
if [ "$deep" = 1 ]; then
  gold=kotlinc/review/M6-T4e/Round4e; d="$work/round4e"; mkdir -p "$d"
  if "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$root/tests/fixtures/expected/manifest/$gold.manifest.json" \
       --out "$d/pkg" "$root/tests/fixtures/expected/ir/$gold.ir.json" > "$d/lean.log" 2>&1; then
    bash "$root/scripts/lake.sh" --root "$root" -C "$d/pkg" build Types Consts Funs Ir Tv > "$d/build.log" 2>&1; rc=$?
    all="$(grep -c '^theorem ' "$d/pkg/Tv.lean")"
    bad="$(grep -c '^error: Tv\.lean:' "$d/build.log")"
    beats="$(grep -c '^error: Tv\.lean:.*maximum number of heartbeats' "$d/build.log")"
    if [ "$rc" = 0 ]; then pass "F2-Round4e: the $all theorems of $gold build at the default heartbeats"
    else fail F2-Round4e "$bad of the $all theorems of $gold do not build, $beats of them at the default heartbeats' limit ($d/build.log)"; fi
  else fail F2-Round4e "achates lean failed on the golden: $(tail -1 "$d/lean.log")"; fi
fi

echo "M12-T7a review: $fails failure(s)"
[ "$fails" = 0 ]
