#!/usr/bin/env bash
# The reviewer's reproduction of observation O1 of docs/reviews/M8-T5j.md (not run by run.sh; not this diff's code).
# A suite statement whose name is an internal detail (`_nd`: Lean.Name.isInternalDetail) is listed by the check (tags first,
# whatever the name), but scripts/print_axioms.lean audits no internal-detail name, so the axioms its proof rests on are
# never judged. The plant is ProofRegression.Crc32Step's statement and proof (M8-T3b) with one `native_decide` step;
# `#print axioms` shows `…._nd._native.native_decide.ax_1`. The same file with the name `nd` is refused by the audit.
#   tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh <snapshot root> <fresh dir>
# <snapshot root>: a tree as docs/notes/m8-t5j/snapshot.py builds it (main + the three prover branches' lean/ProofRegression,
# lean/.lake built). Copies it to <fresh dir>, adds lean/ProofRegression/ProbeNd.lean, runs `make proofs` twice (`_nd`, `nd`).
# Prints both verdicts; exit 0 when `_nd` is refused like `nd` (O1 closed), 1 while it passes.
set -uo pipefail
snap="$(cd "$1" && pwd)"; [ -e "$2" ] && { echo "audit-internal-name: $2 exists" >&2; exit 2; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; repo="$(cd "$here/../../../../.." && pwd)"
cp -a "$snap" "$2" && t="$(cd "$2" && pwd)"
run() {  # run <theorem name>
  sed "s/@NAME@/$1/g" > "$t/lean/ProofRegression/ProbeNd.lean" <<'LEAN'
import AchatesProof
import ProofRegression.Models.java.tricky.AlgoCrcStep.Funs

open AchatesProof

namespace ProofRegression.ProbeNd

open _root_.tricky.AlgoCrcStep in
achates_theorem funCorrect @NAME@ (crc : JInt) (x : JByte) where
    (pre := fun _ _ => True) (model := _root_.tricky.AlgoCrcStep.crc32Step)
    spec := (fun crc x => (List.range 8).foldl
      (fun c _ => if c.getLsbD 0 = true then (c >>> 1) ^^^ 0xEDB88320#32 else c >>> 1)
      (crc ^^^ x.setWidth 32)) := by
  have _h : (2 : Nat) + 2 = 4 := by native_decide
  unfold _root_.tricky.AlgoCrcStep.crc32Step
  dsimp only
  repeat (rw [crc32Step.loop0.eq_1]; simp only [Java.icmpge_def, Java.iadd_def, BitVec.reduceAdd, BitVec.reduceSLE,
    Bool.false_eq_true, ↓reduceIte])
  simp only [JResult.ok_bind, List.range, List.range.loop, List.foldl]
  congr 1
  simp only [java_bv]
  bv_decide

achates_witness funCorrect @NAME@ 4294967295#32, 97#8

end ProofRegression.ProbeNd
LEAN
  ( cd "$t" && ACHATES_CLI="$repo/bin/achates" make proofs ) > "$t/proofs-$1.log" 2>&1
  local rc=$?
  echo "audit-internal-name: $1: make proofs exit $rc; $(grep -E '^audit-axioms: (ok|REFUSED)' "$t/proofs-$1.log" | head -1)"
  return $rc
}
# A verdict counts only when the run reached the audit: an earlier failure is an error of the run, not an answer.
run _nd; under=$?
run nd; plain=$?
for n in _nd nd; do
  grep -qE '^audit-axioms: (ok|REFUSED)' "$t/proofs-$n.log" || { echo "audit-internal-name: $n: the run did not reach the audit: $t/proofs-$n.log" >&2; exit 2; }
done
grep -q '^audit-axioms: REFUSED' "$t/proofs-nd.log" || { echo "audit-internal-name: the control nd was not refused" >&2; exit 2; }
grep -q '^audit-axioms: REFUSED' "$t/proofs-_nd.log" && { echo "audit-internal-name: closed (_nd refused like nd)"; exit 0; }
echo "audit-internal-name: OPEN (_nd: make proofs exit $under, the audit ok; nd: exit $plain, refused)"; exit 1
