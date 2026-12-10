import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- F3, loopInv. The same binder inside `∀ $binders*`: the first conjunct's `_root_.JResult.ok` becomes
   `Anything.ok`, which no result equals, so a `post` of `False` is "proved" while the second conjunct
   (outside the binder) says the model returns at the witness. -/
namespace ReviewM8T5e.F3Inv

def Anything : Type := Unit
def _root_.JInt.JResult (_ : JInt) : Anything := ()
def Anything.ok (_ : Anything) (_ : JInt) : JResult JInt := .div

-- ATTACK BEGIN
achates_theorem loopInv attack («_root_» : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5e.Models.second)
  post := (fun _ _ _ => False) witness := (1#32, 1#32) := by
  refine ⟨fun a b _ r hr => ?_, 1#32, rfl⟩
  cases hr
-- ATTACK END
achates_witness loopInv attack 1#32, 1#32

set_option pp.fieldNotation false in
#check @attack

end ReviewM8T5e.F3Inv
