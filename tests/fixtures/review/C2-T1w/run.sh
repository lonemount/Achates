#!/usr/bin/env bash
# C2-T1w review: the bound of a `mutual` block, FIXPOINT_BLOCK (decisions "C2-T1v", item 2, "C2-T1y", "C2-T1z" and
# "C2-T1za"; docs/ownership.md section 7, "Mutual-block bound"; docs/naming.md, "Bound of a mutual command").
# The property: the checker refuses with FIXPOINT_BLOCK every method with a function in a block whose
# J / 16,384 + N / 16,384 + Q / 8,388,608 + P / 1,048,576 + A / 131,072 exceeds 1 (decision "C2-T1za": N counts every
# token of a function's text, A = the sum of a_f max(a_f, w_f)), and each method that reaches one through calls;
# every block it accepts builds at Lean's default count; taking a method out grows no block; the emitter checks every
# block it writes against the checker's counts and gives an internal error that names the block's first function,
# never a model; and within the bound no verdict and no model changes.
#   run.sh [--deep] [<repo root>]
# Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the
# generated test cases are closer to real life code and don't go too extreme which wastes resources"): every program
# of the set lies within the size envelope (a method of at most about 800 statements, 140 locals, 64 divisions and
# 8,000 tokens; a block of at most 32 functions). The set keeps its purpose, the property above, judged at the face
# of the bound and one past it; the ends along one measure that lay above the envelope are gone (README.md, "Sizes").
# No check of the set needs a size above the envelope.
# Part 1, the comparison: tools/Within.java asks FixpointCheck.within and FixpointCheck.Block at each of the five ends,
#   one past it, on the lines between and past the long type, and A of functions whose result is narrower than, as
#   wide as and wider than their parameters; the expected answers are the decision's form, computed there.
# Part 2, the ends and the rule in Java: one document of the fourteen programs of expected/ends.tsv (tools/gen_end.py:
#   for each of seven kinds the largest size the checker accepts and one past it: a loop of array loads, a loop of
#   mixed statements, finding F3's loop over 138, 100 and 64 locals, a call cycle of 8 methods that its parameters
#   bring to the face, a block of 32 functions inside one method) and of Refuse.java
#   (tools/gen_refuse.py). Of each kind the first is ACCEPTED and written, the second REJECTED with FIXPOINT_BLOCK
#   alone, and each detail is tools/count.py's count of the block's text (the reviewer's own count, from
#   docs/ownership.md). The text of a refused block is the writer's: the branch's own classes with the refusal and
#   the emitter's check taken out (tools/plant.py), which is the tool without the bound. Every ACCEPTED entry and
#   every written function is byte for byte the writer's. Refuse's methods have the verdict and reasons of
#   expected/refuse.txt: a block inside one method past the bound, its caller and that caller's caller, a method with
#   a block on each side of the bound, a cycle past the bound with a caller outside, a small cycle one of whose
#   members calls a refused method, neighbours nothing touches, a lone recursive definition (outside the rule).
#   --deep: the package (the seven blocks at the bound and Refuse's survivors) builds at the default count.
# Part 3, the rule in Kotlin (finding F4): Blk.kt (tools/gen_refuse.py) against expected/blk.txt: the methods of
#   default arguments (the checker's marker methods) around a refused method. Details and survivors as in part 2.
# Part 4, the names (finding F2): a loop beside two fields or two classes of one Lean spelling. `achates check`
#   writes the manifest (expected/names.txt, what main writes), and `achates lean` refuses the document with exit 2
#   and the naming reason, as on main. The gate's part: probes/Fld.java. --deep: probes/TwoCls.java (with
#   sorry/Cls.java and so_rry/Cls.java), probes/FldK.kt, and probes/EurF.java (round 2: a field name with a character
#   that the emitter does not write; lean's reason is that one).
# Part 5, the plants, on Blk.kt's document (the last on part 2's, whose written blocks have results of two components
#   and more; Blk.kt's one written block has a result of one): a lowered count in the checker gives the emitter's internal error, which
#   names a block's first function, and no package. The gate's part: the node count lowered. --deep: Q, the binds,
#   the references, the loops not counted, a block's last function left out, the refusal taken out with the
#   emitter's check kept, and decision "C2-T1za"'s counts: a signature's tokens not counted, a binding pattern's
#   tokens not counted, one parameter fewer, one result component fewer.
# Part 6, the build (finding F3): a method the checker accepts has a model that builds at the default count. The
#   gate's part: one loop over 138 int locals, each updated in it, with 28 if/else statements (tools/gen_live.py).
#   --deep: the same with 100 locals and 31 statements (32 functions; 42 statements before C2-T1zc), and the first
#   in Kotlin (tools/gen_live_kt.py). Under decision "C2-T1za" the three are REJECTED with FIXPOINT_BLOCK alone, which
#   the part accepts as it was written; the same loop at its face (3, 7 and 15 statements) is part 2's, ACCEPTED and
#   built there.
# Part 7, --deep only (round 2), other construct kinds at the bound: one Java document of the forty programs of
#   expected/kinds.tsv and one Kotlin document of the four of expected/kinds-kotlin.tsv (tools/gen_kind.py: object
#   fields, two-dimensional arrays, allocations, long remainders, JDK models, switches, conditional expressions, joins
#   that carry arrays, objects and locals of many types, nested ifs, call cycles whose parameters all vary; `when`
#   and @JvmField fields in Kotlin; long remainders, unsigned divisions, switches, conditional expressions, `when`
#   and the cycle of rotated int parameters reach the face within the envelope, the first five from a base of array
#   loads, the cycle as 32 methods). Judged as part 2's ends: the first of each kind ACCEPTED and written, the second
#   REJECTED with FIXPOINT_BLOCK alone, each detail tools/count.py's count of the writer's text, every ACCEPTED
#   entry and written function the writer's; and both packages build at the default count.
# tools/measure.sh (not run here) reads a package's heartbeats, for the review's record.
# No timed assertion. The gate's part is about 35 CPU seconds (no package is built in it since part 6's program is
# refused); --deep builds three packages (README.md, "Sizes", has its cost on branch C2-T1zc).
# Needs java, javac, python3, bin/achates (built, with its kotlinc) and the checkout's lean/.lake (AchatesExec built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "C2-T1w review: FAIL $t is not on PATH" >&2; exit 1; }
done
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
export PYTHONDONTWRITEBYTECODE=1   # tools/judge.py imports tools/count.py: nothing is written beside the set
A="$root/bin/achates"
"$A" --version > /dev/null || { echo "C2-T1w review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/"$1"-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] || { echo "C2-T1w review: FAIL the install's lib lacks kotlinc or kotlin-stdlib" >&2; exit 1; }
# Every JVM of the set runs without the optimizing compiler and with one collector thread: the runs are short.
J="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC"
export JAVA_OPTS="$J"
kotlinc() { java $J -XX:ActiveProcessorCount=1 -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture "$@"; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1w-review.XXXXXX")"
echo "C2-T1w review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
judge() { python3 "$here/tools/judge.py" "$@" || fails=$((fails + 1)); }
# The tool with planted classes in front of the install's jars.
planted() { local cls="$1"; shift; java $J -cp "$cls:$lib/*" achates.cli.Main "$@"; }
build() { bash "$root/scripts/lake.sh" --root "$root" -C "$1" build Types Consts Funs > "$1.build.out" 2>&1; }
own=frontend/own/src/main/java/achates/own
emit=frontend/emit/src/main/java/achates/emit
plant() { # plant <name> <edit>...
  local name="$1"; shift
  JAVA_TOOL_OPTIONS="$J" python3 "$here/tools/plant.py" "$root" "$lib" "$work/plant/$name" "$@" 2> "$work/plant-$name.err" ||
    { fail "plant $name does not apply or compile (see $work/plant-$name.err)"; return 1; }
}
# doc <dir> <compiler> <class path> <entry>...: extract, the honest check, the writer's check and both models.
doc() {
  local d="$1" compiler="$2" cp="$3"; shift 3
  local e=() id
  for id in "$@"; do e+=(--entry "$id"); done
  mkdir -p "$d"
  "$A" extract --compiler "$compiler" --classpath "$cp" "${e[@]}" --out "$d/ir.json" > "$d/extract.out" 2>&1 ||
    { fail "$d: extract failed (see $d/extract.out)"; return 1; }
  "$A" check --out "$d/mf.json" "$d/ir.json" > "$d/check.out" 2>&1; echo $? > "$d/check.rc"
  planted "$writer" check --out "$d/w-mf.json" "$d/ir.json" > "$d/w-check.out" 2>&1 ||
    { fail "$d: the writer's check failed (see $d/w-check.out)"; return 1; }
  planted "$writer" lean --lean-dir "$root/lean" --manifest "$d/w-mf.json" --out "$d/w-pkg" "$d/ir.json" > "$d/w-lean.out" 2>&1; echo $? > "$d/w-lean.rc"
  if [ -f "$d/mf.json" ]; then
    "$A" lean --lean-dir "$root/lean" --manifest "$d/mf.json" --out "$d/pkg" "$d/ir.json" > "$d/lean.out" 2>&1; echo $? > "$d/lean.rc"
  fi
  return 0
}

# ---- The programs, compiled once.
mkdir -p "$work/src" "$work/cls" "$work/kcls"
ids=()
while IFS=$'\t' read -r kind at past; do
  case "$kind" in "#"*|"") continue;; esac
  for size in "$at" "$past"; do
    mapfile -t -O "${#ids[@]}" ids < <(python3 "$here/tools/gen_end.py" "$kind" "$size" "$work/src")
  done
done < "$here/expected/ends.tsv"
python3 "$here/tools/gen_refuse.py" "$work/src"
python3 "$here/tools/gen_live.py" Live138x28 138 28 "$work/src/Live138x28.java" rw
python3 "$here/tools/gen_live.py" Live100x31 100 31 "$work/src/Live100x31.java" rw
python3 "$here/tools/gen_live_kt.py" LiveK 138 28 "$work/src/LiveK.kt"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -g -d "$work/cls" "$work/src"/*.java "$here/probes/Fld.java" "$here/probes/TwoCls.java" \
    "$here/probes/sorry/Cls.java" "$here/probes/so_rry/Cls.java" 2> "$work/javac.err" ||
  { echo "C2-T1w review: FAIL the Java programs do not compile (see $work/javac.err)" >&2; exit 1; }
if [ "$deep" = 1 ]; then
  javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -encoding UTF-8 -g -d "$work/cls" "$here/probes/EurF.java" 2>> "$work/javac.err" ||
    { echo "C2-T1w review: FAIL probes/EurF.java does not compile (see $work/javac.err)" >&2; exit 1; }
  # Part 7's programs: their own directories, so that part 2's document is what it was.
  mkdir -p "$work/kinds/src" "$work/kinds/cls" "$work/kinds/ksrc" "$work/kinds/kcls"
  kind_ids=()
  while IFS=$'\t' read -r kind at past; do
    case "$kind" in "#"*|"") continue;; esac
    for size in "$at" "$past"; do
      mapfile -t -O "${#kind_ids[@]}" kind_ids < <(python3 "$here/tools/gen_kind.py" "$kind" "$size" "$work/kinds/src")
    done
  done < "$here/expected/kinds.tsv"
  javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -g -d "$work/kinds/cls" "$work/kinds/src"/*.java 2> "$work/kinds/javac.err" ||
    { echo "C2-T1w review: FAIL part 7's Java programs do not compile (see $work/kinds/javac.err)" >&2; exit 1; }
  kind_classes=()
  while IFS=$'\t' read -r kind at past; do
    case "$kind" in "#"*|"") continue;; esac
    for size in "$at" "$past"; do
      python3 "$here/tools/gen_kind.py" "$kind" "$size" "$work/kinds/ksrc"; kind_classes+=("E_${kind}_$size")
    done
  done < "$here/expected/kinds-kotlin.tsv"
fi
ksrc=("$work/src/Blk.kt")
[ "$deep" = 1 ] && ksrc+=("$here/probes/FldK.kt" "$work/src/LiveK.kt")
kotlinc -cp "$STDLIB" -d "$work/kcls" "${ksrc[@]}" > "$work/kotlinc.out" 2>&1 ||
  { echo "C2-T1w review: FAIL the Kotlin programs do not compile (see $work/kotlinc.out)" >&2; exit 1; }
if [ "$deep" = 1 ]; then
  kotlinc -cp "$STDLIB" -d "$work/kinds/kcls" "$work/kinds/ksrc"/*.kt > "$work/kinds/kotlinc.out" 2>&1 ||
    { echo "C2-T1w review: FAIL part 7's Kotlin programs do not compile (see $work/kinds/kotlinc.out)" >&2; exit 1; }
fi

# ---- Part 1: the comparison.
javac -J-XX:TieredStopAtLevel=1 -cp "$lib/*" -d "$work/within" "$here/tools/Within.java" 2> "$work/within.err" &&
  java $J -cp "$work/within:$lib/*" Within > "$work/within.out" 2>&1
if [ $? -eq 0 ]; then pass "$(tail -1 "$work/within.out")"; else fail "the comparison: $(grep -m3 FAIL "$work/within.out" "$work/within.err" | tr '\n' ' ')"; fi

# ---- The writer: the branch's classes without the refusal and without the emitter's check.
if plant writer "$own/OwnChecker.java::if (block.within()) continue;::if (true) continue;" \
    "$emit/BlockCounts.java::FixpointCheck.Block expected = allowances.get(first);::if (true) return; FixpointCheck.Block expected = allowances.get(first);"; then
  writer="$work/plant/writer/cls"
else
  echo "C2-T1w review: FAIL the writer was not made; parts 2 to 5 need it" >&2; exit 1
fi
# ready <dir>: the honest check and both models were written.
ready() {
  [ "$(cat "$1/check.rc" 2> /dev/null)" = 0 ] && [ "$(cat "$1/lean.rc" 2> /dev/null)" = 0 ] && [ "$(cat "$1/w-lean.rc" 2> /dev/null)" = 0 ] && return 0
  fail "$(basename "$1"): check $(cat "$1/check.rc" 2> /dev/null), lean $(cat "$1/lean.rc" 2> /dev/null), the writer's lean $(cat "$1/w-lean.rc" 2> /dev/null): $(head -1 "$1/lean.out" 2> /dev/null | cut -c1-200)"
  return 1
}
# verdicts <name> <dir> <prefix> <expected>: the verdict and reasons of each method whose id starts with the prefix.
verdicts() {
  python3 "$here/tools/project.py" "$2/mf.json" "$3" > "$2/projection-$1.txt"
  if cmp -s "$2/projection-$1.txt" "$4"; then pass "$1: the verdict and reasons of each of $(wc -l < "$4") methods are expected/$(basename "$4")'s"
  else fail "$1: verdicts or reasons differ from expected/$(basename "$4"): $(diff "$2/projection-$1.txt" "$4" | grep '^[<>]' | head -4 | cut -c1-230 | tr '\n' ' ')"; fi
}

# ---- Part 2: the ends and the rule in Java.
mapfile -t -O "${#ids[@]}" ids < <(python3 "$here/tools/ids.py" "$work/cls" Refuse)
if doc "$work/java" javac "$work/cls" "${ids[@]}" && ready "$work/java"; then
  judge ends "$here/expected/ends.tsv" "$work/java/mf.json" "$work/java/pkg/Funs.lean" "$work/java/w-mf.json" "$work/java/w-pkg/Funs.lean"
  verdicts Refuse "$work/java" 'Refuse#' "$here/expected/refuse.txt"
  if [ "$deep" = 1 ]; then
    if build "$work/java/pkg"; then pass "the package of the seven blocks at the bound and of Refuse's surviving methods builds at the default count"
    else fail "the package of the seven blocks at the bound does not build: $(grep -m1 error "$work/java/pkg.build.out" | cut -c1-200)"; fi
  fi
fi

# ---- Part 3: the rule in Kotlin (finding F4).
mapfile -t kids < <(python3 "$here/tools/ids.py" "$work/kcls" BlkKt)
if doc "$work/blk" kotlinc "$work/kcls:$STDLIB" "${kids[@]}" && ready "$work/blk"; then
  verdicts Blk "$work/blk" 'BlkKt#' "$here/expected/blk.txt"
  judge details "$work/blk/mf.json" "$work/blk/w-pkg/Funs.lean"
  judge survivors "$work/blk/mf.json" "$work/blk/pkg/Funs.lean" "$work/blk/w-mf.json" "$work/blk/w-pkg/Funs.lean"
fi

# ---- Part 4: the names (finding F2).
names() { # names <name> <compiler> <class path> <prefix> <entry>...
  local name="$1" d="$work/names/$1" compiler="$2" cp="$3" prefix="$4"; shift 4
  local e=() id rc
  for id in "$@"; do e+=(--entry "$id"); done
  mkdir -p "$d"
  "$A" extract --compiler "$compiler" --classpath "$cp" "${e[@]}" --out "$d/ir.json" > "$d/extract.out" 2>&1 || { fail "$name: extract failed (see $d/extract.out)"; return; }
  "$A" check --out "$d/mf.json" "$d/ir.json" > "$d/check.out" 2>&1; rc=$?
  if [ "$rc" != 0 ]; then
    fail "$name (F2): achates check exits $rc and writes no manifest where main writes one: $(grep -m1 'internal' "$d/check.out" | cut -c1-160)"; return
  fi
  python3 "$here/tools/project.py" "$d/mf.json" > "$d/projection.txt"
  grep "^$prefix" "$here/expected/names.txt" | cmp -s - "$d/projection.txt" || { fail "$name (F2): the manifest's verdicts differ from expected/names.txt's (main's)"; return; }
  "$A" lean --lean-dir "$root/lean" --manifest "$d/mf.json" --out "$d/pkg" "$d/ir.json" > "$d/lean.out" 2>&1; rc=$?
  if [ "$rc" = 2 ] && grep -q "${NAME_REASON:-the same Lean spelling}" "$d/lean.out" && [ ! -e "$d/pkg/Funs.lean" ]; then
    pass "$name: check writes main's manifest; lean refuses the document with exit 2 and the naming reason"
  else
    fail "$name (F2): achates lean exits $rc: $(head -1 "$d/lean.out" | cut -c1-160)"
  fi
}
names Fld javac "$work/cls" 'Fld#' 'Fld#run(I)I' 'Fld#get(LFld;)I'
if [ "$deep" = 1 ]; then
  names TwoCls javac "$work/cls" 'TwoCls#' 'TwoCls#both(Lsorry/Cls;Lso_rry/Cls;)I' 'TwoCls#run(I)I'
  names FldK kotlinc "$work/kcls:$STDLIB" 'FldKKt#' 'FldKKt#getK(LFldK;)I' 'FldKKt#runK(I)I'
  NAME_REASON='has a character that the emitter does not write into a Lean name' names EurF javac "$work/cls" 'EurF#' 'EurF#run(ILEurF;)I' 'EurF#get(LEurF;)I'
fi

# ---- Part 5: the plants.
firsts="$work/blk/firsts.txt"
python3 "$here/tools/count.py" "$work/blk/w-pkg/Funs.lean" 2> /dev/null | awk '{print $1}' > "$firsts"
# planted_lean <name> <edit> [<document's directory>]: the emitter's internal error on the document (Blk.kt's when
# none is given), naming the first function of one of its blocks
planted_lean() {
  local name="$1" d="$work/plant/$1" doc="${3:-$work/blk}"
  plant "$name" "$2" || return
  [ -s "$doc/firsts.txt" ] || python3 "$here/tools/count.py" "$doc/w-pkg/Funs.lean" 2> /dev/null | awk '{print $1}' > "$doc/firsts.txt"
  [ -s "$doc/firsts.txt" ] || { fail "plant $name: no block in the text of $(basename "$doc")'s document without the bound"; return; }
  planted "$d/cls" check --out "$d/mf.json" "$doc/ir.json" > "$d/check.out" 2>&1 ||
    { fail "plant $name: the planted check fails before the emitter is asked: $(head -1 "$d/check.out" | cut -c1-160)"; return; }
  planted "$d/cls" lean --lean-dir "$root/lean" --manifest "$d/mf.json" --out "$d/pkg" "$doc/ir.json" > "$d/lean.out" 2>&1
  local rc=$? named
  named="$(grep -m1 -o 'internal: fixpoint block [^ ]*' "$d/lean.out" | sed 's/internal: fixpoint block //; s/:$//')"
  if [ "$rc" != 0 ] && [ -n "$named" ] && grep -qxF "$named" "$doc/firsts.txt" && [ ! -e "$d/pkg/Funs.lean" ]; then
    pass "plant $name: the emitter's internal error names $named, a block's first function, and no model is written"
  else
    fail "plant $name: achates lean exits $rc, names '${named}', $([ -e "$d/pkg/Funs.lean" ] && echo 'a model is written' || echo 'no model'): $(head -1 "$d/lean.out" | cut -c1-200)"
  fi
}
if [ -s "$firsts" ]; then
  planted_lean nodes "$own/fixpoint/ShapeCounts.java::steps, binds, nodes + steps, references::steps, binds, nodes, references"
  if [ "$deep" = 1 ]; then
    planted_lean q "$own/FixpointCheck.java::public BigInteger q() { return sum(f -> bi(f.steps()).pow(2)); }::public BigInteger q() { return sum(f -> bi(f.steps())); }"
    planted_lean binds "$own/fixpoint/ShapeCounts.java::if (!pure) binds++;::if (!pure && s.indexOf('←') >= 0) binds++;"
    planted_lean references "$own/fixpoint/ShapeCounts.java::if (names.contains(refs.group())) references++;::if (names.contains(refs.group())) references += 0;"
    planted_lean loops "$own/FixpointCheck.java::case Ir.Loop ignored -> { return true; }::case Ir.Loop ignored -> { }"
    planted_lean last "$own/fixpoint/ShapeLayout.java::out.add(new FixpointCheck.Block(functions));::out.add(new FixpointCheck.Block(functions.subList(0, functions.size() - 1)));"
    planted_lean refusal "$own/OwnChecker.java::if (block.within()) continue;::if (true) continue;"
    planted_lean signature "$own/fixpoint/ShapeCounts.java::nodes += tokenCount(s.substring(4 + name.length(), s.lastIndexOf(\" :=\")));::nodes += 0;"
    planted_lean pattern "$own/fixpoint/ShapeCounts.java::nodes += tokenCount(s.substring(4, binding));::nodes += 0;"
    planted_lean parameters "$own/fixpoint/ShapeCounts.java::nodes + steps, references, parameters, resultWidth);::nodes + steps, references, Math.max(0, parameters - 1), resultWidth);"
    planted_lean width "$own/fixpoint/ShapeCounts.java::nodes + steps, references, parameters, resultWidth);::nodes + steps, references, parameters, Math.max(1, resultWidth - 1));" "$work/java"
  fi
else
  fail "the plants: no block in Blk.kt's text without the bound"
fi

# ---- Part 6: the build (finding F3).
accepted_builds() { # accepted_builds <name> <compiler> <class path> <entry>
  local name="$1" d="$work/live/$1" compiler="$2" cp="$3" id="$4"
  mkdir -p "$d"
  "$A" extract --compiler "$compiler" --classpath "$cp" --entry "$id" --out "$d/ir.json" > "$d/extract.out" 2>&1 &&
    "$A" check --out "$d/mf.json" "$d/ir.json" > "$d/check.out" 2>&1 || { fail "$name: extract or check failed (see $d)"; return; }
  local line; line="$(python3 "$here/tools/project.py" "$d/mf.json" "$id")"
  case "$line" in
    "$id ACCEPTED")
      "$A" lean --lean-dir "$root/lean" --manifest "$d/mf.json" --out "$d/pkg" "$d/ir.json" > "$d/lean.out" 2>&1 ||
        { fail "$name: ACCEPTED, and achates lean fails: $(head -1 "$d/lean.out" | cut -c1-200)"; return; }
      if build "$d/pkg"; then pass "$name: ACCEPTED, and the model builds at the default count ($(python3 "$here/tools/count.py" "$d/pkg/Funs.lean" | cut -d' ' -f2-10))"
      else fail "$name (F3): ACCEPTED ($(python3 "$here/tools/count.py" "$d/pkg/Funs.lean" | cut -d' ' -f2-10)), and the model does not build: $(grep -m1 error "$d/pkg.build.out" | cut -c1-200)"; fi;;
    "$id REJECTED FIXPOINT_BLOCK["*"]")
      case "$line" in *"] "*) fail "$name: REJECTED with more than FIXPOINT_BLOCK: $line";; *) pass "$name: REJECTED with FIXPOINT_BLOCK alone (${line#* REJECTED })";; esac;;
    *) fail "$name: neither ACCEPTED nor REJECTED with FIXPOINT_BLOCK: $(echo "$line" | cut -c1-200)";;
  esac
}
accepted_builds Live138x28 javac "$work/cls" 'Live138x28#run(I)I'
if [ "$deep" = 1 ]; then
  accepted_builds Live100x31 javac "$work/cls" 'Live100x31#run(I)I'
  accepted_builds LiveK138x28 kotlinc "$work/kcls:$STDLIB" 'LiveKKt#run(I)I'
fi

# ---- Part 7 (--deep, round 2): other construct kinds at the bound and one past it.
if [ "$deep" = 1 ]; then
  if doc "$work/kinds/java" javac "$work/kinds/cls" "${kind_ids[@]}" && ready "$work/kinds/java"; then
    judge ends "$here/expected/kinds.tsv" "$work/kinds/java/mf.json" "$work/kinds/java/pkg/Funs.lean" "$work/kinds/java/w-mf.json" "$work/kinds/java/w-pkg/Funs.lean"
    if build "$work/kinds/java/pkg"; then pass "the package of the twenty Java blocks of other kinds at the bound builds at the default count"
    else fail "the package of the twenty Java blocks of other kinds at the bound does not build: $(grep -m1 error "$work/kinds/java/pkg.build.out" | cut -c1-200)"; fi
  fi
  kind_kids=()
  for c in "${kind_classes[@]}"; do mapfile -t -O "${#kind_kids[@]}" kind_kids < <(python3 "$here/tools/ids.py" "$work/kinds/kcls" "$c"); done
  if doc "$work/kinds/kotlin" kotlinc "$work/kinds/kcls:$STDLIB" "${kind_kids[@]}" && ready "$work/kinds/kotlin"; then
    judge ends "$here/expected/kinds-kotlin.tsv" "$work/kinds/kotlin/mf.json" "$work/kinds/kotlin/pkg/Funs.lean" "$work/kinds/kotlin/w-mf.json" "$work/kinds/kotlin/w-pkg/Funs.lean"
    if build "$work/kinds/kotlin/pkg"; then pass "the package of the two Kotlin blocks of other kinds at the bound builds at the default count"
    else fail "the package of the two Kotlin blocks of other kinds at the bound does not build: $(grep -m1 error "$work/kinds/kotlin/pkg.build.out" | cut -c1-200)"; fi
  fi
fi

if [ "$fails" -eq 0 ]; then echo "C2-T1w review set: all ok"; exit 0; fi
echo "C2-T1w review set: $fails failure(s)"
exit 1
