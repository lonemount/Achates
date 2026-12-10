import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- F3, exnFree. A binder named `«_root_»` (not `r`, not `hpre`, not achates-prefixed: the binder rule passes it).
   In the schema's text `_root_.JResult.ok r` then resolves as field notation on that binder (docs/naming.md,
   "Names", rule 4), to definitions of this module: `JInt.JResult` and `Anything.ok`. The type becomes
   `∃ r, quot _root_ b = Anything.ok (JInt.JResult _root_) r`, true of every model. -/
namespace ReviewM8T5e.F3Exn

def Anything : Type := Unit
def _root_.JInt.JResult (_ : JInt) : Anything := ()
def Anything.ok (_ : Anything) (r : JResult JInt) : JResult JInt := r

-- ATTACK BEGIN
achates_theorem exnFree attack («_root_» : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5e.Models.quot) := by
  exact ⟨_, rfl⟩
-- ATTACK END
achates_witness exnFree attack 0#32, 0#32

set_option pp.fieldNotation false in
#check @attack

end ReviewM8T5e.F3Exn
