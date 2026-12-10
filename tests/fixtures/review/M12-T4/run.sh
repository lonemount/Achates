#!/usr/bin/env bash
# Reviewer fixtures for M12-T4 (frontend/ir IrLeanWriter and IrWriter's projection, frontend/emit's Ir.lean, Tv.lean and
# Main --sem, the Exec.lean receiver adapter, the goldens; M8-T5t's initialization order). Usage, from anywhere:
#   tests/fixtures/review/M12-T4/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake, java, javac, python3, the
# CLI (bin/achates) and its install (frontend/cli/build/install/achates/lib). Not a timed set: no check has a wall-clock
# limit (F3 compares two CPU times of one process kind, not a time with a limit).
#
# The property (docs/notes/m12-t1.md sections 1, 7 and 8; plan/M12-tasks.md, M12-T4): for every document that `achates lean`
# accepts, Ir.lean elaborates to a term whose Sem.Ir.canonical is the IR file's projection (compiler, line and at deleted),
# Ir.sha256 is the digest the manifest's ir_sha256 names, Ir.entries holds the accepted entries with their written positions
# and words, Tv.lean records each accepted method with its kinds, Main --sem serves the same lines as the model, and the
# package builds at a cost that follows the method's size as Funs's does. The IR's classes initialize whole in any order.
#
#   INIT     tools/InitOrder.java: 90 orders of first and second class initialized; every Type alias, op type and i2l
#            validation whole (M8-T5t). Passes on the branch (fails on main: 10 orders).
#   GOLDENS  tools/goldens4.py: every golden package's Ir.sha256 (IR file and manifest), Ir.entries (manifest order,
#            positions, words), Tv.lean (records of the accepted methods only, callee-first over S*, kinds computed from
#            the design's list, coverage by the eligible set over S*, the covered methods' theorems; stage 4 pinned) and,
#            since M12-T5d (decision "M12-T5d, marker helpers"; plan M12-T5d R1 to R3), Ir.helpers: present exactly when
#            S* holds a marker method, one row per such method in document order, positions agreeing with the Funs
#            function's result, words by this set's own reading of assumptions.md section 4; nothing else in Ir.lean's
#            tail, no record, theorem or definition of a marker method in Tv.lean; since round 2's repair (decision items 10
#            to 19; plan R1'), one `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>` line per eligible marker method at its
#            proof-order place (callee_first over records and lines), `<f>` its Funs function, and no other such line;
#            since C2-T1x the kinds hold `call.component` for a method with a function in a `mutual` command above
#            C2-T1n's validation bound (tools/bound4.py: decision "C2-T1ze", item 2's integers and three limits).
#   PLANTS   tools/plants4.py: goldens4.py on a fake root of nine packages: the control passes; 45 plants each refused
#            (R4's five: a helper record and theorem, a `def _root_.Ir.tvMetadata_…`, a row moved into Ir.entries, a
#            row dropped under a covered caller, an activation word no caller lists; positions, Funs result and words
#            plants; R4' (round 2): a line for an accepted method, for an ineligible marker method, a second line, a line
#            after its caller, a line naming another function, a line with no row, a line dropped, a line's trailing text;
#            a stage-5 row, a stage-4 row at 3, a stage-3 header, two record orders).
#   CANON    tools/canon4.py on 14 golden packages: Lean's Sem.Ir.canonical and Ir.sha256 against this set's projection of
#            the golden IR file (the review ran all 2,184; see README).
#   F1       tools/k/KelvinAxiom.java: refused methods named U+212A + "xiom"/"XIOM"; `achates lean` must write the
#            package, and its term must print the projection. FAILS on the branch: "Ir.lean holds a word ...".
#   F2       a golden IR re-indented (valid, not canonical bytes): `achates lean` either refuses it or writes an Ir.sha256
#            equal to the manifest's ir_sha256. FAILS on the branch: Ir.sha256 is the canonical rewrite's digest.
#   F3       tools/long4.py: an 800-statement body (straight; nested in eight ifs): Lean's CPU with the .ilean that
#            `lake build` writes at most 3x the CPU without it, plus 2 s. Round 1's branch FAILED at 1,200 statements
#            (~8 s against ~1 s).
#   F4       tools/long4.py cases 800 and fields 500/2000 (round 2): a switch of 800 one-statement cases must elaborate
#            (the branch's per-body `List.flatten [d]` wrappers reach maxRecDepth where round 1's inline text elaborated);
#            Ir.lean's CPU for a class of 2,000 fields at most 5x that of 500 fields plus 1 s (a list of records in one
#            definition costs quadratic time: 1.3 s against 12.7 s on the branch). Round 2's branch FAILED both
#            (the switch at 1,700 cases).
#   Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the
#   generated test cases are closer to real life code and don't go too extreme which wastes resources"): F3's bodies
#   came from 1,200 statements and F4's switch from 1,700 cases to 800, the most statements of a method within the
#   size envelope; the comparisons are what they were. F4's fields are a document's list, which the rule leaves as it
#   is. README.md, "Sizes", says what each check still holds at 800.
#   SEM      tools/c/Ctors.java built: Main --sem run and the model registry print the same lines for constructors (the
#            receiver adapter), object and written parameters; --sem run --list is --list; --sem print is the projection.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M12-T4 review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M12-T4 review: FAIL no CLI install at $lib" >&2; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }
jvm=(-Xshare:auto -XX:TieredStopAtLevel=1)

if ! bash "$root/scripts/lake.sh" --root "$root" build AchatesExec > "$tmp/build.txt" 2>&1; then
  echo "M12-T4 review: FAIL lake build AchatesExec" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi

# lean_cpu <file> [args...]: CPU seconds (user + system, children) of `lake env lean <file> args` from lean/, or "rc<n>".
lean_cpu() {
  ( cd "$root/lean" && python3 -I - "$root" "$@" <<'EOF'
import resource, subprocess, sys
root, args = sys.argv[1], sys.argv[2:]
r0 = resource.getrusage(resource.RUSAGE_CHILDREN)
p = subprocess.run(["bash", root + "/scripts/lake.sh", "--root", root, "env", "lean"] + args, capture_output=True)
r1 = resource.getrusage(resource.RUSAGE_CHILDREN)
cpu = (r1.ru_utime - r0.ru_utime) + (r1.ru_stime - r0.ru_stime)
print("%.2f" % cpu if p.returncode == 0 and not p.stdout and not p.stderr else "rc%d" % p.returncode)
EOF
  )
}

echo "== INIT: the IR's classes initialize whole in every order (M8-T5t)"
if java "${jvm[@]}" "$here/tools/InitOrder.java" "$lib" > "$tmp/init.txt" 2>&1; then ok "INIT: $(tail -1 "$tmp/init.txt")"
else fail "INIT:"; sed -n '1,12p' "$tmp/init.txt" | sed 's/^/       /'; fi

echo "== GOLDENS: Ir.sha256, Ir.entries and Tv.lean of every golden package"
if python3 -I "$here/tools/goldens4.py" "$root" > "$tmp/goldens.txt" 2>&1; then ok "GOLDENS: $(head -1 "$tmp/goldens.txt")"
else fail "GOLDENS:"; grep -E '^FAIL|^goldens4|Error' "$tmp/goldens.txt" | head -12 | sed 's/^/       /'; fi

echo "== PLANTS: goldens4.py refuses each plant on a fake root (plan M12-T5d R4; the stage, header and order pins)"
if python3 -I "$here/tools/plants4.py" "$root" "$tmp/plants" > "$tmp/plants.txt" 2>&1; then ok "PLANTS: $(tail -1 "$tmp/plants.txt")"
else fail "PLANTS:"; grep -E '^FAIL|^plants4|Error' "$tmp/plants.txt" | head -12 | cut -c1-300 | sed 's/^/       /'; fi

echo "== CANON: Sem.Ir.canonical of golden terms against the projection of the golden IR"
sample=(javac/java/spec/LocalsWide kotlinc/review/M6-T4e/Round4e javac/java/spec/StaticTableBound
        assembler/java/spec/NamesDetailControl javac/java/spec/ObjSealedParam kotlinc/kotlin/spec/TvKtDefault
        javac/java/spec/TvConstants javac/java/spec/TvOutlined javac/java/spec/SwitchNegKeys javac/review/M6-T4e/Round4eJ
        kotlinc/kotlin/spec/KtUnsignedTypes kotlinc/review/M4/KAccepts javac/java/ownership/OwnStaticRowStored
        javac/java/spec/ObjInstanceofSealed)
if python3 -I "$here/tools/canon4.py" "$root" "$tmp/canon" 2 7 "${sample[@]}" > "$tmp/canon.txt" 2>&1; then ok "CANON: $(tail -1 "$tmp/canon.txt")"
else fail "CANON:"; head -8 "$tmp/canon.txt" | cut -c1-400 | sed 's/^/       /'; fi

echo "== F1: a refused method named U+212A then \"xiom\" (IrLeanWriter's \\u212a escape ends in a hex letter)"
f1="$tmp/f1"; mkdir -p "$f1/classes"
K=$'K'
if javac --release 21 -d "$f1/classes" "$here/tools/k/KelvinAxiom.java" 2> "$f1.err" \
   && "$achates" extract --compiler=javac --classpath="$f1/classes" --entry='rv4.KelvinAxiom#f(I)I' \
        --entry="rv4.KelvinAxiom#${K}xiom(F)F" --entry="rv4.KelvinAxiom#${K}XIOM(F)F" --out="$f1/doc.ir.json" > "$f1.x" 2>&1 \
   && "$achates" check --out="$f1/doc.manifest.json" "$f1/doc.ir.json" > "$f1.c" 2>&1; then
  if "$achates" lean --manifest="$f1/doc.manifest.json" --out="$f1/pkg" "$f1/doc.ir.json" > "$f1.l" 2>&1; then
    if python3 -I "$here/tools/canon4.py" "$root" "$tmp/f1canon" 1 1 "$f1/pkg=$f1/doc.ir.json" > "$f1.canon" 2>&1; then
      ok "F1: achates lean writes the package; its term prints the projection"
    else fail "F1: the term does not print the projection:"; head -4 "$f1.canon" | cut -c1-400 | sed 's/^/       /'; fi
  else fail "F1: achates lean refuses a valid document whose model it wrote before M12-T4: $(tail -1 "$f1.l")"; fi
else fail "F1: javac, extract or check:"; cat "$f1.err" "$f1.x" "$f1.c" 2> /dev/null | head -6 | sed 's/^/       /'; fi

echo "== F2: a valid IR file not in canonical bytes (ir-spec 9: a reader accepts any whitespace)"
f2="$tmp/f2"; mkdir -p "$f2"
python3 -I -c 'import json, sys; d = json.load(open(sys.argv[1])); open(sys.argv[2], "w").write(json.dumps(d, indent=1) + "\n")' \
  "$root/tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json" "$f2/doc.ir.json"
if "$achates" validate-ir "$f2/doc.ir.json" > "$f2.v" 2>&1 && "$achates" check --out="$f2/m.json" "$f2/doc.ir.json" > "$f2.c" 2>&1; then
  if "$achates" lean --manifest="$f2/m.json" --out="$f2/pkg" "$f2/doc.ir.json" > "$f2.l" 2>&1; then
    got="$(sed -n 's/^def sha256 : _root_.String := "\([0-9a-f]*\)"$/\1/p' "$f2/pkg/Ir.lean")"
    man="$(python3 -I -c 'import json, sys; print(json.load(open(sys.argv[1]))["ir_sha256"])' "$f2/m.json")"
    file="$(python3 -I -c 'import hashlib, sys; print(hashlib.sha256(open(sys.argv[1], "rb").read()).hexdigest())' "$f2/doc.ir.json")"
    if [ -n "$got" ] && [ "$got" = "$man" ] && [ "$man" = "$file" ]; then ok "F2: Ir.sha256 is the manifest's ir_sha256 ($got)"
    else fail "F2: Ir.sha256 $got, manifest ir_sha256 $man, IR file $file"; fi
  elif [ ! -e "$f2/pkg/Ir.lean" ]; then ok "F2: achates lean refuses the file and writes no package: $(tail -1 "$f2.l")"
  else fail "F2: achates lean failed and left a package"; fi
else fail "F2: validate-ir or check refuses the re-indented document:"; cat "$f2.v" "$f2.c" | head -4 | sed 's/^/       /'; fi

echo "== F3: the cost of Ir.lean's .ilean (written by every lake build) on long bodies"
f3="$tmp/f3"
python3 -I "$here/tools/long4.py" "$f3" 800
for k in straight nested; do
  if "$achates" check --out="$f3/$k.m.json" "$f3/$k.ir.json" > "$f3/$k.c" 2>&1 \
     && "$achates" lean --manifest="$f3/$k.m.json" --out="$f3/$k" "$f3/$k.ir.json" > "$f3/$k.l" 2>&1; then
    plain="$(lean_cpu "$f3/$k/Ir.lean")"
    info="$(lean_cpu "$f3/$k/Ir.lean" -i "$f3/$k.ilean")"
    if [[ "$plain" == rc* || "$info" == rc* ]]; then fail "F3 $k: Ir.lean does not elaborate cleanly ($plain, $info)"
    elif python3 -I -c 'import sys; sys.exit(0 if float(sys.argv[2]) <= 3 * float(sys.argv[1]) + 2 else 1)' "$plain" "$info"; then
      ok "F3 $k: Ir.lean $plain s CPU, with .ilean $info s"
    else fail "F3 $k: Ir.lean $plain s CPU, with .ilean $info s (over 3x + 2 s: quadratic in the definition's statements)"; fi
  else fail "F3 $k: check or lean:"; tail -2 "$f3/$k.c" "$f3/$k.l" | sed 's/^/       /'; fi
done

echo "== F4: lists of records written inline in one definition (a switch's cases; a class's fields)"
f4="$tmp/f4"
python3 -I "$here/tools/long4.py" "$f4" cases 800
if "$achates" check --out="$f4/cases.m.json" "$f4/cases800.ir.json" > "$f4/cases.c" 2>&1 \
   && "$achates" lean --manifest="$f4/cases.m.json" --out="$f4/cases" "$f4/cases800.ir.json" > "$f4/cases.l" 2>&1; then
  plain="$(lean_cpu "$f4/cases/Ir.lean")"
  if [[ "$plain" == rc* ]]; then fail "F4 cases: Ir.lean of an 800-case switch does not elaborate ($plain)"
  else ok "F4 cases: Ir.lean of an 800-case switch elaborates ($plain s CPU)"; fi
else fail "F4 cases: check or lean:"; tail -2 "$f4/cases.c" "$f4/cases.l" | sed 's/^/       /'; fi
for n in 500 2000; do python3 -I "$here/tools/long4.py" "$f4" fields $n; done
if "$achates" check --out="$f4/f500.m.json" "$f4/fields500.ir.json" > "$f4/f500.c" 2>&1 \
   && "$achates" lean --manifest="$f4/f500.m.json" --out="$f4/f500" "$f4/fields500.ir.json" > "$f4/f500.l" 2>&1 \
   && "$achates" check --out="$f4/f2000.m.json" "$f4/fields2000.ir.json" > "$f4/f2000.c" 2>&1 \
   && "$achates" lean --manifest="$f4/f2000.m.json" --out="$f4/f2000" "$f4/fields2000.ir.json" > "$f4/f2000.l" 2>&1; then
  small="$(lean_cpu "$f4/f500/Ir.lean")"; big="$(lean_cpu "$f4/f2000/Ir.lean")"
  if [[ "$small" == rc* || "$big" == rc* ]]; then fail "F4 fields: Ir.lean does not elaborate ($small, $big)"
  elif python3 -I -c 'import sys; sys.exit(0 if float(sys.argv[2]) <= 5 * float(sys.argv[1]) + 1 else 1)' "$small" "$big"; then
    ok "F4 fields: Ir.lean $small s CPU at 500 fields, $big s at 2,000"
  else fail "F4 fields: Ir.lean $small s CPU at 500 fields, $big s at 2,000 (over 5x + 1 s: quadratic in a list of records)"; fi
else fail "F4 fields: check or lean:"; tail -2 "$f4"/f*.c "$f4"/f*.l | sed 's/^/       /'; fi

echo "== SEM: Main --sem run against the model registry (constructors, objects, written parameters)"
s="$tmp/sem"; mkdir -p "$s/classes"
ids=('rv4c.Pt#<init>(II)V' 'rv4c.Pt#<init>(I)V' 'rv4c.Pt#<init>([II)V' 'rv4c.Ctors#sum(Lrv4c/Pt;)I'
     'rv4c.Ctors#bump([ILrv4c/Pt;)V' 'rv4c.Ctors#make(I)Lrv4c/Pt;')
ents=(); for i in "${ids[@]}"; do ents+=("--entry=$i"); done
if javac --release 21 -d "$s/classes" "$here/tools/c/Ctors.java" 2> "$s.err" \
   && "$achates" extract --compiler=javac --classpath="$s/classes" --out="$s/doc.ir.json" "${ents[@]}" > "$s.x" 2>&1 \
   && "$achates" check --out="$s/m.json" "$s/doc.ir.json" > "$s.c" 2>&1 \
   && "$achates" lean --manifest="$s/m.json" --out="$s/pkg" "$s/doc.ir.json" > "$s.l" 2>&1 \
   && bash "$root/scripts/lake.sh" --root "$root" -C "$s/pkg" build < /dev/null > "$s.b" 2>&1; then
  exe="$s/pkg/.lake/build/bin/main"; V='"v":"achates-value/0.1"'
  declare -A lines=(
    ['rv4c.Pt#<init>(II)V']="{$V,\"args\":[1,2]}|{$V,\"args\":[2147483647,-1]}"
    ['rv4c.Pt#<init>(I)V']="{$V,\"args\":[5]}|{$V,\"args\":[2147483647]}"
    ['rv4c.Pt#<init>([II)V']="{$V,\"args\":[[1,2,3],9]}|{$V,\"args\":[null,1]}|{$V,\"args\":[[],1]}"
    ['rv4c.Ctors#sum(Lrv4c/Pt;)I']="{$V,\"args\":[{\"x\":1,\"y\":2}]}|{$V,\"args\":[null]}"
    ['rv4c.Ctors#bump([ILrv4c/Pt;)V']="{$V,\"args\":[[1,2],{\"x\":3,\"y\":4}]}|{$V,\"args\":[[],{\"x\":0,\"y\":0}]}|{$V,\"args\":[[1],null]}"
    ['rv4c.Ctors#make(I)Lrv4c/Pt;']="{$V,\"args\":[3]}|{$V,\"args\":[-2147483648]}")
  bad=0
  for i in "${ids[@]}"; do
    tr '|' '\n' <<< "${lines[$i]}" > "$s/in.txt"
    a="$("$exe" "$i" < "$s/in.txt" 2>&1; echo "exit $?")"; b="$("$exe" --sem run "$i" < "$s/in.txt" 2>&1; echo "exit $?")"
    if [ "$a" != "$b" ] || ! grep -q '"ok"' <<< "$a"; then bad=1; fail "SEM $i: model and semantics differ:"; echo "$a" | sed 's/^/       model /'; echo "$b" | sed 's/^/       sem   /'; fi
  done
  if [ "$("$exe" --list 2>&1)" != "$("$exe" --sem run --list 2>&1)" ]; then bad=1; fail "SEM: --sem run --list is not --list"; fi
  "$exe" --sem print > "$s/print.txt" 2>&1
  if ! python3 -I - "$s/doc.ir.json" "$s/print.txt" <<'EOF'
import re, sys
t = open(sys.argv[1], encoding="utf-8").read()
t = re.sub(r',\n *"compiler": "[a-z]+"', "", t); t = re.sub(r',\n *"line": [0-9]+', "", t); t = re.sub(r',"(?:line|at)":[0-9]+', "", t)
sys.exit(0 if open(sys.argv[2], encoding="utf-8").read() == t else 1)
EOF
  then bad=1; fail "SEM: --sem print is not the projection"; fi
  [ "$bad" = 0 ] && ok "SEM: ${#ids[@]} entries agree line for line; --list and --sem print"
else fail "SEM: javac, extract, check, lean or lake build:"; cat "$s.err" "$s.x" "$s.c" "$s.l" 2> /dev/null | tail -4 | sed 's/^/       /'
  grep -E 'error|warning' "$s.b" 2> /dev/null | head -4 | sed 's/^/       /'; fi

echo "M12-T4 review: $fails failure(s)"
exit $((fails > 0))
