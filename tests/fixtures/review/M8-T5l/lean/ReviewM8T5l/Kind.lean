import AchatesProof.Scan
import AchatesProof.TemplatesTest

/-! M8-T5l review: `Templates.verify`'s first test is the declaration's kind (`thmInfo`), before any rule that
reads the record, for a statement's tag, a witness's tag and a witness's target alike. Tags are set by the public
setters inside `restoring`, so no tag survives a test. Builds with no message. -/

set_option linter.defProp false

namespace ReviewM8T5l.Kind
open Lean Elab Command AchatesProof

def tagDef := AchatesProof.TemplatesTest.honestExn
theorem tagThm : (0#32 : JInt) = 0#32 := rfl
inductive Ind | a

private def honest : TermElabM Templates.Instance := do
  let some inst := Templates.templateAttr.getParam? (← getEnv) ``AchatesProof.TemplatesTest.honestExn
    | throwError "control tag missing"
  return inst

private def restoring (t : TermElabM Unit) : TermElabM Unit := do
  let env ← getEnv
  try t finally setEnv env

private def tagT (d : Name) (inst : Templates.Instance) : TermElabM Unit := do
  setEnv (← ofExcept (Templates.templateAttr.setParam (← getEnv) d inst))
private def tagW (d target : Name) (inputs : Array Expr := #[]) : TermElabM Unit := do
  setEnv (← ofExcept (Templates.witnessAttr.setParam (← getEnv) d { theoremName := target, inputs }))

-- control: the imported honest statement verifies
#guard_msgs in
run_cmd liftTermElabM <| Templates.verify ``AchatesProof.TemplatesTest.honestExn

-- forged record with an unknown template on a def: the kind is named first
/-- error: declaration ReviewM8T5l.Kind.tagDef is defnInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagT ``tagDef { (← honest) with kind := "nonesuch", fingerprint := "x" }
  Templates.verify ``tagDef

-- both tags on a def
/-- error: declaration ReviewM8T5l.Kind.tagDef is defnInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagT ``tagDef (← honest)
  tagW ``tagDef ``AchatesProof.TemplatesTest.honestExn
  Templates.verify ``tagDef

-- a theorem witness whose target is a tagged def: the target's kind
/-- error: declaration ReviewM8T5l.Kind.tagDef is defnInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagT ``tagDef (← honest)
  tagW ``tagThm ``tagDef #[mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit 0)]
  Templates.verify ``tagThm

-- a def witness whose target has no template: the witness's kind first
/-- error: declaration ReviewM8T5l.Kind.tagDef is defnInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagW ``tagDef ``tagThm
  Templates.verify ``tagDef

-- inductive, constructor, recursor
/-- error: declaration ReviewM8T5l.Kind.Ind is inductInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagT ``Ind (← honest)
  Templates.verify ``Ind

/-- error: declaration ReviewM8T5l.Kind.Ind.a is ctorInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagT ``Ind.a (← honest)
  Templates.verify ``Ind.a

/-- error: declaration ReviewM8T5l.Kind.Ind.rec is recInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagW ``Ind.rec ``AchatesProof.TemplatesTest.honestExn
  Templates.verify ``Ind.rec

-- a tagged theorem whose record is forged still fails a later rule (kind passes)
#guard_msgs in
run_cmd liftTermElabM <| restoring do
  tagT ``tagThm (← honest)
  try
    Templates.verify ``tagThm
    throwError "forged theorem verified"
  catch e =>
    let m ← e.toMessageData.toString
    if (m.splitOn "not a theorem").length > 1 then throwError "theorem refused by kind: {m}"

end ReviewM8T5l.Kind
