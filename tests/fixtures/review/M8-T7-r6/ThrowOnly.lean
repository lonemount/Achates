import AchatesProof
import ProofRegression.Models.java.tricky.AlgoWrapSum.Funs
namespace ProofRegression.ThrowOnly
def alwaysThrow (_ : JArrayRef JInt) : JResult JInt := .throw .nullPointerException
achates_theorem equivModel sum_throws_on_null (a : JArrayRef JInt) where
  (pre := fun a => a.isNone = true) (model := _root_.tricky.AlgoWrapSum.sum)
  fn := (alwaysThrow) := by
  cases a with
  | some a => simp at hpre
  | none =>
    dsimp [tricky.AlgoWrapSum.sum]
    rw [tricky.AlgoWrapSum.sum.loop0.eq_def]
    simp [alwaysThrow, Java.checkNonnull_def]
achates_witness equivModel sum_throws_on_null none
end ProofRegression.ThrowOnly
