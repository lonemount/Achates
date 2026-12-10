#!/usr/bin/env bash
# Reviewer fixtures for M2-T3a (AchatesExec: lcmp and the six int comparisons; the fixpoint check on
# generated code: root shape, module scan, opaque constants).
# Usage, from anywhere:
#   tests/fixtures/review/M2-T3a/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script
# (scripts/gate.sh, review_fixtures). Needs lake and java on PATH (the agent image has both).
#
# 1. CmpOracle.java (the JDK program of docs/notes/comparisons.md) re-run in three JIT modes: the
#    three outputs must be identical, have the sha256 the note gives, and the 13 `# checksum` lines
#    must equal the 13 pinned in lean/AchatesProof/JdkGridCmp.lean (exactly 13 there).
# 2. RandCmp.{java,lean}: N seeded random operand rows per row kind (27 kinds: the raw instructions
#    assembled with the JDK's ASM, on random, same-low-32-bit, near and small operands), the JDK
#    against the Lean definitions, byte for byte; the JIT, -Xint and C2 warmed must agree.
# 3. lean/ReviewM2T3a/Shapes.lean compiled to an olean and scanned as an imported module
#    (CheckShapes.lean): every shape partial_fixpoint makes is accepted, the counts are pinned
#    (20 lines, 19 functions: one line gives none).
# 4. lean/ReviewM2T3a/{Consts,Funs}.lean, a package shaped like a generated one whose loops with a
#    bottom other than div are in Consts, which Funs imports. CheckFunsOnly.lean (the recipe of
#    docs/naming.md: `#assert_all_jresult_fixpoints_in Funs`) MUST FAIL at its #assert line: Funs
#    holds a member of a bad block (bottom ok 0, proved) that the scan counts and never checks.
#    CheckAll.lean (every module named) must fail at its #assert line too.
# 5. (round 2) lean/ReviewM2T3a/{Strays,BadBlock2,BadStrays}.lean scanned by CheckStrays.lean: the
#    stray rule (a member whose block is not scanned is checked through its block) on hand-written
#    members of good and trapped blocks, in the application form and the projection form; the counts
#    `F` makes of them (above the number of `partial_fixpoint` lines; doubled by a repeated module
#    name). Every #guard_msgs must hold (exit 0).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
N="${RANDCMP_N:-2000}"
exports=(--add-exports java.base/jdk.internal.org.objectweb.asm=ALL-UNNAMED)

lean_run() { ( cd "$root/lean" && lake env lean "$@" ); }
# A review module compiled to an olean under $tmp/olean; lake env appends $LEAN_PATH after its own.
lean_mod() { ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean -R "$here/lean" -o "$tmp/olean/ReviewM2T3a/$1.olean" "$here/lean/ReviewM2T3a/$1.lean" ); }
lean_chk() { ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean "$here/lean/ReviewM2T3a/$1.lean" ); }
assert_line() { grep -n '^#assert_all_jresult_fixpoints_in' "$here/lean/ReviewM2T3a/$1.lean" | head -1 | cut -d: -f1; }

if grep -n 'sorry' "$here"/*.lean "$here"/lean/ReviewM2T3a/*.lean; then
  echo "M2-T3a review: FAIL sorry in a fixture" >&2; fail=1
fi

# 0. Build what the fixtures import.
if ! ( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M2-T3a review: FAIL lake build AchatesExec AchatesProof" >&2; cat "$tmp/build.txt" >&2; exit 1
fi
if ! command -v java > /dev/null; then
  echo "M2-T3a review: FAIL java is not on PATH" >&2; exit 1
fi

# 1. The JDK oracle behind JdkGridCmp.lean, in three JIT modes.
mkdir -p "$tmp/oracle"; cp "$here/CmpOracle.java" "$tmp/oracle/"
want="67e71ebda89d0bf9e8c4d4f4a334ebed7432200bece2042b660d1ca80668c361"
ok=1
for mode in "jit:" "int:-Xint" "c2:-XX:-TieredCompilation"; do
  name="${mode%%:*}"; flag="${mode#*:}"; warm=""
  [ "$name" = c2 ] && warm=30000
  # shellcheck disable=SC2086
  if ! ( cd "$tmp/oracle" && java $flag "${exports[@]}" CmpOracle.java $warm > "out-$name.txt" 2> "err-$name.txt" ); then
    echo "M2-T3a review: FAIL CmpOracle.java did not run ($name):" >&2; cat "$tmp/oracle/err-$name.txt" >&2; ok=0
  fi
done
if [ "$ok" = 1 ]; then
  if ! cmp -s "$tmp/oracle/out-jit.txt" "$tmp/oracle/out-int.txt" || ! cmp -s "$tmp/oracle/out-jit.txt" "$tmp/oracle/out-c2.txt"; then
    echo "M2-T3a review: FAIL CmpOracle: the JIT, -Xint and C2 outputs differ" >&2; fail=1
  fi
  sum="$(sha256sum < "$tmp/oracle/out-jit.txt" | cut -d' ' -f1)"
  if [ "$sum" != "$want" ]; then
    echo "M2-T3a review: FAIL CmpOracle output sha256 $sum, the note says $want" >&2; fail=1
  fi
  grep '^# checksum ' "$tmp/oracle/out-jit.txt" | awk '{print $3, $4}' | sort > "$tmp/oracle/jdk-sums.txt"
  grep -o '("[a-z_0-9]*", 0x[0-9a-f]*#64)' "$root/lean/AchatesProof/JdkGridCmp.lean" \
    | sed -E 's/\("([a-z_0-9]*)", (0x[0-9a-f]*)#64\)/\1 \2/' | sort > "$tmp/oracle/lean-sums.txt"
  n="$(wc -l < "$tmp/oracle/lean-sums.txt")"
  if [ "$n" != 13 ]; then
    echo "M2-T3a review: FAIL expected 13 checksums in JdkGridCmp.lean, found $n" >&2; fail=1
  fi
  if diff "$tmp/oracle/jdk-sums.txt" "$tmp/oracle/lean-sums.txt" > "$tmp/oracle/diff.txt"; then
    echo "M2-T3a review: JdkGridCmp.lean's 13 checksums are the JDK's (oracle sha256 ${sum:0:16}…, three JIT modes identical)"
  else
    echo "M2-T3a review: FAIL checksums in JdkGridCmp.lean differ from the JDK's:" >&2; cat "$tmp/oracle/diff.txt" >&2; fail=1
  fi
else
  fail=1
fi

# 2. Random differential on the raw instructions.
mkdir -p "$tmp/rd"; cp "$here/RandCmp.java" "$tmp/rd/"
if ( cd "$tmp/rd" && java "${exports[@]}" RandCmp.java "$N" > jdk.txt 2> err.txt \
     && java -Xint "${exports[@]}" RandCmp.java "$N" > jdk-int.txt 2>> err.txt \
     && java -XX:-TieredCompilation "${exports[@]}" RandCmp.java "$N" 20000 > jdk-c2.txt 2>> err.txt ); then
  if ! cmp -s "$tmp/rd/jdk.txt" "$tmp/rd/jdk-int.txt" || ! cmp -s "$tmp/rd/jdk.txt" "$tmp/rd/jdk-c2.txt"; then
    echo "M2-T3a review: FAIL RandCmp: the JIT, -Xint and C2 disagree" >&2; fail=1
  fi
  if lean_run --run "$here/RandCmp.lean" "$N" > "$tmp/rd/lean.txt" 2> "$tmp/rd/lean-err.txt"; then
    if cmp -s "$tmp/rd/jdk.txt" "$tmp/rd/lean.txt"; then
      echo "M2-T3a review: RandCmp $(wc -l < "$tmp/rd/jdk.txt") rows identical (N=$N per row kind)"
    else
      echo "M2-T3a review: FAIL RandCmp rows differ between the JDK and AchatesExec (first lines):" >&2
      diff "$tmp/rd/jdk.txt" "$tmp/rd/lean.txt" | head -20 >&2; fail=1
    fi
  else
    echo "M2-T3a review: FAIL RandCmp.lean did not run:" >&2; cat "$tmp/rd/lean-err.txt" >&2; fail=1
  fi
else
  echo "M2-T3a review: FAIL RandCmp.java did not run:" >&2; cat "$tmp/rd/err.txt" >&2; fail=1
fi

# 3. The shapes partial_fixpoint makes, scanned as an imported module.
mkdir -p "$tmp/olean/ReviewM2T3a"
if lean_mod Shapes > "$tmp/shapes.txt" 2>&1 && lean_chk CheckShapes > "$tmp/checkshapes.txt" 2>&1; then
  echo "M2-T3a review: Shapes.lean accepted with the pinned counts (CheckShapes.lean ok)"
else
  echo "M2-T3a review: FAIL Shapes.lean / CheckShapes.lean:" >&2
  sed "s|$here/||" "$tmp/shapes.txt" "$tmp/checkshapes.txt" >&2; fail=1
fi

# 4. The package whose bad loops are in Consts: the scan of Funs alone must reject it.
if lean_mod Consts > "$tmp/consts.txt" 2>&1 && lean_mod Funs > "$tmp/funs.txt" 2>&1; then
  for chk in CheckFunsOnly CheckAll; do
    line="$(assert_line "$chk")"
    lean_chk "$chk" > "$tmp/$chk.txt" 2>&1
    if grep -q "$chk.lean:$line:[0-9]*: error" "$tmp/$chk.txt"; then
      echo "M2-T3a review: $chk.lean rejected the package, as it must"
    else
      echo "M2-T3a review: FAIL $chk.lean: the scan accepted a module with a loop whose bottom is ok 0 (Funs.spin_ok):" >&2
      sed "s|$here/||" "$tmp/$chk.txt" >&2; fail=1
    fi
  done
else
  echo "M2-T3a review: FAIL Consts.lean / Funs.lean did not compile:" >&2
  sed "s|$here/||" "$tmp/consts.txt" "$tmp/funs.txt" >&2; fail=1
fi

# 5. The strays (round 2): hand-written members of blocks in modules of their own.
if lean_mod Strays > "$tmp/strays.txt" 2>&1 && lean_mod BadBlock2 > "$tmp/badblock2.txt" 2>&1 \
   && lean_mod BadStrays > "$tmp/badstrays.txt" 2>&1 && lean_chk CheckStrays > "$tmp/checkstrays.txt" 2>&1; then
  echo "M2-T3a review: CheckStrays.lean's pins hold (strays checked through their block; counts as pinned)"
else
  echo "M2-T3a review: FAIL Strays / BadBlock2 / BadStrays / CheckStrays.lean:" >&2
  sed "s|$here/||" "$tmp/strays.txt" "$tmp/badblock2.txt" "$tmp/badstrays.txt" "$tmp/checkstrays.txt" >&2; fail=1
fi

if [ "$fail" = 0 ]; then
  echo "M2-T3a review fixtures: all ok"
else
  echo "M2-T3a review fixtures: FAILED" >&2
fi
exit "$fail"
