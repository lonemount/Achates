#!/usr/bin/env bash
# Reviewer fixtures for M12-T10b (frontend/lift EarlyStores and its step-4 hook in Lifter; frontend/ir's CTOR_EARLY_STORE
# rows; docs/ir-spec.md L33 "Early stores (M12)", section 7's step-4 row, V-RSN-3; docs/notes/m12-t1.md sections 14 and 15 as
# M12-T1's step 0 approved them). Usage, from anywhere:
#   tests/fixtures/review/M12-T10b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs java, javac (the pinned JDK 21),
# python3 and the installed CLI (bin/achates; ASM from its lib). Not a timed set: no check has a wall-clock limit.
#
# The property: for every object class C of a run, every constructor of C in the run is refused with one CTOR_EARLY_STORE:<id>
# (detail required, at absent, V-RSN-2's order) for each constructor of C in its class file, lifted or not, refused or not,
# reachable or not, whose code holds both a putfield naming C and a field of array or class type and an invokespecial of
# C.<init>; and no constructor the rule's words do not reach is refused by it. So no accepted constructor is entered by the JVM
# with a field of array or class type already set (JVMS 4.10.1.9), and callers of the refused ones leave M* by the closure.
#
# 1. tools/Gen.java (ASM) writes the classes of rv/ and javac 21 compiles tools/p/*.java; tools/Witness.java loads every class
#    under -Xverify:all (each is a real JVM program) and prints the values the early stores give (BoxUse.len(3) = 3 and
#    Jsr49(new int[4]).a.length = 4, where a model of the delegated constructor that starts from the default object gives 1 and 0).
# 2. bin/achates extract --closure (assembler on rv/, javac on p/) and bin/achates check; tools/judge.py holds every method of
#    each run to expected/verdicts.json (written by tools/expect.py from L33's words, not from the tool): the CTOR_EARLY_STORE
#    details and their order, no at or line, the closure's UNKNOWN_EXTERNAL on the callers, the controls lifted, and the
#    manifest REJECTED with the same reasons.
# 3. bin/achates validate-ir: both documents valid; p.Self#<init>(II)V's reason with an at (V-RSN-4), without detail (V-RSN-3),
#    with an empty detail or a U+0085 in it (V-RSN-1) invalid (tools/mutate.py).
# 4. planted: the judge fails on the assembler document without its CTOR_EARLY_STORE reasons and on rv.Names#<init>()V's
#    reasons in UTF-16 order (the set is not vacuous).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M12-T10b review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$achates" --version > /dev/null 2>&1 || { echo "M12-T10b review: FAIL no install lib $lib" >&2; exit 1; }
asm="$(ls "$lib"/asm-[0-9]*.jar 2>/dev/null | head -1)"
[ -n "$asm" ] || { echo "M12-T10b review: FAIL no asm jar in $lib" >&2; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
export PYTHONDONTWRITEBYTECODE=1
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }
jvm=(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn)

echo "== 1. the classes, and the pinned JVM on them"
mkdir -p "$tmp/gen" "$tmp/asm" "$tmp/javac"
if ! "${jc[@]}" -cp "$asm" -d "$tmp/gen" "$here/tools/Gen.java" "$here/tools/Witness.java" > "$tmp/gen.txt" 2>&1 \
   || ! "${jvm[@]}" -cp "$asm:$tmp/gen" Gen "$tmp/asm" >> "$tmp/gen.txt" 2>&1; then
  echo "M12-T10b review: FAIL tools/Gen.java:" >&2; sed -n '1,20p' "$tmp/gen.txt" >&2; exit 1
fi
if ! "${jc[@]}" --release 21 -d "$tmp/javac" "$here"/tools/p/*.java > "$tmp/javac.txt" 2>&1; then
  echo "M12-T10b review: FAIL javac tools/p:" >&2; sed -n '1,20p' "$tmp/javac.txt" >&2; exit 1
fi
"${jvm[@]}" -Xverify:all -cp "$tmp/gen" Witness "$tmp/asm" "$tmp/javac" > "$tmp/witness.txt" 2>&1
n="$(grep -c '^verified ' "$tmp/witness.txt")"
if [ "$n" = 23 ]; then ok "every class verifies on the pinned JVM ($n)"; else fail "verified $n classes of 23:"; sed -n '1,30p' "$tmp/witness.txt"; fi
for line in 'BoxUse.len(3) = 3' 'Jsr49(new int[4]).a.length = 4' 'Pair(x).a == Pair(x).b: true' 'rv.A52(new int[2]).a.length = 2' \
            'rv.A49(new int[2]).a.length = 2' 'B52(b).r == b: true' 'Self.len(5) = 5'; do
  if grep -qxF "$line" "$tmp/witness.txt"; then ok "JVM: $line"; else fail "JVM: no line '$line'"; fi
done

echo "== 2. extract --closure and check, judged by L33's words"
asm_entries=('rv.PairUse#mk()I' 'rv.Pair#<init>([I)V' 'rv.BoxUse#len(I)I' 'rv.Box#<init>([I)V' 'rv.A52#<init>([I)V' 'rv.A52#<init>()V'
  'rv.A49#<init>([I)V' 'rv.A49#<init>()V' 'rv.B52#<init>(Lrv/B52;)V' 'rv.B52#<init>()V' 'rv.Out#<init>()V' 'rv.Kinds#<init>()V'
  'rv.Kinds#<init>(J)V' 'rv.Kinds#<init>(Ljava/lang/Runnable;)V' 'rv.Kinds#<init>(Ljava/lang/Object;)V' 'rv.Kinds#<init>([[I)V'
  'rv.Kinds#<init>([Ljava/lang/String;)V' 'rv.Names#<init>()V' 'rv.Dead#<init>()V' 'rv.Dead#<init>([I)V' 'rv.Jsr49#<init>()V'
  'rv.Jsr49#<init>([I)V' 'rv.AfterRef#<init>()V' 'rv.AfterRef#<init>([I)V' 'rv.Scalar#<init>(I)V' 'rv.Cap#<init>(Lrv/Scalar;)V'
  'rv.Split#<init>()V' 'rv.Other#<init>(I)V' 'rv.After#<init>(I)V' 'rv.Factory#make()Lrv/Factory;')
javac_entries=('p.Self#len(I)I' 'p.Self#<init>(I)V' 'p.Chain#len(I)I' 'p.Outer$In#<init>(Lp/Outer;)V')
run() {   # run <compiler> <class dir> <entries...>
  local c="$1" cp="$2"; shift 2
  local args=() e
  for e in "$@"; do args+=("--entry=$e"); done
  if "$achates" extract --closure --compiler="$c" --classpath="$cp" --out="$tmp/$c.json" "${args[@]}" > "$tmp/$c.x" 2>&1 \
     && "$achates" check --out="$tmp/$c.man.json" "$tmp/$c.json" > "$tmp/$c.c" 2>&1; then
    if python3 -I "$here/tools/judge.py" "$here/expected/verdicts.json" "$c" "$tmp/$c.json" "$tmp/$c.man.json" > "$tmp/$c.j" 2>&1; then
      ok "$(tail -1 "$tmp/$c.j" | sed 's/^ *//')"
    else fail "$c:"; cat "$tmp/$c.j"; fi
  else fail "$c extract/check:"; cat "$tmp/$c.x" "$tmp/$c.c" 2>/dev/null | sed -n '1,20p'; fi
}
run assembler "$tmp/asm" "${asm_entries[@]}"
run javac "$tmp/javac" "${javac_entries[@]}"

echo "== 3. validate-ir on the documents and on the reason's mutations"
if [ -f "$tmp/javac.json" ] && [ -f "$tmp/assembler.json" ]; then
  for d in javac assembler; do
    if "$achates" validate-ir "$tmp/$d.json" > "$tmp/v-$d.txt" 2>&1; then ok "validate-ir $d: valid"; else fail "validate-ir $d:"; sed -n '1,10p' "$tmp/v-$d.txt"; fi
  done
  mkdir -p "$tmp/mut"
  if python3 -I "$here/tools/mutate.py" "$tmp/javac.json" "$tmp/assembler.json" "$tmp/mut" > "$tmp/mut.txt" 2>&1; then
    for v in at:V-RSN-4 nodetail:V-RSN-3 empty:V-RSN-1 ctrl:V-RSN-1; do
      f="${v%%:*}"; rule="${v#*:}"
      "$achates" validate-ir "$tmp/mut/v-$f.json" > "$tmp/mut/v-$f.txt" 2>&1; rc=$?
      if [ "$rc" = 1 ] && grep -qF ": $rule p.Self#<init>(II)V " "$tmp/mut/v-$f.txt"; then ok "validate-ir v-$f: $rule"
      else fail "validate-ir v-$f: exit $rc, expected 1 with $rule:"; sed -n '1,5p' "$tmp/mut/v-$f.txt"; fi
    done
    echo "== 4. planted: the judge must fail"
    for f in drop swap; do
      if python3 -I "$here/tools/judge.py" "$here/expected/verdicts.json" assembler "$tmp/mut/j-$f.json" "$tmp/assembler.man.json" > "$tmp/mut/j-$f.txt" 2>&1; then
        fail "planted j-$f: the judge passes"
      else ok "planted j-$f: $(tail -1 "$tmp/mut/j-$f.txt" | sed 's/^ *//')"; fi
    done
  else fail "tools/mutate.py:"; sed -n '1,10p' "$tmp/mut.txt"; fi
else fail "no documents to validate (step 2 failed)"; fi

if [ "$fails" -gt 0 ]; then echo "M12-T10b review: $fails FAIL"; exit 1; fi
echo "M12-T10b review: all pass"
