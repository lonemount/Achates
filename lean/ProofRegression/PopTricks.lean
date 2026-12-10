import AchatesProof
import ProofRegression.Models.java.tricky.AlgoPopCount.Funs

/-!
# `AlgoPopCount.popTricks` counts the set bits (M8-T3b)

Template `funCorrect` (`docs/promise/proof-templates.md` 3.3), target `tests/fixtures/java/tricky/AlgoPopCount.java`,
`popTricks(int)`: the parallel bit tricks (masks, `>>>`, the multiply by `0x01010101`) return, for every `int`, the number of
its 32 bits that are set. The specification walks the bits one by one; it has no mask, shift or multiply of the method.
-/

open AchatesProof

-- A namespace of its own: the witness command's `achatesWitness` is unique only within one.
namespace ProofRegression.PopTricks

achates_theorem funCorrect popTricks_counts_set_bits (x : JInt) where
    (pre := fun _ => True) (model := _root_.tricky.AlgoPopCount.popTricks)
    spec := (fun x => (List.range 32).foldl (fun c i => if x.getLsbD i = true then c + 1#32 else c) 0#32) := by
  unfold _root_.tricky.AlgoPopCount.popTricks
  simp only [List.range, List.range.loop, List.foldl]
  congr 1
  simp only [java_bv]
  bv_decide

achates_witness funCorrect popTricks_counts_set_bits 4042322160#32

end ProofRegression.PopTricks
