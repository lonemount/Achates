#!/usr/bin/env bash
# Reviewer fixtures for M6-T2b (lean/AchatesExec/Jdk/{Integer,Long,Kotlin}.lean: the fourteen sealed models of the unsigned external
# rows, docs/ir-spec.md 7.2 (KU1) and section 4, "Unsigned flags and external calls (M6)"; docs/naming.md, "Unsigned boundaries and
# external rows (M6)"). Usage, from anywhere:
#   tests/fixtures/review/M6-T2b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not judge these: the gate runs this script (scripts/gate.sh, review_fixtures). Needs lake
# (the pinned toolchain), javac and java (the pinned JDK 21), python3, and the CLI's install (bin/achates builds it when stale), whose
# lib holds the pinned kotlin-stdlib 2.4.20 that Achates reads as the platform jar.
#
# The property (docs/reviews/M6-T2b.md): on every input of its row, each model gives the pinned JVM's outcome for that exact row (the
# result's bits at the row's result width, comparisons exactly -1, 0 or 1, a zero divisor's java.lang.ArithmeticException with its
# superclass chain), both as compiled code runs it and as the kernel reads its definition; it meets section 4's table on every input;
# the fourteen models have exactly the names, ops and types of naming.md's M6 table.
#   1. tools/Rows2b.java writes the cases (seed 20261021): for each two-argument row every pair of 29 edge values of its width, each
#      edge value (every bit with its neighbours, its negation and its complement) against itself and its four neighbours both ways,
#      then random pairs (uniform, edges mixed with small and random magnitudes, exact unsigned divisions); the one-argument rows
#      take the edge values and random ones; the narrow constructors take every byte and every short. The ops are naming.md's.
#   2. The pinned JVM answers each case three times: interpreted (-Xint: the JDK's Java code), C1 only, and C2 only after warming
#      each call site (-Xbatch, no uncommon traps; C2 compiles the six Integer/Long divide, remainder and compare rows to its own
#      intrinsics). The three answers must be the same. The Kotlin rows' classes must come from the install's kotlin-stdlib-2.4.20.jar.
#   3. tools/Run2b.lean answers the same cases with the public models (compiled through their csimp theorems, as a generated
#      package runs them): line for line the JVM's. Then the cases' power: each of 31 wrong readings of a row (tools/Run2b.lean,
#      `plants`: signed for unsigned, no zero test, a wrong exception chain or class, a rounded quotient, a remainder for a quotient,
#      a result other than -1/0/1, the low or high word only, a narrowed or sign-cleared identity) changes at least one answer.
#   4. tools/Kernel2b.lean asks Lean's kernel whether each `.real` applied to the first 900 cases of each op is the JVM's answer as
#      a term (--deep: every case); a copy of three answers changed (a value, a chain, a comparison) must give exactly three failures.
#   5. tools/types2b.py turns naming.md's table into `#review_type` lines: each model's declared type is the table's; five planted
#      wrong types (a narrow argument widened to JInt, a result at the other width) are each named.
#   6. tools/Meaning2b.lean: for every input, each `.real` is section 4's row (u_w as toNat, s_w as toInt); it elaborates with no
#      message. A copy that reads Intrinsics.compare as unsigned and uintCompare as signed must fail at exactly those two theorems.
# --deep (`make deep`): the cases at five times the random count and with a second seed; the kernel on every case.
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

for t in lake javac java python3; do command -v "$t" > /dev/null || { echo "M6-T2b review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2b review: FAIL bin/achates does not run" >&2; exit 1; }
jar="$root/frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar"
[ -f "$jar" ] || { echo "M6-T2b review: FAIL no kotlin-stdlib-2.4.20.jar in the install's lib" >&2; exit 1; }
( cd "$root/lean" && lake build AchatesExec ) > "$tmp/lake.txt" 2>&1 || { echo "M6-T2b review: FAIL lake build of lean/ failed" >&2; cat "$tmp/lake.txt" >&2; exit 1; }
# one JVM at a time, sized for one core (the container's quota inflates the CPU of parallel JVMs)
small=(-XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
javac -J-XX:TieredStopAtLevel=1 "${small[@]/#/-J}" -nowarn -cp "$jar" -d "$tmp/cls" "$here/tools/Rows2b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M6-T2b review: FAIL tools/Rows2b.java does not compile" >&2; exit 1; }
cp="$tmp/cls:$jar"
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
leanrun() { ( cd "$root/lean" && "$@" lake env lean -M 3500 "${leanargs[@]}" ); }

echo "== 1. the cases"
perOp=2000; seeds="20261021"
[ "$deep" = 1 ] && { perOp=10000; seeds="20261021 1"; }
: > "$tmp/cases.txt"
for seed in $seeds; do java -XX:TieredStopAtLevel=1 "${small[@]}" -cp "$cp" Rows2b cases "$seed" "$perOp" >> "$tmp/cases.txt" || fail "Rows2b cases $seed"; done
ncases="$(grep -c . "$tmp/cases.txt")"
ops="$(cut -d' ' -f1 "$tmp/cases.txt" | LC_ALL=C sort -u | tr '\n' ' ')"
want="$(python3 "$here/tools/types2b.py" "$root/docs/naming.md" ops | LC_ALL=C sort | tr '\n' ' ')"
nbyte="$(grep '^kotlin_ubyte_constructor ' "$tmp/cases.txt" | LC_ALL=C sort -u | grep -c .)"
nshort="$(grep '^kotlin_ushort_constructor ' "$tmp/cases.txt" | LC_ALL=C sort -u | grep -c .)"
if [ -n "$want" ] && [ "$ops" = "$want" ] && [ "$ncases" -ge 100000 ] && [ "$nbyte" = 256 ] && [ "$nshort" = 65536 ]; then
  ok "$ncases cases of the fourteen ops of naming.md's M6 table, every byte and every short among them"
else fail "the cases: $ncases (at least 100000), $nbyte bytes, $nshort shorts, ops [$ops], naming.md's [$want]"; fi

echo "== 2. the pinned JVM: interpreted, C1, C2"
java "${small[@]}" -cp "$cp" Rows2b where > "$tmp/where.txt" 2>&1 || fail "Rows2b where: $(head -3 "$tmp/where.txt")"
if [ "$(grep -c '^where ' "$tmp/where.txt")" = 6 ] && [ "$(awk '{ print $3 }' "$tmp/where.txt" | LC_ALL=C sort -u)" = "$jar" ] \
   && unzip -p "$jar" META-INF/MANIFEST.MF | tr -d '\r' | grep -qx 'Implementation-Version: 2.4.20'; then
  ok "the six Kotlin classes of the rows come from the install's kotlin-stdlib-2.4.20.jar ($(sha256sum "$jar" | cut -c1-16))"
else cat "$tmp/where.txt"; fail "the Kotlin rows' classes do not all come from the install's kotlin-stdlib-2.4.20.jar"; fi
java -Xint "${small[@]}" -cp "$cp" Rows2b run "$tmp/cases.txt" > "$tmp/jvm.txt" 2> "$tmp/jvm-int.err" || fail "Rows2b run -Xint: $(head -3 "$tmp/jvm-int.err")"
java -XX:TieredStopAtLevel=1 "${small[@]}" -cp "$cp" Rows2b run "$tmp/cases.txt" warm > "$tmp/jvm-c1.txt" 2> "$tmp/jvm-c1.err" || fail "Rows2b run (C1): $(head -3 "$tmp/jvm-c1.err")"
# C2 only, compiled before the cases run (-Xbatch), with exception paths compiled rather than trapped
java -XX:-TieredCompilation -Xbatch -XX:PerMethodTrapLimit=0 -XX:PerBytecodeTrapLimit=0 "${small[@]}" -cp "$cp" Rows2b run "$tmp/cases.txt" warm > "$tmp/jvm-c2.txt" 2> "$tmp/jvm-c2.err" || fail "Rows2b run (C2): $(head -3 "$tmp/jvm-c2.err")"
if [ "$(grep -c ' => ' "$tmp/jvm.txt")" = "$ncases" ] && cmp -s "$tmp/jvm.txt" "$tmp/jvm-c1.txt" && cmp -s "$tmp/jvm.txt" "$tmp/jvm-c2.txt"; then
  ok "the JVM answers every case the same interpreted, by C1 and by C2 after warming ($(grep -c ' => throws ' "$tmp/jvm.txt") exceptions)"
else diff "$tmp/jvm.txt" "$tmp/jvm-c2.txt" | head -4; diff "$tmp/jvm.txt" "$tmp/jvm-c1.txt" | head -4; fail "the JVM's answers differ between -Xint, C1 and C2, or do not cover every case"; fi

echo "== 3. the compiled models against the JVM"
leanargs=("$here/tools/Run2b.lean")
if leanrun env ACHATES_REVIEW_CASES="$tmp/cases.txt" ACHATES_REVIEW_OUT="$tmp/lean.txt" > "$tmp/lean.log" 2>&1 \
   && ! grep -qE '(^|: )(error|warning)' "$tmp/lean.log" && [ "$(grep -c ' => ' "$tmp/lean.txt")" = "$ncases" ] && ! grep -q ' => no such case$' "$tmp/lean.txt"; then
  if cmp -s "$tmp/jvm.txt" "$tmp/lean.txt"; then
    ok "the fourteen models answer all $ncases cases as the JVM does ($(grep -c ' => ok ' "$tmp/lean.txt") values, $(grep -c ' => throws ' "$tmp/lean.txt") ArithmeticExceptions with their chain)"
    nplants=0
    while read -r _ name op n first; do
      nplants=$((nplants + 1))
      if [ "$n" -gt 0 ]; then ok "power: plant $name ($op) changes $n answers, first: $first"; else fail "power: plant $name ($op) changes no answer"; fi
    done < "$tmp/lean.txt.plants"
    [ "$nplants" -ge 31 ] || fail "power: $nplants plants, 31 at the review"
  else diff "$tmp/jvm.txt" "$tmp/lean.txt" | head -10; fail "the models differ from the JVM on $(diff "$tmp/jvm.txt" "$tmp/lean.txt" | grep -c '^>') cases"; fi
else head -10 "$tmp/lean.log"; fail "tools/Run2b.lean did not answer every case ($(grep -c ' => ' "$tmp/lean.txt" 2>/dev/null) of $ncases)"; fi

echo "== 4. the kernel on the .real definitions"
if [ "$deep" = 1 ]; then cp "$tmp/jvm.txt" "$tmp/kernel-in.txt"; else awk '{ c[$1]++; if (c[$1] <= 900) print }' "$tmp/jvm.txt" > "$tmp/kernel-in.txt"; fi
nk="$(grep -c . "$tmp/kernel-in.txt")"
leanargs=("$here/tools/Kernel2b.lean")
leanrun env ACHATES_REVIEW_KERNEL="$tmp/kernel-in.txt" > "$tmp/kernel.txt" 2>&1
if ! grep -qE '(^|: )(error|warning)|kernel FAILED' "$tmp/kernel.txt" && [ "$(grep -c '^kernel ok ' "$tmp/kernel.txt")" = 14 ] \
   && [ "$(awk '/^kernel ok / { s += $3 } END { print s + 0 }' "$tmp/kernel.txt")" = "$nk" ]; then
  ok "the kernel equates each .real on $nk cases with the JVM's answer"
else grep -E 'FAILED|error' "$tmp/kernel.txt" | head -5; fail "the kernel on $nk cases: $(grep -c '^kernel FAILED' "$tmp/kernel.txt") failed"; fi
{ grep -m1 '^jdk_integer_divide_unsigned 7 2 => ok 3$' "$tmp/jvm.txt" | sed 's/ok 3$/ok 4/'
  grep -m1 '^jdk_long_remainder_unsigned 7 0 => throws ' "$tmp/jvm.txt" | sed 's/ < java.lang.RuntimeException//'
  grep -m1 '^kotlin_ulong_compare 0 1 => ok -1$' "$tmp/jvm.txt" | sed 's/ok -1$/ok 1/'
  grep -m1 '^kotlin_ushort_constructor -1 => ok -1$' "$tmp/jvm.txt"; } > "$tmp/kernel-plant.txt"
leanrun env ACHATES_REVIEW_KERNEL="$tmp/kernel-plant.txt" > "$tmp/kernel-plant.out" 2>&1
if [ "$(grep -c . "$tmp/kernel-plant.txt")" = 4 ] && [ "$(grep -c '^kernel FAILED ' "$tmp/kernel-plant.out")" = 3 ] \
   && grep -q 'does not equate 3 case' "$tmp/kernel-plant.out" && grep -q '^kernel ok 1 kotlin_ushort_constructor$' "$tmp/kernel-plant.out"; then
  ok "power: three changed answers (a quotient, an exception chain without RuntimeException, a comparison) each fail in the kernel"
else cat "$tmp/kernel-plant.out" | head -8; fail "power: the kernel check of three changed answers"; fi

echo "== 5. the types of naming.md's M6 table"
if python3 "$here/tools/types2b.py" "$root/docs/naming.md" lean > "$tmp/Types.lean" 2> "$tmp/types-py.txt"; then
  leanargs=("$tmp/Types.lean"); leanrun > "$tmp/types.txt" 2>&1
  if ! grep -qE '(^|: )(error|warning)' "$tmp/types.txt" && [ "$(grep -c '^type ok ' "$tmp/types.txt")" = 14 ]; then
    ok "the fourteen models' declared types are naming.md's table's, binder annotations included"
  else grep -E 'error' "$tmp/types.txt" | head -5; fail "the declared types against naming.md's table ($(grep -c '^type ok ' "$tmp/types.txt") of 14 ok)"; fi
else cat "$tmp/types-py.txt"; fail "tools/types2b.py cannot read naming.md's M6 table"; fi
planted=(Jdk.Kotlin.ubyteConstructor:widen Jdk.Kotlin.ushortConstructor:widen Jdk.Long.compareUnsigned:result Jdk.Integer.toUnsignedLong:result Jdk.Kotlin.ulongCompare:result)
args=(); for p in "${planted[@]}"; do args+=(--plant "$p"); done
python3 "$here/tools/types2b.py" "$root/docs/naming.md" lean "${args[@]}" > "$tmp/TypesPlant.lean"
leanargs=("$tmp/TypesPlant.lean"); leanrun > "$tmp/types-plant.txt" 2>&1
named=0
for p in "${planted[@]}"; do grep -qE ": error: ${p%%:*}: declared " "$tmp/types-plant.txt" && named=$((named + 1)); done
if [ "$named" = 5 ] && [ "$(grep -c ': error' "$tmp/types-plant.txt")" = 5 ] && [ "$(grep -c '^type ok ' "$tmp/types-plant.txt")" = 9 ]; then
  ok "power: the five planted wrong types are each named, and the nine other rows still pass"
else grep -E 'error' "$tmp/types-plant.txt" | head -6; fail "power: $named of the five planted wrong types named"; fi

echo "== 6. section 4's table on every input"
leanargs=("$here/tools/Meaning2b.lean"); leanrun > "$tmp/meaning.txt" 2>&1; rc=$?
if [ "$rc" = 0 ] && [ ! -s "$tmp/meaning.txt" ]; then ok "each .real is its row of section 4 on every input (fourteen theorems, no message)"
else head -10 "$tmp/meaning.txt"; fail "tools/Meaning2b.lean: exit $rc, $(grep -c . "$tmp/meaning.txt") lines of messages"; fi
python3 - "$here/tools/Meaning2b.lean" "$tmp/MeaningPlant.lean" <<'EOF'
import sys
s = open(sys.argv[1], encoding="utf-8").read()
def plant(s, thm, old, new):
    i = s.index("theorem " + thm + " ")
    j = s.index("theorem ", i + 1)
    assert old in s[i:j], thm
    return s[:i] + s[i:j].replace(old, new) + s[j:]
s = plant(s, "kotlin_compare_i", "x.toInt < y.toInt", "x.toNat < y.toNat")
s = plant(s, "kotlin_uintCompare", "x.toNat < y.toNat", "x.toInt < y.toInt")
open(sys.argv[2], "w", encoding="utf-8").write(s)
EOF
leanargs=("$tmp/MeaningPlant.lean"); leanrun > "$tmp/meaning-plant.txt" 2>&1
lines="$(sed -n 's/^.*MeaningPlant.lean:\([0-9]*\):[0-9]*: error.*/\1/p' "$tmp/meaning-plant.txt" | tr '\n' ' ')"
# the theorem each error line falls in: the last `theorem` line at or before it
where="$(for l in $lines; do awk -v l="$l" 'NR <= l && /^theorem / { t = $2 } END { print t }' "$tmp/MeaningPlant.lean"; done | tr '\n' ' ')"
if [ "$(grep -c ': error' "$tmp/meaning-plant.txt")" = 2 ] && [ "$where" = "kotlin_compare_i kotlin_uintCompare " ]; then
  ok "power: Intrinsics.compare read as unsigned and uintCompare read as signed each fail at their own theorem ($where)"
else grep -E 'error' "$tmp/meaning-plant.txt" | head -4; fail "power: the two planted readings of section 4 (errors in [$where])"; fi

echo "M6-T2b review: $fails failed$([ "$deep" = 1 ] && echo ' (--deep: the larger cases and the kernel on every case)')"
if [ "$fails" = 0 ]; then echo "M6-T2b review fixtures: all ok"; else echo "M6-T2b review fixtures: FAILED" >&2; exit 1; fi
