#!/usr/bin/env bash
# The plants of M8-T5m, item 5 (plan/M8-tasks.md on branch M8-T5), each added to a copy of the three-prover snapshot in turn and `scripts/proofs.sh --root <copy>` run (what `make proofs` runs; the scripts are this checkout's, not the copy's):
#   docs/notes/m8-t5m/plants.sh <snapshot root> <work dir>     (<snapshot root>: docs/notes/m8-t5m/snapshot.sh's tree; <work dir> must not exist)
# The reviews' files are read with `git show M8-T5:<path>` (the branch they are on), so this needs that branch, and the scripts are this checkout's.
# Each plant prints: the file(s) added, the exit status, the step it stopped at (the last `== <n>.` line), and its first refusal lines.
set -uo pipefail
snap="$(cd "$1" && pwd)"; [ ! -e "$2" ] || { echo "plants: $2 exists" >&2; exit 2; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
mkdir -p "$2"; work="$(cd "$2" && pwd)"
rev() { git -C "$here" show "M8-T5:tests/fixtures/review/$1"; }
n=0
run() { # run <what> ; the tree is $t, prepared by the caller
  local what="$1" rc last
  ACHATES_CLI="$here/bin/achates" bash "$here/scripts/proofs.sh" --root "$t" > "$t/plant.log" 2>&1; rc=$?
  last="$(grep -E '^== [0-9]\.' "$t/plant.log" | tail -1)"
  printf '\n### %s\nproofs.sh: exit %s; last step: %s\n' "$what" "$rc" "${last:-none}"
  grep -E 'REFUSED|FAIL|has no witness|^proofs:|^check-proof-statements: ok|^audit-axioms: (ok|REFUSED)|^scan_sources:' "$t/plant.log" | grep -v '^audit-axioms: ok$' | cut -c1-250 | head -6
  if grep -qE '== 5\.' "$t/plant.log"; then echo "(the suite was built: step 5 ran)"; else echo "(no step 5: nothing of the suite was built)"; fi
}
fresh() { n=$((n + 1)); t="$work/p$n"; cp -a "$snap" "$t"; rm -f "$t/build/proofs/listing.key"; }
L="$here/lean/ProofRegression/Models/java/tricky/AlgoGcdIter/Funs.lean"; : "$L"

fresh; rev M8-T7-r5/Interpolation.lean > "$t/lean/ProofRegression/Interpolation.lean"
run "the second opinion's Interpolation.lean as given (tests/fixtures/review/M8-T7-r5/Interpolation.lean)"
fresh; { echo 'import AchatesProof'; rev M8-T7-r5/Interpolation.lean | sed 1d; } > "$t/lean/ProofRegression/Interpolation.lean"
run "Interpolation.lean with its import Lean replaced by import AchatesProof (so that its body is parsed)"

fresh; rev M8-T7-r5/RootVacuous.lean > "$t/lean/ProofRegression.lean"; rev M8-T7-r5/Model.lean > "$t/lean/ProofRegression/Models/Funs.lean"; printf 'import ProofRegression\n' > "$t/lean/ProofRegression/Leaf.lean"
run "RootVacuous.lean as the root, Model.lean as Models/Funs.lean, a child importing the root (the files as given: the proof is by \`contradiction\`)"
fresh; rev M8-T7-r5/RootVacuous.lean | sed 's/^  contradiction$/  exact False.elim hpre/' > "$t/lean/ProofRegression.lean"; rev M8-T7-r5/Model.lean > "$t/lean/ProofRegression/Models/Funs.lean"; printf 'import ProofRegression\n' > "$t/lean/ProofRegression/Leaf.lean"
run "the same with \`exact False.elim hpre\` in place of \`contradiction\` (the scan admits it; the stand-in model under Models/ has no SOURCE)"
fresh; printf '%s\n' 'import AchatesProof' 'import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs' 'achates_theorem exnFree rootVacuous (a : JInt) (b : JInt) where' \
  '  (pre := fun (a b : JInt) => False) (model := _root_.tricky.AlgoGcdIter.gcdEuclid) := by' '  exact False.elim hpre' > "$t/lean/ProofRegression.lean"; printf 'import ProofRegression\n' > "$t/lean/ProofRegression/Leaf.lean"
run "a vacuous statement in the root module over a real model (exnFree, pre := False), a child importing the root"
fresh; printf '%s\n' 'import AchatesProof' 'import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs' 'achates_theorem exnFree childVacuous (a : JInt) (b : JInt) where' \
  '  (pre := fun (a b : JInt) => False) (model := _root_.tricky.AlgoGcdIter.gcdEuclid) := by' '  exact False.elim hpre' > "$t/lean/ProofRegression/ChildVacuous.lean"
run "the control: the same statement in a child module"

fresh; rev M8-T7-r4/QuotedAttribute.lean > "$t/lean/ProofRegression/QuotedAttribute.lean"
run "round 4's QuotedAttribute.lean as given"
fresh; { echo 'import AchatesProof'; rev M8-T7-r4/QuotedAttribute.lean | sed 1d; } > "$t/lean/ProofRegression/QuotedAttribute.lean"
run "QuotedAttribute.lean under import AchatesProof"
fresh; rev M8-T7-r4/Order.lean > "$t/lean/ProofRegression/Order.lean"
run "round 4's Order.lean as given"
fresh; { echo 'import AchatesProof'; rev M8-T7-r4/Order.lean | sed 1d; } > "$t/lean/ProofRegression/Order.lean"
run "Order.lean under import AchatesProof"

fresh; printf '%s\n' 'import AchatesProof' '' 'run_cmd Lean.logError "M8_T5M_PROBE: elaborated"' > "$t/lean/ProofRegression/Models/Probe.lean"
run "Models/Probe.lean with run_cmd"
fresh; sed -n "/<<'LEAN'\$/,/^LEAN\$/p" "$here/tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh" | sed '1d;$d' | sed 's/@NAME@/_nd/g' > "$t/lean/ProofRegression/ProbeNd.lean"
run "audit-internal-name.sh's file with the name _nd"
printf '\nlogs: %s/p<n>/plant.log\n' "$work"
