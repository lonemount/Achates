#!/usr/bin/env bash
# Reviewer fixtures for M5-T2b (lean/AchatesExec/Jdk: the 29 sealed JDK models of docs/ir-spec.md 7.2 and docs/naming.md, "JDK models
# (M5)"; the extended scan of lean/AchatesProof/Sealed.lean). Usage, from anywhere:
#   tests/fixtures/review/M5-T2b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not judge these: the gate runs this script (scripts/gate.sh, review_fixtures). Needs lake
# (the pinned toolchain), javac and java (the pinned JDK 21) and python3; it builds lean/ when stale.
#
# The property (docs/reviews/M5-T2b.md): on every input of its row, each model gives the pinned JDK's outcome, the value or the exact
# exception class with its superclasses, `null` before every range or size, `System.arraycopy` over a saved source slice when the
# source and the destination are one array (ownership 5.2), `copyOf` padded with the element's zero; the 29 models have exactly the
# names and the types of naming.md's table; the compiled code a package runs is the models' (their `csimp` substitution).
#   1. tools/Jdk2b.java writes the cases (seed 20261009): every edge value of each scalar model (MIN, MAX, zero, every single bit,
#      rotation distances around 0, 32, 64 and negative), each array model at its six element types: arraycopy on a grid of positions
#      and counts at and around both lengths (negative, MIN, MAX, MAX - 1), nulls in each place, and the one-array call (`same`)
#      at every legal and many illegal positions; fill on empty, null and edge values; copyOf to every length around the old one,
#      zero, negative, MIN and null; then random cases of each.
#   2. The pinned JVM answers each case twice, interpreted (-Xint) and after warming each call site 20000 times under C2 only, with
#      -Xbatch and no uncommon traps (the intrinsics of IR 7.2: C2 compiles arraycopy, the array clone, min, max, abs and the six
#      counts to its own code; -XX:+PrintIntrinsics at the review); the two answers must be the same, and two claims hold on
#      it: every exception of arraycopy, fill and copyOf leaves the argument arrays as they were (IR 7.2: "every admitted exceptional
#      outcome occurs before a write"), and copyOf's result is a new array at every length (ownership 5.2, "Fresh copyOf results").
#   3. tools/Run2b.lean answers the same cases with the public models (`Jdk.<Class>.<f>`, compiled through their `csimp` theorems, as
#      a generated package runs them); its answers must be the JVM's line for line, the exception's superclass chain included.
#   4. tools/types2b.py turns naming.md's table into `#review_type` lines: each model's declared type is the table's (A_T expanded
#      as the text defines it) up to binder names, with the same binder annotations; three planted wrong types are each named.
# --deep (`make deep`, not under the gate's cap): the cases at five times the random count and a second seed, and the 15 plants of
# tools/plants2b.py, one at a time in a copy of lean/ with its build: each wrong reading of a model must change at least one answer
# of check 3 (and still answer every case), and a model written with a plain `def` must fail AchatesProof.Sealed.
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

for t in lake javac java python3; do command -v "$t" > /dev/null || { echo "M5-T2b review: FAIL $t is not on PATH" >&2; exit 1; }; done
( cd "$root/lean" && lake build AchatesExec ) > "$tmp/lake.txt" 2>&1 || { echo "M5-T2b review: FAIL lake build of lean/ failed" >&2; cat "$tmp/lake.txt" >&2; exit 1; }
# one JVM at a time, sized for one core (the container's quota inflates the CPU of parallel JVMs)
small=(-XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
javac -J-XX:TieredStopAtLevel=1 "${small[@]/#/-J}" -d "$tmp/cls" "$here/tools/Jdk2b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M5-T2b review: FAIL tools/Jdk2b.java does not compile" >&2; exit 1; }
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE

echo "== 1. the cases"
perOp=200; seeds="20261009"
[ "$deep" = 1 ] && { perOp=1000; seeds="20261009 1"; }
: > "$tmp/cases.txt"
for seed in $seeds; do java -XX:TieredStopAtLevel=1 "${small[@]}" -cp "$tmp/cls" Jdk2b cases "$seed" "$perOp" 100 >> "$tmp/cases.txt" || fail "Jdk2b cases $seed"; done
ncases="$(grep -c . "$tmp/cases.txt")"
ops="$(cut -d' ' -f1 "$tmp/cases.txt" | LC_ALL=C sort -u | tr '\n' ' ')"
want="abs_i abs_j arraycopy_b arraycopy_c arraycopy_i arraycopy_j arraycopy_s arraycopy_z copyOf_b copyOf_c copyOf_i copyOf_j copyOf_s copyOf_z fill_b fill_c fill_i fill_j fill_s fill_z integer_bitcount integer_nlz integer_ntz integer_rotl integer_rotr long_bitcount long_nlz long_ntz long_rotl long_rotr max_i max_j min_i min_j "
nsame="$(grep -c '^arraycopy_. [^ ]* [^ ]* same ' "$tmp/cases.txt")"
if [ "$ops" = "$want" ] && [ "$ncases" -ge 21000 ] && [ "$nsame" -ge 2500 ]; then ok "$ncases cases of the 34 operations (29 models, arraycopy at six types), $nsame of them one-array arraycopy calls"
else fail "the cases: $ncases (at least 21000), $nsame one-array calls (at least 2500), operations [$ops]"; fi

echo "== 2. the pinned JVM, interpreted and compiled"
java -Xint "${small[@]}" -cp "$tmp/cls" Jdk2b run "$tmp/cases.txt" > "$tmp/jvm-int.txt" 2> "$tmp/jvm-int.err" || fail "Jdk2b run -Xint: $(head -3 "$tmp/jvm-int.err")"
# C2 only, compiled before the cases run (-Xbatch), with exception paths compiled rather than trapped (the trap limits at 0: an
# uncommon trap at a call site's first exception would leave the later cases there to the interpreter until a recompilation)
java -XX:-TieredCompilation -Xbatch -XX:PerMethodTrapLimit=0 -XX:PerBytecodeTrapLimit=0 "${small[@]}" -cp "$tmp/cls" Jdk2b run "$tmp/cases.txt" warm > "$tmp/jvm-c2.txt" 2> "$tmp/jvm-c2.err" || fail "Jdk2b run (C2): $(head -3 "$tmp/jvm-c2.err")"
if cmp -s "$tmp/jvm-int.txt" "$tmp/jvm-c2.txt" && [ "$(grep -c ' => ' "$tmp/jvm-int.txt")" = "$ncases" ]; then ok "the JVM answers every case the same interpreted and compiled by C2 after warming"
else diff "$tmp/jvm-int.txt" "$tmp/jvm-c2.txt" | head -6; fail "the JVM's answers differ between -Xint and C2, or do not cover every case"; fi
while IFS= read -r l; do
  case "$l" in *": ok") ok "on the JVM: ${l#check }" ;; *) fail "on the JVM: ${l#check }" ;; esac
done < <(grep '^check ' "$tmp/jvm-int.txt")
[ "$(grep -c '^check ' "$tmp/jvm-int.txt")" = 2 ] || fail "the JVM printed $(grep -c '^check ' "$tmp/jvm-int.txt") check lines, not 2"
grep -v '^check ' "$tmp/jvm-int.txt" > "$tmp/jvm.txt"

echo "== 3. the models against the JVM"
runlean() {   # runlean <lean dir> <out>: tools/Run2b.lean on the cases against that lean/; ok when it ran clean and answered every case
  local dir="$1" out="$2"
  ( cd "$dir" && ACHATES_REVIEW_CASES="$tmp/cases.txt" ACHATES_REVIEW_OUT="$out" lake env lean -M 3500 "$here/tools/Run2b.lean" ) > "$out.log" 2>&1 \
    && ! grep -qE '(^|: )(error|warning)' "$out.log" && [ "$(grep -c ' => ' "$out")" = "$ncases" ] && ! grep -q ' => no such case$' "$out"
}
if runlean "$root/lean" "$tmp/lean.txt"; then
  if cmp -s "$tmp/jvm.txt" "$tmp/lean.txt"; then
    ok "the 29 models answer all $ncases cases as the JVM does ($(grep -c ' => ok ' "$tmp/lean.txt") values, $(grep -c ' => throws ' "$tmp/lean.txt") exceptions: $(sed -n 's/.* => throws \([^ ]*\) .*/\1/p' "$tmp/lean.txt" | sed 's/java.lang.//' | sort | uniq -c | awk '{ printf "%s%s %s", (NR > 1 ? ", " : ""), $1, $2 }'))"
  else diff "$tmp/jvm.txt" "$tmp/lean.txt" | head -10; fail "the models differ from the JVM on $(diff "$tmp/jvm.txt" "$tmp/lean.txt" | grep -c '^>') cases"; fi
else head -10 "$tmp/lean.txt.log"; fail "tools/Run2b.lean did not answer every case ($(grep -c ' => ' "$tmp/lean.txt" 2>/dev/null) of $ncases)"; fi

echo "== 4. the types of naming.md's JDK table"
if python3 "$here/tools/types2b.py" "$root/docs/naming.md" > "$tmp/Types.lean" 2> "$tmp/types-py.txt" \
   && ( cd "$root/lean" && lake env lean -M 3500 "$tmp/Types.lean" ) > "$tmp/types.txt" 2>&1 \
   && ! grep -qE '(^|: )(error|warning)' "$tmp/types.txt" && [ "$(grep -c '^type ok ' "$tmp/types.txt")" = 29 ]; then
  ok "the 29 models' declared types are naming.md's table's, binder annotations included"
else cat "$tmp/types-py.txt"; grep -E 'error' "$tmp/types.txt" | head -5; fail "the declared types against naming.md's table ($(grep -c '^type ok ' "$tmp/types.txt") of 29 ok)"; fi
for p in Jdk.System.arraycopy Jdk.System.arraycopy:explicit Jdk.Arrays.fill_c; do
  python3 "$here/tools/types2b.py" "$root/docs/naming.md" --plant "$p" > "$tmp/TypesPlant.lean"
  ( cd "$root/lean" && lake env lean -M 3500 "$tmp/TypesPlant.lean" ) > "$tmp/types-plant.txt" 2>&1
  if grep -qE ": error: ${p%%:*}: declared " "$tmp/types-plant.txt" && [ "$(grep -c ': error' "$tmp/types-plant.txt")" = 1 ]; then ok "power: the planted wrong type of $p is named"
  else grep -E 'error' "$tmp/types-plant.txt" | head -3; fail "power: the planted wrong type of $p is not named alone"; fi
done

if [ "$deep" = 1 ]; then
  echo "== deep. wrong readings of the models in a copy of lean/ (tools/plants2b.py)"
  copy="$tmp/plant/lean"; mkdir -p "$copy"
  ( cd "$root/lean" && tar -cf - . ) | ( cd "$copy" && tar -xf - )
  n=0
  for p in $(python3 "$here/tools/plants2b.py" list); do
    n=$((n + 1))
    cp "$root"/lean/AchatesExec/Jdk/*.lean "$copy/AchatesExec/Jdk/"
    python3 "$here/tools/plants2b.py" apply "$copy" "$p" || { fail "deep: could not plant $p"; continue; }
    if [ "$p" = sealed-abs_j ]; then
      if ( cd "$copy" && lake build AchatesProof.Sealed ) > "$tmp/plant-$p.txt" 2>&1; then fail "deep: $p: AchatesProof.Sealed builds with Jdk.Math.abs_j a plain def"
      elif grep -q 'Jdk.Math.abs_j: no opaque holder' "$tmp/plant-$p.txt"; then ok "deep: $p: AchatesProof.Sealed names Jdk.Math.abs_j, a plain def"
      else grep -E 'error' "$tmp/plant-$p.txt" | head -3; fail "deep: $p: AchatesProof.Sealed fails without naming Jdk.Math.abs_j"; fi
      continue
    fi
    if ! ( cd "$copy" && lake build AchatesExec ) > "$tmp/plant-$p.txt" 2>&1; then tail -5 "$tmp/plant-$p.txt"; fail "deep: $p: the copy does not build"; continue; fi
    if ! runlean "$copy" "$tmp/plant-$p.out"; then head -5 "$tmp/plant-$p.out.log"; fail "deep: $p: the copy did not answer every case (an error is not a caught plant)"
    elif cmp -s "$tmp/jvm.txt" "$tmp/plant-$p.out"; then fail "deep: $p: check 3 does not see it"
    else ok "deep: $p: check 3 sees it ($(diff "$tmp/jvm.txt" "$tmp/plant-$p.out" | grep -c '^>') cases differ, first: $(diff "$tmp/jvm.txt" "$tmp/plant-$p.out" | grep -m1 '^>' | cut -c3-140))"; fi
  done
  [ "$n" -ge 15 ] || fail "deep: $n plants, 15 at the review"
fi

echo "M5-T2b review: $fails failed$([ "$deep" = 1 ] && echo ' (--deep: the plants ran)')"
if [ "$fails" = 0 ]; then echo "M5-T2b review fixtures: all ok"; else echo "M5-T2b review fixtures: FAILED" >&2; exit 1; fi
