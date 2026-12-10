import AchatesProof.Templates
import ReviewM8T5j.Models.Funs
import ReviewM8T5j.Cmd

/-! M8-T5j review: the two commands on their own output (`m8-t5b-binding.md`, steps 7 and 8 as amended at round 5;
M8-T5:docs/promise/proof-templates.md at 32ad3a4be, section 1). Builds with no message. -/

namespace ReviewM8T5j.Command
open ReviewM8T5j.Models

achates_theorem exnFree base (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5j.Models.h) := ⟨x, rfl⟩
achates_witness exnFree base 0#32

/-! The witness command declares its theorem with `theorem … : <pre> := by decide` in the current scope, so an `include`d
section variable becomes a hypothesis of the declared witness (`False → 0#32 = 0#32`), which no longer says that `pre`
holds at the input. Only the witness command's run of `verify` on its own output sees that: its checks before the
declaration all pass. Refused, and nothing is left (the helper restores the state). -/
section
variable (hf : False)
include hf
#review_refused "witness type rule for ReviewM8T5j.Command.achatesWitness_1:" in
achates_witness exnFree base 0#32
end

/-! The statement command declares its theorem by `addDecl` at the type it computed: a section variable never enters it. -/
section
variable (hf : False)
include hf
achates_theorem exnFree inSection (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5j.Models.h) := ⟨x, rfl⟩
end
/-- info: ReviewM8T5j.Command.inSection (x : JInt) (hpre : x = 0#32) : ∃ r, h x = JResult.ok r -/
#guard_msgs in
#check inSection

/-! A binder name with macro scopes (a hygienic `r`, M8-T5i's O1). On `main` the binder text was the source's ` r `, and the
schema's `∃ r` captured the argument: `rcap (r : JInt) (hpre : True) : ∃ r, h r = JResult.ok r`. What must hold is that no
statement captures `r`: the command refuses it (the branch: the binder text is rebuilt from the recorded `Name`, which does
not read back as the same identifier), or declares it with its argument bound to the binder, as `noCapture` is. The proof
proves both the captured statement (at `0#32`) and the honest one (at the input), so the proof does not decide. -/
achates_theorem exnFree noCapture (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5j.Models.h) := by
  first | exact ⟨0#32, rfl⟩ | exact ⟨_, rfl⟩
local macro "review_hygienic_r" : command => do
  let kind := Lean.mkIdent `exnFree
  let thm := Lean.mkIdent `rcap
  `(achates_theorem $kind $thm (r : JInt) where
      (pre := fun _ => True) (model := _root_.ReviewM8T5j.Models.h) := by
        first | exact ⟨0#32, rfl⟩ | exact ⟨_, rfl⟩)
#review_no_capture rcap like noCapture in
review_hygienic_r

open Lean in
run_cmd do
  if (← getEnv).contains `ReviewM8T5j.Command.achatesWitness_1 then throwError "a refused witness was declared"

end ReviewM8T5j.Command
