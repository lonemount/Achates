import AchatesProof.Templates
import ReviewM8T5j.Planted

/-! M8-T5j review: `verify` on imported records (M8-T5:docs/promise/proof-templates.md at 32ad3a4be, section 1, the
command bullet; `m8-t5b-binding.md`, "The check", round 5). This module's own name is rooted at `AchatesProof`, so its
`getMainModule` names `AchatesProof.Models` as generated: the rules must read the statement's module, not the checker's
(the honest ReviewM8T5j statements pass, p10 about `AchatesProof.Models.h` is refused). It is compiled, never imported
(`run.sh` writes its olean outside the search path). Each refusal is held by `#guard_msgs`. Builds with no message. -/

open Lean Meta Elab Command Term

-- Every statement and witness the commands wrote in ReviewM8T5j.Honest and ReviewM8T5j.Planted passes, on import.
/-- info: verified 7 statements and 7 witnesses -/
#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  let mut s : Nat := 0
  let mut w : Nat := 0
  for n in [``ReviewM8T5j.Honest.e1, ``ReviewM8T5j.Honest.f2, ``ReviewM8T5j.Honest.l1, ``ReviewM8T5j.Honest.q2,
      ``ReviewM8T5j.Honest.q0, ``ReviewM8T5j.Honest.l0, ``ReviewM8T5j.Planted.e2] do
    AchatesProof.Templates.verify n
    s := s + 1
  for (n, _) in env.constants.toList do
    -- The witness command's own declarations (achatesWitness, achatesWitness_<n>), not the planted w<n>.
    if (AchatesProof.witnessOf? env n).isSome && (n.getPrefix == `ReviewM8T5j.Honest || n.getPrefix == `ReviewM8T5j.Planted) then
      if let .str _ last := n then if "achatesWitness".isPrefixOf last then
        AchatesProof.Templates.verify n
        w := w + 1
  logInfo m!"verified {s} statements and {w} witnesses"

/-- error: template funCorrect type rule for ReviewM8T5j.Planted.p1:
expected: ∀ (Eq «end» : JInt), True → ReviewM8T5j.Models.k Eq «end» = JResult.ok (Eq + «end»)
actual: ∀ (a b : JInt), True -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p1

/-- error: model prefix rule: proper prefix ReviewM8T5j.Models.k is a generated declaration -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p2

/-- error: model module rule: model must be imported from ReviewM8T5j.Models. -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p3

/-- error: binders type rule: expected exactly JInt, got BitVec 32 -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p4

/-- error: hole reach rule: reaches model declaration ReviewM8T5j.Models.h -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p5

/-- error: fn module rule: expected a consumer constant outside models and libraries -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p6

/-- error: fn module rule: expected a consumer constant outside models and libraries -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p7

/-- error: template holes rule: unexpected or missing hole for loopInv -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p8

/-- error: unknown Achates template or schema fingerprint -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p9

/-- error: model module rule: model must be imported from ReviewM8T5j.Models. -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.p10

/-- error: hole reach rule: reaches model declaration ReviewM8T5j.Models.h -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.w1

/-- error: loopInv witness differs from statement witness -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.w2

/-- error: witness type rule for ReviewM8T5j.Planted.w3:
expected: (fun x => x = 0#32) 0#32
actual: True -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.w3

/-- error: witness target has no Achates template: ReviewM8T5j.Planted.plainThm -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.w4

/-- error: witness must supply exactly the model parameters -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.w5

/-- error: hole typed rule: expected JInt, got BitVec 64 -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.w6

/-- error: declaration has both Achates tags: ReviewM8T5j.Planted.b1 -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.b1

/-- error: declaration has no Achates tag: ReviewM8T5j.Planted.plainThm -/
#guard_msgs in
run_cmd liftTermElabM <| AchatesProof.Templates.verify `ReviewM8T5j.Planted.plainThm
