import AchatesProof.Templates
import AchatesProof.Models.Funs

namespace AchatesProof.TemplateWitnessChecks

def arrayConsumer (a : JArrayRef JInt) : JResult (JArrayRef JInt) := .ok a

/-- The provers' inline forms contain both a subtype type and a proof. -/
abbrev arrayPre (a : JArrayRef JInt) : Prop :=
  a = some ⟨[1#32, 3#32, 5#32], by decide⟩

achates_theorem exnFree array_exn (a : JArrayRef JInt) where
  (pre := arrayPre) (model := _root_.AchatesProof.Models.array) := by
  exact ⟨a, rfl⟩
achates_witness exnFree array_exn some ⟨[1#32, 3#32, 5#32], by decide⟩
achates_witness exnFree array_exn some (⟨[1#32, 3#32, 5#32], by decide⟩ : JArray JInt)

achates_theorem funCorrect array_correct (a : JArrayRef JInt) where
  (pre := arrayPre) (model := _root_.AchatesProof.Models.array)
  spec := (fun a => a) := by rfl
achates_witness funCorrect array_correct some ⟨[1#32, 3#32, 5#32], by decide⟩

achates_theorem equivModel array_equiv (a : JArrayRef JInt) where
  (pre := arrayPre) (model := _root_.AchatesProof.Models.array)
  fn := (arrayConsumer) := by rfl
def namedArray : JArray JInt := ⟨[1#32, 3#32, 5#32], by decide⟩
achates_witness equivModel array_equiv some namedArray

achates_theorem loopInv array_inv (a : JArrayRef JInt) where
  (pre := arrayPre) (model := _root_.AchatesProof.Models.array)
  post := (fun a _ => arrayPre a) witness := (some ⟨[1#32, 3#32, 5#32], by decide⟩) := by
  constructor
  · intro a ha r hr
    cases hr
    exact ha
  · exact ⟨_, rfl⟩
achates_witness loopInv array_inv some (⟨[1#32, 3#32, 5#32], by decide⟩ : JArray JInt)

achates_theorem exnFree byte_array_exn (a : JArrayRef JByte) where
  (pre := fun a => a = some (⟨[49#8, 200#8, 0#8], by decide⟩ : JArray JByte))
  (model := _root_.AchatesProof.Models.byteArray) := by exact ⟨a, rfl⟩
achates_witness exnFree byte_array_exn some ⟨[49#8, 200#8, 0#8], by decide⟩

namespace OtherNamespace
-- The target is resolved through `open`; its stored name stays fully qualified.
open AchatesProof.TemplateWitnessChecks
def achatesWitness : Nat := 0
achates_witness exnFree array_exn some ⟨[1#32, 3#32, 5#32], by decide⟩
end OtherNamespace

/-- error: loopInv witness differs from statement witness -/
#guard_msgs in
achates_witness loopInv array_inv some ⟨[1#32, 3#32, 6#32], by decide⟩

abbrev misleadingPre (a : JInt) : Prop := a = 0#32
achates_theorem exnFree misleading_exn (a : JInt) where
  (pre := misleadingPre) (model := _root_.AchatesProof.Models.h) := by
  exact ⟨a, rfl⟩
achates_witness exnFree misleading_exn 0#32

open Lean PrettyPrinter.Delaborator in
@[delab app.AchatesProof.TemplateWitnessChecks.misleadingPre]
def delabMisleadingPre : Delab := `(True)

/-- error: witness precondition did not round-trip through syntax -/
#guard_msgs in
achates_witness exnFree misleading_exn 0#32

end AchatesProof.TemplateWitnessChecks
