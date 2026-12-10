import AchatesProof.Templates
import ReviewM8T5i.Models.Funs

/-! M8-T5i review: statements and witnesses the command must refuse, each with the rule's own message
(M8-T5:docs/promise/proof-templates.md at b4d51dc37, sections 2 and 4; decision "M8-T5b", round 4, items 33 and 34).
The module builds with no message: `#guard_msgs` holds each refusal's exact text, and the last command shows that no
refused statement or witness was declared. Each proof would be accepted if the command let the statement through. -/

namespace ReviewM8T5i.Refusals
open ReviewM8T5i.Models

/-! Zero parameters. -/

/-- error: witness arity rule: expected 0, got 1 -/
#guard_msgs in
achates_theorem loopInv z1 where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven)
  post := (fun r => r = 7#32) witness := (0#32) := ⟨fun _ _ hr => (JResult.ok.inj hr).symm, 7#32, rfl⟩

/-- error: template holes rule: unexpected or missing hole for loopInv -/
#guard_msgs in
achates_theorem loopInv z2 where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven)
  post := (fun r => r = 7#32) := ⟨fun _ _ hr => (JResult.ok.inj hr).symm, 7#32, rfl⟩

/-- error: binders arity rule: expected 0, got 1 -/
#guard_msgs in
achates_theorem exnFree z3 (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5i.Models.seven) := ⟨7#32, rfl⟩

/--
error: hole closed/typed rule: Type mismatch
  fun x => True
has type
  JInt → Prop
but is expected to have type
  Prop
-/
#guard_msgs in
achates_theorem exnFree z4 where
  (pre := fun (_ : JInt) => True) (model := _root_.ReviewM8T5i.Models.seven) := fun _ => ⟨7#32, rfl⟩

-- Holes that name the model: the statement would follow from hpre, or say nothing.
/-- error: hole reach rule: reaches model declaration ReviewM8T5i.Models.stuck -/
#guard_msgs in
achates_theorem exnFree z5 where
  (pre := (∃ r, stuck = .ok r)) (model := _root_.ReviewM8T5i.Models.stuck) := hpre

/-- error: hole reach rule: reaches model declaration ReviewM8T5i.Models.stuck -/
#guard_msgs in
achates_theorem funCorrect z6 where
  (pre := True) (model := _root_.ReviewM8T5i.Models.stuck)
  spec := (match stuck with | .ok v => v | _ => 0#32) := by simp [stuck]

def viaStuck : JResult JInt := stuck

/-- error: hole reach rule: reaches model declaration ReviewM8T5i.Models.stuck -/
#guard_msgs in
achates_theorem equivModel z7 where
  (pre := True) (model := _root_.ReviewM8T5i.Models.stuck)
  fn := (viaStuck) := rfl

/-- error: hole reach rule: reaches model declaration ReviewM8T5i.Models.seven -/
#guard_msgs in
achates_theorem loopInv z8 where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven)
  post := (fun r => seven = .ok r) witness := () := ⟨fun _ _ hr => hr, 7#32, rfl⟩

-- Honest statements whose witnesses are wrong.
achates_theorem loopInv z9 where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven)
  post := (fun r => r = 7#32) witness := () := ⟨fun _ _ hr => (JResult.ok.inj hr).symm, 7#32, rfl⟩

/-- error: too many witness inputs -/
#guard_msgs in
achates_witness loopInv z9 0#32

achates_theorem exnFree z10 where
  (pre := False) (model := _root_.ReviewM8T5i.Models.stuck) := hpre.elim

/--
error: Tactic `decide` proved that the proposition
  False
is false
-/
#guard_msgs in
achates_witness exnFree z10

/-! Binder names that are placeholders of the command's table at the statement's arity, refused by the binder names
rule with the placeholder named; every position and template. Two binders that are one name in two spellings. -/

/-- error: binders names rule: placeholder «achates.T2» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree n1 (a : JInt) («achates.T2» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k) := ⟨_, rfl⟩

/-- error: binders names rule: placeholder «achates.w2» is reserved by the schema -/
#guard_msgs in
achates_theorem loopInv n2 (a : JInt) («achates.w2» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  post := (fun _ _ _ => True) witness := (0#32, 0#32) := ⟨fun _ _ _ _ _ => trivial, _, rfl⟩

/-- error: binders names rule: placeholder «achates.pre» is reserved by the schema -/
#guard_msgs in
achates_theorem funCorrect n3 (a : JInt) («achates.pre» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  spec := (fun a b => a + b) := rfl

/-- error: binders names rule: placeholder «achates.spec» is reserved by the schema -/
#guard_msgs in
achates_theorem funCorrect n4 («achates.spec» : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  spec := (fun a b => a + b) := rfl

/-- error: binders names rule: placeholder «achates.post» is reserved by the schema -/
#guard_msgs in
achates_theorem loopInv n5 («achates.post» : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  post := (fun _ _ _ => True) witness := (0#32, 0#32) := ⟨fun _ _ _ _ _ => trivial, _, rfl⟩

def sumConsumer (a b : JInt) : JResult JInt := .ok (a + b)

/-- error: binders names rule: placeholder «achates.fn» is reserved by the schema -/
#guard_msgs in
achates_theorem equivModel n6 («achates.fn» : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  fn := (sumConsumer) := rfl

/-- error: binders names rule: placeholder «achates.model» is reserved by the schema -/
#guard_msgs in
achates_theorem equivModel n7 (a : JInt) («achates.model» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  fn := (sumConsumer) := rfl

/-- error: binders names rule: placeholder «achates.proof» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree n8 (a : JInt) («achates.proof» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k) := ⟨_, rfl⟩

-- exnFree has no witness hole, but its table at arity 1 holds w1.
/-- error: binders names rule: placeholder «achates.w1» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree n9 («achates.w1» : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5i.Models.h) := ⟨_, rfl⟩

-- The unquoted spelling: two components, read as the placeholder's string.
/-- error: binders names rule: placeholder «achates.T1» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree n10 (achates.T1 : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k) := ⟨_, rfl⟩

/-- error: binders names rule: placeholder «achates.w1» is reserved by the schema -/
#guard_msgs in
achates_theorem loopInv n11 (a : JInt) (achates.w1 : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  post := (fun _ _ _ => True) witness := (0#32, 0#32) := ⟨fun _ _ _ _ _ => trivial, _, rfl⟩

/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
achates_theorem exnFree n12 (achatesInput : JInt) («achatesInput» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k) := ⟨_, rfl⟩

/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
achates_theorem loopInv n13 (hpre : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  post := (fun _ _ _ => True) witness := (0#32, 0#32) := ⟨fun _ _ _ _ _ => trivial, _, rfl⟩

/-! Nothing refused was declared, and no witness names a theorem whose witness was refused. -/
open Lean in
run_meta do
  let env ← getEnv
  for n in [`z1, `z2, `z3, `z4, `z5, `z6, `z7, `z8, `n1, `n2, `n3, `n4, `n5, `n6, `n7, `n8, `n9, `n10, `n11, `n12, `n13] do
    if env.contains (`ReviewM8T5i.Refusals ++ n) then throwError "refused statement {n} was declared"
  for (d, _) in env.constants.map₂.toList do
    if let some t := AchatesProof.witnessOf? env d then
      throwError "a witness was declared: {d} for {t}"

end ReviewM8T5i.Refusals
