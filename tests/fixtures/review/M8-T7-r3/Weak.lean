-- Admitted weak instances, explicitly disclosed by proof-templates section 5.
import AchatesProof
import ProofRegression.Models.ReviewR3
achates_theorem funCorrect r3Singleton (x : JInt) where
  (pre := fun (x : JInt) => x = 0#32) (model := _root_.ReviewR3.identity)
  spec := (fun (_ : JInt) => 0#32) := by simp [ReviewR3.identity, hpre]
achates_witness funCorrect r3Singleton 0#32
achates_theorem loopInv trivialPost (x : JInt) where
  (pre := fun (_ : JInt) => True) (model := _root_.ReviewR3.identity)
  post := (fun (_ _ : JInt) => True) witness := (0#32) := by
  exact ⟨fun _ _ _ _ => True.intro, 0#32, rfl⟩
achates_witness loopInv trivialPost 0#32
