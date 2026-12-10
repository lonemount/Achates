import AchatesProof
import ProofRegression.Models.java.tricky.AlgoCrcStep.Funs

/-!
# `AlgoCrcStep.crc32Step` is one byte of the reflected CRC-32 (M8-T3b)

Template `funCorrect` (`docs/promise/proof-templates.md` 3.3), target `tests/fixtures/java/tricky/AlgoCrcStep.java`,
`crc32Step(int, byte)`: for every state and every byte, the method returns the state of the reflected CRC-32 (polynomial
`0xEDB88320`) after that byte: the byte read unsigned is xored in, then eight times the state shifts right by one and, when the
bit shifted out was set, takes the polynomial in by xor. The method writes the conditional xor as the mask
`0xEDB88320 & -(crc & 1)` and reads the byte as `x & 0xff` after its sign extension; the specification has the branch and the
zero extension instead.
-/

open AchatesProof

-- A namespace of its own: the witness command's `achatesWitness` is unique only within one.
namespace ProofRegression.Crc32Step

open _root_.tricky.AlgoCrcStep in
achates_theorem funCorrect crc32Step_is_crc32_byte_step (crc : JInt) (x : JByte) where
    (pre := fun _ _ => True) (model := _root_.tricky.AlgoCrcStep.crc32Step)
    spec := (fun crc x => (List.range 8).foldl
      (fun c _ => if c.getLsbD 0 = true then (c >>> 1) ^^^ 0xEDB88320#32 else c >>> 1)
      (crc ^^^ x.setWidth 32)) := by
  unfold _root_.tricky.AlgoCrcStep.crc32Step
  dsimp only
  -- The loop's counter starts at 0: the generated equation, eight turns and the exit.
  repeat (rw [crc32Step.loop0.eq_1]; simp only [Java.icmpge_def, Java.iadd_def, BitVec.reduceAdd, BitVec.reduceSLE,
    Bool.false_eq_true, ↓reduceIte])
  simp only [JResult.ok_bind, List.range, List.range.loop, List.foldl]
  congr 1
  simp only [java_bv]
  bv_decide

achates_witness funCorrect crc32Step_is_crc32_byte_step 4294967295#32, 97#8

end ProofRegression.Crc32Step
