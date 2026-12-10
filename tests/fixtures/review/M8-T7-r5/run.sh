#!/usr/bin/env bash
# Two statement-check regressions. Lean probes are ignored by the bytecode
# fixture format (docs/fixture-format.md §1); no achates-fixture header applies.
# No timeout or timing assertion. All copies and logs stay under build/.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-$here/../../../..}" && pwd)"
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m8-t7-r5-fixtures.XXXXXX")" || exit 2
fails=0
mkdir -p "$work/scan/lean/ProofRegression"
cp "$here/Interpolation.lean" "$work/scan/lean/ProofRegression/Interpolation.lean"
bash "$root/scripts/check-proof-statements.sh" --scan --root "$work/scan" > "$work/scan.log" 2>&1
rc=$?
if [ "$rc" = 1 ] && grep -q 'REFUSED' "$work/scan.log"; then
  echo 'F1: ok: interpolated tactic refused before a build'
else
  echo "F1: FAIL: source scan returned $rc for a tactic inside string interpolation"
  fails=$((fails + 1))
fi
# Check the real module enumeration, not a fabricated listing. The suite holds one
# model, the generated AlgoGcdIter (its five products and SOURCE as the repository
# keeps them, and the two goldens SOURCE names, for scripts/proof-models.sh --check),
# and nothing else: the root theorem is the only statement.
mkdir -p "$work/root/docs/promise"
cp -a "$root/lean" "$work/root/lean"
rm -rf "$work/root/lean/ProofRegression"
model=lean/ProofRegression/Models/java/tricky/AlgoGcdIter
mkdir -p "$work/root/$model"
cp -a "$root/$model/." "$work/root/$model/"
for g in $(sed -n 's/^[a-z]* //p' "$root/$model/SOURCE"); do
  mkdir -p "$work/root/$(dirname "$g")" && cp "$root/$g" "$work/root/$g"
done
cp "$here/RootVacuous.lean" "$work/root/lean/ProofRegression.lean"
printf 'import ProofRegression\n' > "$work/root/lean/ProofRegression/Leaf.lean"
cp "$root/docs/promise/proof-templates.md" "$work/root/docs/promise/"
bash "$root/scripts/check-proof-statements.sh" --root "$work/root" > "$work/root.log" 2>&1
rc=$?
if [ "$rc" = 1 ] && grep -q 'rootVacuous has no witness' "$work/root.log"; then
  echo 'F2: ok: root module theorem without witness refused'
else
  echo "F2: FAIL: root module theorem without witness returned $rc"
  fails=$((fails + 1))
fi
# Positive control for the refusal: the same bytes in a child module must be
# found and refused. This distinguishes an enumeration gap from build failure.
cp "$here/RootVacuous.lean" "$work/root/lean/ProofRegression/ChildControl.lean"
printf 'import AchatesProof\n' > "$work/root/lean/ProofRegression.lean"
bash "$root/scripts/check-proof-statements.sh" --root "$work/root" > "$work/control.log" 2>&1
rc=$?
if [ "$rc" = 1 ] && grep -q 'rootVacuous has no witness' "$work/control.log"; then
  echo 'control: ok: child module theorem without witness refused'
else
  echo "control: FAIL: expected missing-witness refusal, got $rc"
  fails=$((fails + 1))
fi
printf 'M8-T7-r5: %s failure(s); logs: %s\n' "$fails" "$work"
[ "$fails" = 0 ]
