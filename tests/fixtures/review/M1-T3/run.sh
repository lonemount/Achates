#!/usr/bin/env bash
# Reviewer fixtures for M1-T3 (AchatesExec: int/long operations, booleans, JResult, JExn).
# Usage, from anywhere:
#   tests/fixtures/review/M1-T3/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script
# (scripts/gate.sh, review_fixtures). Needs lake and java on PATH (the agent image has both).
#
# 1. BottomSmuggle.lean against the branch's AchatesProof (the bottom check must reject a
#    definition whose bottom is provably `ok 0`); FixInstance.lean (round 2: the instance argument
#    of `Lean.Order.fix`, shapes that must be rejected and shapes that must be accepted).
# 2. RuntimeOracle.java (the JDK program of docs/notes/runtime-check.md, reproduced from the
#    D1Oracle listing in docs/notes/lean-bitvec.md plus the six bitwise lines) re-run on the JDK:
#    its output must have the sha256 the note gives, and its 26 `# checksum` lines must equal the
#    `expected` table of lean/AchatesProof/JdkGrid.lean.
# 3. RandDiff.{java,lean}: N seeded random operand pairs per operation, JDK against the
#    interpreted definitions, byte for byte; the JDK with the JIT and with -Xint must agree.
# 4. BoolRet.{java,lean}: an assembled `(I)Z` method on HotSpot (JIT, -Xint, C2 warmed) against
#    Java.toBool; a `(Z)I` method receiving a raw int, against the pinned text.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
N="${RANDDIFF_N:-2000}"

lean_run() { ( cd "$root/lean" && lake env lean "$@" ); }

if grep -n 'sorry' "$here"/*.lean; then
  echo "M1-T3 review: FAIL sorry in a fixture" >&2; fail=1
fi

# 0. Build what the fixtures import.
if ! ( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M1-T3 review: FAIL lake build AchatesExec AchatesProof" >&2; cat "$tmp/build.txt" >&2; exit 1
fi

# 1. The bottom check.
if lean_run "$here/BottomSmuggle.lean" > "$tmp/bottom.txt" 2>&1; then
  echo "M1-T3 review: BottomSmuggle.lean ok"
else
  echo "M1-T3 review: FAIL BottomSmuggle.lean:" >&2; sed "s|$here/||" "$tmp/bottom.txt" >&2; fail=1
fi

# 1b. Round 2: the instance argument of `Lean.Order.fix` (must-reject and must-accept shapes).
if lean_run "$here/FixInstance.lean" > "$tmp/fixinst.txt" 2>&1; then
  echo "M1-T3 review: FixInstance.lean ok"
else
  echo "M1-T3 review: FAIL FixInstance.lean:" >&2; sed "s|$here/||" "$tmp/fixinst.txt" >&2; fail=1
fi

# 2. The JDK oracle behind JdkGrid.lean.
if ! command -v java > /dev/null; then
  echo "M1-T3 review: FAIL java is not on PATH" >&2; exit 1
fi
mkdir -p "$tmp/oracle"
cp "$here/RuntimeOracle.java" "$tmp/oracle/"
if ( cd "$tmp/oracle" && java RuntimeOracle.java > jdk.txt 2> err.txt ); then
  sum="$(sha256sum < "$tmp/oracle/jdk.txt" | cut -d' ' -f1)"
  want="fda8b74a4044bd78f7a50b88e515bf8e65dab58a2d384e872ae31df444c077e7"
  if [ "$sum" != "$want" ]; then
    echo "M1-T3 review: FAIL RuntimeOracle output sha256 $sum, the note says $want" >&2; fail=1
  fi
  grep '^# checksum ' "$tmp/oracle/jdk.txt" | awk '{print $3, $4}' | sort > "$tmp/oracle/jdk-sums.txt"
  grep -o '("[a-z0-9]*", 0x[0-9a-f]*#64)' "$root/lean/AchatesProof/JdkGrid.lean" \
    | sed -E 's/\("([a-z0-9]*)", (0x[0-9a-f]*)#64\)/\1 \2/' | sort > "$tmp/oracle/lean-sums.txt"
  n="$(wc -l < "$tmp/oracle/lean-sums.txt")"
  if [ "$n" != 26 ]; then
    echo "M1-T3 review: FAIL expected 26 checksums in JdkGrid.lean, found $n" >&2; fail=1
  fi
  # Every pinned checksum must be one the JDK printed, for the same operation.
  if missing="$(comm -13 "$tmp/oracle/jdk-sums.txt" "$tmp/oracle/lean-sums.txt")" && [ -z "$missing" ]; then
    echo "M1-T3 review: JdkGrid.lean's 26 checksums are the JDK's (oracle sha256 ${sum:0:16}…)"
  else
    echo "M1-T3 review: FAIL checksums in JdkGrid.lean the JDK did not print:" >&2; echo "$missing" >&2; fail=1
  fi
else
  echo "M1-T3 review: FAIL RuntimeOracle.java did not run:" >&2; cat "$tmp/oracle/err.txt" >&2; fail=1
fi

# 3. Random differential.
mkdir -p "$tmp/rd"
if javac -d "$tmp/rd" "$here/RandDiff.java" > "$tmp/rd/javac.txt" 2>&1 \
   && java -cp "$tmp/rd" RandDiff "$N" > "$tmp/rd/jdk.txt" \
   && java -Xint -cp "$tmp/rd" RandDiff "$N" > "$tmp/rd/jdk-int.txt"; then
  if ! cmp -s "$tmp/rd/jdk.txt" "$tmp/rd/jdk-int.txt"; then
    echo "M1-T3 review: FAIL RandDiff: the JIT and -Xint disagree" >&2; fail=1
  fi
  if lean_run --run "$here/RandDiff.lean" "$N" > "$tmp/rd/lean.txt" 2> "$tmp/rd/lean-err.txt"; then
    if cmp -s "$tmp/rd/jdk.txt" "$tmp/rd/lean.txt"; then
      echo "M1-T3 review: RandDiff $(wc -l < "$tmp/rd/jdk.txt") rows identical (N=$N per operation)"
    else
      echo "M1-T3 review: FAIL RandDiff rows differ between the JDK and AchatesExec (first lines):" >&2
      diff "$tmp/rd/jdk.txt" "$tmp/rd/lean.txt" | head -20 >&2; fail=1
    fi
  else
    echo "M1-T3 review: FAIL RandDiff.lean did not run:" >&2; cat "$tmp/rd/lean-err.txt" >&2; fail=1
  fi
else
  echo "M1-T3 review: FAIL RandDiff.java did not compile or run:" >&2; cat "$tmp/rd/javac.txt" >&2; fail=1
fi

# 4. The boolean boundary on HotSpot.
mkdir -p "$tmp/br"
cp "$here/BoolRet.java" "$tmp/br/"
exports=(--add-exports java.base/jdk.internal.org.objectweb.asm=ALL-UNNAMED)
cat > "$tmp/br/param-expected.txt" <<'EOF'
param x=0 h=0
param x=1 h=1
param x=2 h=2
param x=3 h=3
param x=-1 h=-1
param x=-2 h=-2
param x=256 h=256
param x=257 h=257
param x=65536 h=65536
param x=65537 h=65537
param x=2147483647 h=2147483647
param x=-2147483648 h=-2147483648
param x=-2147483647 h=-2147483647
EOF
if lean_run --run "$here/BoolRet.lean" > "$tmp/br/lean.txt" 2> "$tmp/br/lean-err.txt"; then
  for mode in "jit:" "int:-Xint" "c2:-XX:-TieredCompilation"; do
    name="${mode%%:*}"; flag="${mode#*:}"; warm=0
    [ "$name" = c2 ] && warm=20000
    # shellcheck disable=SC2086
    if ( cd "$tmp/br" && java $flag "${exports[@]}" BoolRet.java "$warm" > "out-$name.txt" 2> "err-$name.txt" ); then
      grep '^ret ' "$tmp/br/out-$name.txt" > "$tmp/br/ret-$name.txt"
      grep '^param ' "$tmp/br/out-$name.txt" > "$tmp/br/param-$name.txt"
      if ! cmp -s "$tmp/br/ret-$name.txt" "$tmp/br/lean.txt"; then
        echo "M1-T3 review: FAIL BoolRet ($name): a Z return on HotSpot differs from Java.toBool:" >&2
        diff "$tmp/br/ret-$name.txt" "$tmp/br/lean.txt" >&2; fail=1
      fi
      if ! cmp -s "$tmp/br/param-$name.txt" "$tmp/br/param-expected.txt"; then
        echo "M1-T3 review: FAIL BoolRet ($name): a Z parameter on HotSpot is not the raw int any more:" >&2
        diff "$tmp/br/param-$name.txt" "$tmp/br/param-expected.txt" >&2; fail=1
      fi
    else
      echo "M1-T3 review: FAIL BoolRet.java did not run ($name):" >&2; cat "$tmp/br/err-$name.txt" >&2; fail=1
    fi
  done
  echo "M1-T3 review: BoolRet checked (jit, -Xint, C2 warmed)"
else
  echo "M1-T3 review: FAIL BoolRet.lean did not run:" >&2; cat "$tmp/br/lean-err.txt" >&2; fail=1
fi

if [ "$fail" = 0 ]; then
  echo "M1-T3 review fixtures: all ok"
else
  echo "M1-T3 review fixtures: FAILED" >&2
fi
exit "$fail"
