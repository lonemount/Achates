import AchatesProof.Tv.Tactic
import AchatesProof.Tv.TestWords

namespace AchatesProof.Tv.PreparedPackedWalkTests
open Lean Meta Elab Command

def load (name : String) : Sem.Ir.Expr := .load (.local name)
def left : Sem.Ir.Method := {
  id := "Packed#left(II)I", params := [{name := "stride", ty := .I}, {name := "n", ty := .I}],
  ret := {ty := .I},
  body := [.ite (.cmp "icmpgt" (load "n") (.const .I "0"))
    [.assign "n" (.binop "isub" (load "n") (.const .I "1")),
     .assign "r" (.call "Packed#right(II)I" [load "n", load "stride"] (some "static")),
     .ret (some (load "r"))]
    [.ret (some (load "stride"))]]}
def right : Sem.Ir.Method := {
  id := "Packed#right(II)I", params := [{name := "n", ty := .I}, {name := "stride", ty := .I}],
  ret := {ty := .I}, body := [
    .assign "r" (.call "Packed#left(II)I" [load "stride", load "n"] (some "exact")),
    .ret (some (load "r"))]}
mutual
  def leftModel (stride n : JInt) : JResult JInt := do
    if Java.icmpgt n 0#32 then
      let n := Java.isub n 1#32
      let r ← rightModel n stride
      .ok r
    else .ok stride
  partial_fixpoint
  def rightModel (n stride : JInt) : JResult JInt := do
    let r ← leftModel stride n
    .ok r
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {methods := [.lifted left, .lifted right]}

achates_tv_source doc.methods
achates_tv_select doc.methods "Packed#left(II)I"
achates_tv_select doc.methods "Packed#right(II)I"
achates_tv_component_member doc leftModel 0
achates_tv_component_member doc rightModel 1
achates_tv_component_layout_begin doc leftModel
achates_tv_component_layout_member doc leftModel 0
achates_tv_component_layout_member doc leftModel 1
achates_tv_component_layout_finish doc leftModel 2
achates_tv_component_dependencies doc leftModel
achates_tv_component_dependencies doc rightModel
achates_tv_component_step doc leftModel
achates_tv_component_step doc rightModel
achates_tv_fixed_point doc rightModel
achates_tv_fixed_point_member doc leftModel
achates_tv_fixed_point_member doc rightModel
achates_tv_fixed_point_equation doc leftModel
achates_tv_fixed_point_equation doc rightModel
achates_tv_packed_step doc leftModel
achates_tv_packed_step doc rightModel
achates_tv_helper_scope doc leftModel "excluded"
achates_tv_helper_scope doc rightModel "excluded"
achates_tv_helper_order_begin doc leftModel "method"
achates_tv_helper_order_step doc leftModel "method" 0
achates_tv_helper_order_step doc leftModel "method" 1
achates_tv_helper_order_finish doc leftModel "method" 2
achates_tv_helper_order_begin doc rightModel "method"
achates_tv_helper_order_step doc rightModel "method" 0
achates_tv_helper_order_step doc rightModel "method" 1
achates_tv_helper_order_finish doc rightModel "method" 2
achates_tv_forward_target doc (.lifted left) leftModel "scalar"
achates_tv_forward_target doc (.lifted right) rightModel "scalar"

def scalarActive : List String := ["Packed#left(II)I", "Packed#right(II)I"]
achates_tv_source scalarActive
achates_tv_contains scalarActive "Packed#left(II)I"
achates_tv_contains scalarActive "Packed#right(II)I"
achates_tv_scalar_row doc scalarActive "Packed#left(II)I"

/-- error: tv.scalar.frame.row.unprepared -/
#guard_msgs in
achates_tv_scalar_part doc scalarActive scalarActive

achates_tv_scalar_row doc scalarActive "Packed#right(II)I"
achates_tv_scalar_part doc scalarActive scalarActive
achates_tv_scalar_frame doc scalarActive "Packed#left(II)I"

run_cmd liftTermElabM do
  let checked ← ScalarGraph.publicPreserve (mkConst ``doc) (mkStrLit "Packed#left(II)I") (mkConst ``left)
  unless checked.isConst do throwError "prepared scalar frame was not named"
  unless (← collectAxioms checked.constName!).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "prepared scalar frame has unexpected axioms"

private def assertCold : MetaM Unit := do
  for name in [``leftModel, ``rightModel] do
    for suffix in [`eq_def, `fixpoint_induct, `mutual_fixpoint_induct] do
      if (← getEnv).contains (name ++ suffix) then
        throwError "prepared walk realized the compiler's {suffix} for {name}"

run_cmd liftTermElabM do
  assertCold
  let some target ← PreparedForward.find? .scalar (mkConst ``doc) (mkStrLit "Packed#left(II)I") (mkConst ``leftModel)
    | throwError "missing prepared forward target"
  unless target.motive.isConst && target.admissible.isConst && target.parameterCount == 2 do
    throwError "forward target or admissibility was not named"
  for (method, model) in [(mkConst ``right, mkConst ``rightModel),
      (mkConst ``left, mkConst ``leftModel)] do
    for backward in [true, false] do
      let proof ← if backward then Walk.buildTypedBackward (mkConst ``doc) method model
        else Walk.buildTyped (mkConst ``doc) method model
      let proof ← instantiateMVars proof
      unless !proof.hasFVar && !proof.hasMVar && !proof.hasLevelMVar do
        throwError "prepared walk proof is not closed"
      let name ← withOptions (Elab.async.set · false) <|
        mkAuxLemma [] (← inferType proof) proof (cache := false)
      unless (← collectAxioms name).all
          (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do
        throwError "prepared walk has unexpected axioms"
      assertCold

namespace ReorderedLoop
open Sem Sem.Ir Sem.Tv

-- A reference loop whose join precedes its root exercises the other packed
-- consumer in Walk, including different varying arities in one block.
def method : Method := {
  id := "Context#loop([II)I"
  params := [{name := "a",ty := .arr .I},{name := "n",ty := .I}]
  locals := [{name := "i",ty := .I},{name := "d",ty := .I}]
  ret := {ty := .I}
  body := [.assign "i" (load "n"),
    .loop 0 [.ite (.cmp "icmple" (load "i") (.const .I "0")) [.brk 0] [],
      .ite (.cmp "icmpeq" (load "i") (.const .I "1"))
        [.assign "d" (.const .I "1")] [.assign "d" (.const .I "2")],
      .assign "i" (.binop "isub" (load "i") (load "d"))],
    .ret (some (load "i"))]}

mutual
  def loopJoin (a : JArrayRef JInt) (i d : JInt) : JResult JInt := do
    let i := Java.isub i d
    loopRoot a i
  partial_fixpoint

  def loopRoot (a : JArrayRef JInt) (i : JInt) : JResult JInt := do
    if Java.icmple i 0#32 then .ok i
    else if Java.icmpeq i 1#32 then loopJoin a i 1#32
    else loopJoin a i 2#32
  partial_fixpoint
end

def model (a : JArrayRef JInt) (n : JInt) : JResult JInt := do
  let i ← loopRoot a n
  .ok i
def doc : Doc := {methods := [.lifted method]}

achates_tv_source doc.methods
achates_tv_select doc.methods "Context#loop([II)I"
achates_tv_component_member_at doc loopRoot 0
achates_tv_component_member_at doc loopRoot 1
achates_tv_component_layout_begin doc loopRoot
achates_tv_component_layout_member doc loopRoot 0
achates_tv_component_layout_member doc loopRoot 1
achates_tv_component_layout_finish doc loopRoot 2
achates_tv_component_dependencies doc loopJoin
achates_tv_component_dependencies doc loopRoot
achates_tv_component_step doc loopJoin
achates_tv_component_step doc loopRoot
achates_tv_fixed_point doc loopRoot
achates_tv_fixed_point_member doc loopJoin
achates_tv_fixed_point_member doc loopRoot
achates_tv_fixed_point_equation doc loopJoin
achates_tv_fixed_point_equation doc loopRoot
achates_tv_packed_step doc loopJoin
achates_tv_packed_step doc loopRoot
achates_tv_helper_scope doc loopRoot "excluded"
achates_tv_helper_scope_in doc loopJoin loopRoot
achates_tv_helper_order_begin doc loopRoot "all"
achates_tv_helper_order_step doc loopRoot "all" 0
achates_tv_helper_order_step doc loopRoot "all" 1
achates_tv_helper_order_step doc loopRoot "all" 2
achates_tv_helper_order_step doc loopRoot "all" 3
achates_tv_helper_order_step doc loopRoot "all" 4
achates_tv_helper_order_finish doc loopRoot "all" 5
achates_tv_helper_order_begin doc loopRoot "loop"
achates_tv_helper_order_step doc loopRoot "loop" 0
achates_tv_helper_order_step doc loopRoot "loop" 1
achates_tv_helper_order_step doc loopRoot "loop" 2
achates_tv_helper_order_step doc loopRoot "loop" 3
achates_tv_helper_order_step doc loopRoot "loop" 4
achates_tv_helper_order_finish doc loopRoot "loop" 5

private partial def contains (source key : Lean.Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do contains child key
  | .link child => contains child key
  | .leaf _ => pure ()
  discard <| SourceContains.prepare source key

private partial def subset (source target : Lean.Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do subset child target
  | .link child => subset child target
  | .leaf keys => for key in keys do contains target key
  discard <| SourceSubset.prepare source target

-- Prepare the empty static-read interface without using the document-wide
-- legacy read fallback; this is a one-record, call-free activation.
def active : List String := ["Context#loop([II)I"]
achates_tv_source active
achates_tv_selected_record (Sem.Ir.MethodRecord.lifted method)
achates_tv_contains active "Context#loop([II)I"
achates_tv_selected_member (Sem.Ir.MethodRecord.lifted method) active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_activation_start doc "Context#loop([II)I" active
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let active := mkConst ``active
  let id := mkStrLit "Context#loop([II)I"
  let selected ← SelectedRows.get doc active
  let calls := selected.calls.value
  contains calls id
  let listType ← inferType active
  let children ← mkListLit listType [active, calls]
  let combined ← mkAppM ``List.flatten #[children]
  discard <| Source.prepare combined
  contains combined id
  subset combined active
  subset active combined
  discard <| PreparedActivation.prepareFixed doc id 0 combined
  discard <| PreparedActivation.finish doc id 0
achates_tv_reads doc "Context#loop([II)I"

-- This one-record test supplies its independent, kernel-checked signature
-- certificate directly; the document-wide word schedule has its own tests.
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let id := mkStrLit "Context#loop([II)I"
  let query ← mkAppM ``Sem.expectedWords #[doc, id]
  let value ← withTransparency .all <| Meta.reduce query
  ExpectedWords.remember doc id value (← DocumentFacts.equation query value)

theorem loop_tv : tv doc method.id model [] (tv_test_words% doc method.id) := by achates_tv

run_cmd liftTermElabM do
  let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) ``loopRoot
    | throwError "missing loop metadata"
  unless info.declNames[1]? == some ``loopRoot do throwError "loop root is not index one"
  unless (← collectAxioms ``loop_tv).all
      (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do
    throwError "packed loop has unexpected axioms"
  for name in info.declNames do
    for suffix in [`eq_def, `fixpoint_induct, `mutual_fixpoint_induct] do
      if (← getEnv).contains (name ++ suffix) then
        throwError "packed loop realized the compiler's {suffix} for {name}"

end ReorderedLoop

namespace JoinOverwrite
open Sem Sem.Ir

-- The local join after the mutual loop inherits its loop interface. Both
-- branches replace a before using it, even when one predecessor changed it.
private def load (n : String) : Sem.Ir.Expr := .load (.local n)
private def int (n : String) : Sem.Ir.Expr := .const .I n
private def add (a b : Sem.Ir.Expr) : Sem.Ir.Expr := .binop "iadd" a b

private def loopPrefix : List Stmt := [
    .ite (.cmp "icmpgt" (load "a") (int "4")) [.assign "a" (add (load "a") (int "7"))] [],
    .assign "i" (int "0"),
    .loop 0 [
      .ite (.cmp "icmpge" (load "i") (load "n")) [.brk 0] [],
      .ite (.cmp "icmpge" (load "a") (load "m"))
        [.assign "a" (add (load "a") (int "3"))]
        [.assign "a" (add (load "a") (load "i"))],
      .assign "m" (add (load "m") (load "a")),
      .assign "i" (add (load "i") (int "1"))]]

def method : Method := {
  id := "JoinOverwrite#choose(III)I"
  params := [{name := "a", ty := .I}, {name := "n", ty := .I}, {name := "m", ty := .I}]
  locals := [{name := "i", ty := .I}]
  ret := {ty := .I}
  body := loopPrefix ++ [
    .ite (.cmp "icmpgt" (load "a") (int "1")) [.assign "a" (add (load "a") (int "4"))] [],
    .ite (.cmp "icmple" (load "n") (int "0"))
      [.assign "a" (.binop "imul" (load "n") (int "2"))]
      [.assign "a" (add (load "n") (int "1"))],
    .ite (.cmp "icmple" (load "a") (int "0")) [.ret (some (load "n"))] [],
    .ret (some (add (load "a") (load "n")))]}
def switchMethod : Method := {method with
  id := "JoinOverwrite#switchExit(III)I"
  body := loopPrefix ++ [
    .block 1 [
      .ite (.cmp "icmpgt" (load "a") (int "1"))
        [.assign "a" (add (load "a") (int "4"))] [],
      .switch (load "n") [(["2"], [.ret (some (add (load "n") (int "4")))])] [.brk 1]],
    .ret (some (load "n"))]}
def doc : Doc := {methods := [.lifted method, .lifted switchMethod]}

mutual
  def loopRoot (a n m i : JInt) : JResult JInt := do
    if Java.icmpge i n then .ok a
    else if Java.icmpge a m then
      let a := Java.iadd a 3#32
      loopJoin a n m i
    else
      let a := Java.iadd a i
      loopJoin a n m i
  partial_fixpoint

  def loopJoin (a n m i : JInt) : JResult JInt := do
    let m := Java.iadd m a
    let i := Java.iadd i 1#32
    loopRoot a n m i
  partial_fixpoint
end

def model (a n m : JInt) : JResult JInt := do
  let jp1 : JInt → JResult JInt := fun a => do
    let i := 0#32
    let a ← loopRoot a n m i
    let jp2 : Unit → JResult JInt := fun _ => do
      let jp3 : JInt → JResult JInt := fun a =>
        if Java.icmple a 0#32 then .ok n else .ok (Java.iadd a n)
      if Java.icmple n 0#32 then
        let a := Java.imul n 2#32
        jp3 a
      else
        let a := Java.iadd n 1#32
        jp3 a
    if Java.icmpgt a 1#32 then
      let _a := Java.iadd a 4#32
      jp2 ()
    else jp2 ()
  if Java.icmpgt a 4#32 then
    let a := Java.iadd a 7#32
    jp1 a
  else jp1 a

def switchModel (a n m : JInt) : JResult JInt := do
  let jp1 : JInt → JResult JInt := fun a => do
    let i := 0#32
    let a ← loopRoot a n m i
    let jp2 : Unit → JResult JInt := fun _ =>
      if Java.icmpeq n 2#32 then .ok (Java.iadd n 4#32) else .ok n
    if Java.icmpgt a 1#32 then
      let _a := Java.iadd a 4#32
      jp2 ()
    else jp2 ()
  if Java.icmpgt a 4#32 then
    let a := Java.iadd a 7#32
    jp1 a
  else jp1 a

achates_tv_component_member_at doc loopRoot 0
achates_tv_component_member_at doc loopRoot 1
achates_tv_component_layout_begin doc loopRoot
achates_tv_component_layout_member doc loopRoot 0
achates_tv_component_layout_member doc loopRoot 1
achates_tv_component_layout_finish doc loopRoot 2
achates_tv_component_dependencies doc loopRoot
achates_tv_component_dependencies doc loopJoin
achates_tv_component_step doc loopRoot
achates_tv_component_step doc loopJoin
achates_tv_fixed_point doc loopRoot
achates_tv_fixed_point_member doc loopRoot
achates_tv_fixed_point_member doc loopJoin
achates_tv_fixed_point_equation doc loopRoot
achates_tv_fixed_point_equation doc loopJoin
achates_tv_packed_step doc loopRoot
achates_tv_packed_step doc loopJoin
achates_tv_helper_scope doc loopRoot "excluded"
achates_tv_helper_order_reached doc loopRoot "loop"
achates_tv_helper_order_reached doc loopRoot "all"

theorem overwrite_tv : Sem.tv doc method.id model [] (tv_test_words% doc method.id) := by
  achates_tv

theorem switch_exit_tv :
    Sem.tv doc switchMethod.id switchModel [] (tv_test_words% doc switchMethod.id) := by
  achates_tv

end JoinOverwrite

end AchatesProof.Tv.PreparedPackedWalkTests
