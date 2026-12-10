#!/usr/bin/env bash
# Reviewer check for M0-T4 (D1 spike). Stands in for `achates evidence`, which exists from M3.
#   bash tests/fixtures/review/M0-T4/check.sh
# 1. Compiles and runs D1Edge.java on the pinned JDK (JIT and -Xint must agree).
# 2. Elaborates the spike's definitions (lean/Spikes/D1.lean minus its `main`) followed by
#    D1Edge.lean: its #guards and `decide` examples must all pass.
# 3. Runs the same file: its `main` prints the grid of D1Edge.java from the D1 definitions, which
#    must be byte-identical with the JDK's output.
# 4. Elaborates the definitions followed by OracleWord.lean (the spike's oracle encoding).
# Exit 0 only if 1–4 all pass; each failure is reported.
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
top="$(cd "$here/../../../.." && pwd)"
bash "$top/scripts/lake.sh" --root "$top" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0

mkdir -p "$tmp/j"
javac -d "$tmp/j" "$here/D1Edge.java" || exit 1
java -cp "$tmp/j" review.D1Edge > "$tmp/jdk.txt" || exit 1
java -Xint -cp "$tmp/j" review.D1Edge > "$tmp/jdk-int.txt" || exit 1
cmp "$tmp/jdk.txt" "$tmp/jdk-int.txt" || exit 1

{ grep -v '^def main : IO Unit := D1.printGrid$' "$top/lean/Spikes/D1.lean"; cat "$here/D1Edge.lean"; } > "$tmp/D1Edge.lean"
if ( cd "$top/lean" && lake env lean "$tmp/D1Edge.lean" ) > "$tmp/elab.txt" 2>&1; then
  echo "M0-T4 review fixture: guards and examples pass"
else
  echo "M0-T4 review fixture: a guard or example FAILS:" >&2
  grep -v 'depends on axioms\|does not depend' "$tmp/elab.txt" | sed "s|$tmp/||" >&2
  fail=1
fi

( cd "$top/lean" && lake env lean --run "$tmp/D1Edge.lean" ) 2>/dev/null \
  | grep -v 'depends on axioms\|does not depend' > "$tmp/lean.txt"
if cmp -s "$tmp/lean.txt" "$tmp/jdk.txt"; then
  echo "M0-T4 review fixture: $(wc -l < "$tmp/jdk.txt") grid rows identical (sha256 $(sha256sum < "$tmp/jdk.txt" | cut -c1-16)…)"
else
  echo "M0-T4 review fixture: grid rows DIFFER between Lean and the JDK (first lines):" >&2
  diff "$tmp/lean.txt" "$tmp/jdk.txt" | head -20 >&2
  fail=1
fi
{ grep -v '^def main : IO Unit := D1.printGrid$' "$top/lean/Spikes/D1.lean"; cat "$here/OracleWord.lean"; } > "$tmp/OracleWord.lean"
if ( cd "$top/lean" && lake env lean "$tmp/OracleWord.lean" ) > "$tmp/elab2.txt" 2>&1; then
  echo "M0-T4 review fixture: oracle-encoding guards pass"
else
  echo "M0-T4 review fixture: an oracle-encoding guard FAILS:" >&2
  grep -v 'depends on axioms\|does not depend' "$tmp/elab2.txt" | sed "s|$tmp/||" >&2
  fail=1
fi
exit "$fail"
