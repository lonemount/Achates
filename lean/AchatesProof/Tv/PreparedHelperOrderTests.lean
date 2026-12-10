import AchatesProof.Tv.Walk
import AchatesProof.Tv.TestWords

namespace AchatesProof.Tv.PreparedHelperOrderTests
open Lean Meta Elab Command

private def audit (proof : Expr) : MetaM Unit := do
  let name ← withOptions (Elab.async.set · false) <| mkAuxLemma [] (← inferType proof) proof
  unless (← collectAxioms name).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "helper-order proof has unexpected axioms"

def load (name : String) : Sem.Ir.Expr := .load (.local name)

namespace MethodRegion
def method : Sem.Ir.Method := {
  id := "Order#down(I)I", params := [{name := "n", ty := .I}], ret := {ty := .I},
  body := [.ite (.cmp "icmpgt" (load "n") (.const .I "0"))
    [.assign "n" (.binop "isub" (load "n") (.const .I "1")),
     .assign "r" (.call "Order#down(I)I" [load "n"] (some "static")),
     .ret (some (load "r"))]
    [.ret (some (load "n"))]]}
mutual
  def model (n : JInt) : JResult JInt := do
    if Java.icmpgt n 0#32 then join n else .ok n
  partial_fixpoint
  def join (n : JInt) : JResult JInt := do
    let n := Java.isub n 1#32
    let r ← model n
    .ok r
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {methods := [.lifted method]}
achates_tv_test_equations doc model
def aliasDoc : Sem.Ir.Doc := doc

-- Warm both legacy directions. Registration must still require every stage.
run_cmd liftTermElabM do
  audit (← Walk.buildTyped (mkConst ``doc) (mkConst ``method) (mkConst ``model))
  audit (← Walk.buildTypedBackward (mkConst ``doc) (mkConst ``method) (mkConst ``model))
achates_tv_source doc.methods
achates_tv_select doc.methods "Order#down(I)I"
achates_tv_component_member_at doc model 0
achates_tv_component_member_at doc model 1
achates_tv_component_layout_begin doc model
achates_tv_component_layout_member doc model 0
achates_tv_component_layout_member doc model 1
achates_tv_component_layout_finish doc model 2
achates_tv_component_dependencies_at doc model 0
achates_tv_component_step_at doc model 0
achates_tv_component_dependencies_at doc model 1
achates_tv_component_step_at doc model 1
achates_tv_packed_step doc model
achates_tv_packed_step doc join
/--
error: stuck at statement /body/0/then/0 (assign), backward
tv.helper.scope.unprepared
-/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.buildTypedBackward (mkConst ``doc) (mkConst ``method) (mkConst ``model)
achates_tv_helper_scope doc model "excluded"
achates_tv_helper_scope doc join "method"
achates_tv_helper_scope doc join "method"
/-- error: tv.helper.scope.conflict -/
#guard_msgs in
achates_tv_helper_scope doc join "excluded"
/-- error: tv.helper.scope.kind -/
#guard_msgs in
achates_tv_helper_scope doc join "loop"
/-- error: tv.helper.scope.mismatch -/
#guard_msgs in
run_cmd liftTermElabM do
  PreparedHelperOrder.checkScope (mkConst ``doc) (mkConst ``join) (some ``model)
/-- error: tv.helper.order.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.buildTyped (mkConst ``doc) (mkConst ``method) (mkConst ``model)
/-- error: tv.helper.order.stage.unprepared -/
#guard_msgs in
achates_tv_helper_order_step doc model "method" 0
achates_tv_helper_order_begin doc model "method"
achates_tv_helper_order_begin doc model "method"
/-- error: tv.helper.order.incomplete -/
#guard_msgs in
achates_tv_helper_order_finish doc model "method" 0
achates_tv_helper_order_step doc model "method" 0
achates_tv_helper_order_step doc model "method" 0
achates_tv_helper_order_step doc model "method" 1
achates_tv_helper_order_step doc model "method" 2
achates_tv_helper_order_step doc model "method" 3
-- DFS is finished, but its one-cell reverse phase is explicitly required.
/-- error: tv.helper.order.incomplete -/
#guard_msgs in
achates_tv_helper_order_finish doc model "method" 4
achates_tv_helper_order_step doc model "method" 4
achates_tv_helper_order_finish doc model "method" 5
achates_tv_helper_order_finish doc model "method" 5
/-- error: tv.helper.order.complete -/
#guard_msgs in
achates_tv_helper_order_step doc model "method" 5
/-- error: tv.helper.order.mode -/
#guard_msgs in
achates_tv_helper_order_begin doc model "other"

run_cmd liftTermElabM do
  let order ← PreparedHelperOrder.get (mkConst ``doc) (mkConst ``model) .method
  unless order == [← PreparedComponent.index (mkConst ``doc) (mkConst ``join)] do
    throwError "method helper order changed"
  audit (← Walk.buildTyped (mkConst ``doc) (mkConst ``method) (mkConst ``model))
  audit (← Walk.buildTypedBackward (mkConst ``doc) (mkConst ``method) (mkConst ``model))
/-- error: tv.helper.order.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedHelperOrder.get (mkConst ``aliasDoc) (mkConst ``model) .method
/-- error: tv.helper.order.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedHelperOrder.get (mkConst ``doc) (mkConst ``model) .loop

def badDoc : Sem.Ir.Doc := {methods := [.lifted method]}
achates_tv_source badDoc.methods
achates_tv_component_member_at badDoc model 0
achates_tv_component_member_at badDoc model 1
achates_tv_component_layout_begin badDoc model
achates_tv_component_layout_member badDoc model 0
achates_tv_component_layout_member badDoc model 1
achates_tv_component_layout_finish badDoc model 2
achates_tv_component_dependencies_at badDoc model 0
achates_tv_component_step_at badDoc model 0
achates_tv_component_dependencies_at badDoc model 1
achates_tv_component_step_at badDoc model 1
achates_tv_helper_scope badDoc join "excluded"
/--
error: stuck at statement /body/0/then/0 (assign), backward
tv.helper.scope.mismatch
-/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.buildTypedBackward (mkConst ``badDoc) (mkConst ``method) (mkConst ``model)

-- Rollback must discard the imported extension's row, including when the
-- next declaration replays the surrounding environment's other changes.
run_cmd liftTermElabM do
  withoutModifyingEnv do
    PreparedHelperOrder.prepareScope (mkConst ``badDoc) (mkConst ``model) .excluded
    unless (← PreparedHelperOrder.getScope (mkConst ``badDoc) (mkConst ``model)) == .excluded do
      throwError "branch-local scope was not retained"
/-- error: tv.helper.scope.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedHelperOrder.getScope (mkConst ``badDoc) (mkConst ``model)
end MethodRegion

namespace LoopRegions
def method : Sem.Ir.Method := {
  id := "Order#loop(II)I", params := [{name := "stride", ty := .I}, {name := "n", ty := .I}],
  ret := {ty := .I}, body := [.loop 0 [
    .ite (.cmp "icmpeq" (load "n") (.const .I "0")) [.brk 0] [],
    .assign "n" (.binop "isub" (load "n") (load "stride")), .cont 0],
    .ret (some (.binop "iadd" (load "n") (load "stride")))]}
mutual
  def join (n stride : JInt) : JResult JInt := do
    let n := Java.isub n stride
    loop stride n
  partial_fixpoint
  def loop (stride n : JInt) : JResult JInt := do
    if Java.icmpeq n 0 then .ok n else join n stride
  partial_fixpoint
end
def model (stride n : JInt) : JResult JInt := do
  let n ← loop stride n
  .ok (Java.iadd n stride)
def doc : Sem.Ir.Doc := {methods := [.lifted method]}
achates_tv_test_equations doc loop
achates_tv_source doc.methods
achates_tv_component_member_at doc loop 0
achates_tv_component_member_at doc loop 1
achates_tv_component_layout_begin doc loop
achates_tv_component_layout_member doc loop 0
achates_tv_component_layout_member doc loop 1
achates_tv_component_layout_finish doc loop 2
achates_tv_component_dependencies_at doc loop 0
achates_tv_component_step_at doc loop 0
achates_tv_component_dependencies_at doc loop 1
achates_tv_component_step_at doc loop 1
achates_tv_packed_step doc loop
achates_tv_packed_step doc join
achates_tv_helper_scope doc loop "excluded"
achates_tv_helper_order_reached doc loop "loop"
achates_tv_helper_order_reached doc loop "all"
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  PreparedHelperOrder.checkScope doc (mkConst ``join) (some ``loop)
  unless (← PreparedHelperOrder.get doc (mkConst ``loop) .all) ==
      (← PreparedHelperOrder.get doc (mkConst ``loop) .loop) do
    throwError "loop filtering changed the order"
  audit (← Walk.buildTyped doc (mkConst ``method) (mkConst ``model))
  audit (← Walk.buildTypedBackward doc (mkConst ``method) (mkConst ``model))
achates_tv_component_member_at doc MethodRegion.model 0
achates_tv_component_member_at doc MethodRegion.model 1
achates_tv_component_layout_begin doc MethodRegion.model
achates_tv_component_layout_member doc MethodRegion.model 0
achates_tv_component_layout_member doc MethodRegion.model 1
achates_tv_component_layout_finish doc MethodRegion.model 2
/-- error: tv.helper.scope.block -/
#guard_msgs in
achates_tv_helper_scope_in doc join MethodRegion.model
end LoopRegions

namespace LoopResultSuffix

def method : Sem.Ir.Method := {
  id := "Order#suffix(I)I", params := [{name := "n", ty := .I}],
  locals := [{name := "i", ty := .I}], ret := {ty := .I},
  body := [.assign "i" (load "n"), .loop 0 [
    .assign "i" (.binop "iadd" (load "i") (.const .I "1")),
    .ite (.cmp "icmpgt" (load "i") (.const .I "3")) [.brk 0] [], .cont 0],
    .ret (some (.const .I "6"))]}

mutual
  def loop (i : JInt) : JResult Unit := do
    let i := Java.iadd i 1#32
    join i
  partial_fixpoint
  def join (i : JInt) : JResult Unit := do
    if Java.icmpgt i 3#32 then .ok () else loop i
  partial_fixpoint
end

def model (n : JInt) : JResult JInt := do
  let i := n
  let _ ← loop i
  .ok 6#32

def doc : Sem.Ir.Doc := {methods := [.lifted method]}
achates_tv_test_equations doc model

run_cmd liftTermElabM do
  audit (← Walk.buildTyped (mkConst ``doc) (mkConst ``method) (mkConst ``model))
  audit (← Walk.buildTypedBackward (mkConst ``doc) (mkConst ``method) (mkConst ``model))

end LoopResultSuffix

namespace ImmediateReturn

def method : Sem.Ir.Method := {
  id := "Order#immediate(I)I", params := [{name := "n", ty := .I}],
  locals := [{name := "i", ty := .I}], ret := {ty := .I},
  body := [.assign "i" (load "n"), .loop 0 [
    .assign "i" (.binop "iadd" (load "i") (.const .I "1")),
    .ite (.cmp "icmpgt" (load "i") (.const .I "3")) [
      .ite (.cmp "icmpeq" (load "n") (.const .I "0"))
        [.assign "i" (.const .I "9")] [],
      .ret (some (.const .I "6"))] [],
    .cont 0],
    .ret (some (.const .I "7"))]}

mutual
  def loop (n i : JInt) : JResult JInt := do
    let i := Java.iadd i 1#32
    join n i
  partial_fixpoint
  def join (n i : JInt) : JResult JInt := do
    if Java.icmpgt i 3#32 then
      let finish : Unit → JResult JInt := fun _ => .ok 6#32
      if Java.icmpeq n 0#32 then
        let i := 9#32
        finish (let _ := i; ())
      else finish ()
    else loop n i
  partial_fixpoint
end

def model (n : JInt) : JResult JInt := do
  let i := n
  let r ← loop n i
  .ok r

def doc : Sem.Ir.Doc := {methods := [.lifted method]}
achates_tv_test_equations doc model

run_cmd liftTermElabM do
  audit (← Walk.buildTyped (mkConst ``doc) (mkConst ``method) (mkConst ``model))
  audit (← Walk.buildTypedBackward (mkConst ``doc) (mkConst ``method) (mkConst ``model))

end ImmediateReturn

namespace MixedLoop
-- A loop and a method call share the same SCC. Method order excludes the
-- loop root; scoped loop order excludes the method and retains its own join.
def method : Sem.Ir.Method := {
  id := "Order#mixed(I)I", params := [{name := "n", ty := .I}], ret := {ty := .I},
  body := [.loop 0 [
    .ite (.cmp "icmpeq" (load "n") (.const .I "0")) [.brk 0] [],
    .assign "n" (.binop "isub" (load "n") (.const .I "1")),
    .assign "n" (.call "Order#mixed(I)I" [load "n"] (some "static")), .cont 0],
    .ret (some (load "n"))]}
mutual
  def model (n : JInt) : JResult JInt := do
    let n ← loop n
    .ok n
  partial_fixpoint
  def loop (n : JInt) : JResult JInt := do
    if Java.icmpeq n 0#32 then .ok n else
      let n := Java.isub n 1#32
      let n ← model n
      join n
  partial_fixpoint
  def join (n : JInt) : JResult JInt := loop n
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {methods := [.lifted method]}
achates_tv_test_equations doc model
achates_tv_source doc.methods
achates_tv_select doc.methods "Order#mixed(I)I"
achates_tv_component_member_at doc model 0
achates_tv_component_member_at doc model 1
achates_tv_component_member_at doc model 2
achates_tv_component_layout_begin doc model
achates_tv_component_layout_member doc model 0
achates_tv_component_layout_member doc model 1
achates_tv_component_layout_member doc model 2
achates_tv_component_layout_finish doc model 3
achates_tv_component_dependencies_at doc model 0
achates_tv_component_step_at doc model 0
achates_tv_component_dependencies_at doc model 1
achates_tv_component_step_at doc model 1
achates_tv_component_dependencies_at doc model 2
achates_tv_component_step_at doc model 2
achates_tv_packed_step doc model
achates_tv_packed_step doc loop
achates_tv_packed_step doc join
achates_tv_helper_scope doc model "excluded"
achates_tv_helper_scope doc loop "excluded"
achates_tv_helper_order_reached doc model "method"
achates_tv_helper_order_reached doc loop "loop"
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let model := mkConst ``model
  let loop := mkConst ``loop
  let join := mkConst ``join
  unless (← PreparedHelperOrder.get doc model .method).isEmpty do
    throwError "method order crossed a loop root"
  unless (← PreparedHelperOrder.get doc loop .loop) == [← PreparedComponent.index doc join] do
    throwError "loop order crossed a method root"
  PreparedHelperOrder.checkScope doc join (some ``loop)
  audit (← Walk.buildTyped doc (mkConst ``method) model)
  audit (← Walk.buildTypedBackward doc (mkConst ``method) model)
end MixedLoop

namespace Diamond
mutual
  def root (n : JInt) : JResult JInt := do
    let x ← left n
    right x
  partial_fixpoint
  def left (n : JInt) : JResult JInt := shared n
  partial_fixpoint
  def right (n : JInt) : JResult JInt := shared n
  partial_fixpoint
  def shared (n : JInt) : JResult JInt := root n
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {methods := []}
achates_tv_source doc.methods
achates_tv_component_member_at doc root 0
achates_tv_component_member_at doc root 1
achates_tv_component_member_at doc root 2
achates_tv_component_member_at doc root 3
achates_tv_component_layout_begin doc root
achates_tv_component_layout_member doc root 0
achates_tv_component_layout_member doc root 1
achates_tv_component_layout_member doc root 2
achates_tv_component_layout_member doc root 3
achates_tv_component_layout_finish doc root 4
achates_tv_component_dependencies_at doc root 0
achates_tv_component_step_at doc root 0
achates_tv_component_dependencies_at doc root 1
achates_tv_component_step_at doc root 1
achates_tv_component_dependencies_at doc root 2
achates_tv_component_step_at doc root 2
achates_tv_component_dependencies_at doc root 3
achates_tv_component_step_at doc root 3
achates_tv_helper_order_begin doc root "all"
achates_tv_helper_order_step doc root "all" 0
achates_tv_helper_order_step doc root "all" 1
achates_tv_helper_order_step doc root "all" 2
achates_tv_helper_order_step doc root "all" 3
achates_tv_helper_order_step doc root "all" 4
achates_tv_helper_order_step doc root "all" 5
achates_tv_helper_order_step doc root "all" 6
achates_tv_helper_order_step doc root "all" 7
achates_tv_helper_order_step doc root "all" 8
achates_tv_helper_order_step doc root "all" 9
achates_tv_helper_order_step doc root "all" 10
achates_tv_helper_order_step doc root "all" 11
achates_tv_helper_order_finish doc root "all" 12
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let order ← PreparedHelperOrder.get doc (mkConst ``root) .all
  let common ← PreparedComponent.index doc (mkConst ``shared)
  let left ← PreparedComponent.index doc (mkConst ``left)
  let right ← PreparedComponent.index doc (mkConst ``right)
  unless order == [common, left, right] || order == [common, right, left] do
    throwError "shared dependency was repeated or ordered after a user"
end Diamond

namespace Cycle
mutual
  def root (n : JInt) : JResult JInt := a n
  partial_fixpoint
  def a (n : JInt) : JResult JInt := do
    let x ← b n
    root x
  partial_fixpoint
  def b (n : JInt) : JResult JInt := a n
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {methods := []}
achates_tv_source doc.methods
achates_tv_component_member_at doc root 0
achates_tv_component_member_at doc root 1
achates_tv_component_member_at doc root 2
achates_tv_component_layout_begin doc root
achates_tv_component_layout_member doc root 0
achates_tv_component_layout_member doc root 1
achates_tv_component_layout_member doc root 2
achates_tv_component_layout_finish doc root 3
achates_tv_component_dependencies_at doc root 0
achates_tv_component_step_at doc root 0
achates_tv_component_dependencies_at doc root 1
achates_tv_component_step_at doc root 1
achates_tv_component_dependencies_at doc root 2
achates_tv_component_step_at doc root 2
achates_tv_helper_order_begin doc root "all"
achates_tv_helper_order_step doc root "all" 0
achates_tv_helper_order_step doc root "all" 1
achates_tv_helper_order_step doc root "all" 2
/-- error: tv.helper.order.cycle -/
#guard_msgs in
achates_tv_helper_order_step doc root "all" 3
-- The same failure repeats without publishing a state or a completed order.
/-- error: tv.helper.order.stage.unprepared -/
#guard_msgs in
achates_tv_helper_order_finish doc root "all" 4
/-- error: tv.helper.order.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedHelperOrder.get (mkConst ``doc) (mkConst ``root) .all

-- Excluded vertices are cut by the prepared scope, as at a method call.
achates_tv_helper_order_begin doc root "method"
/-- error: tv.helper.scope.unprepared -/
#guard_msgs in
achates_tv_helper_order_step doc root "method" 0
achates_tv_helper_scope doc a "excluded"
achates_tv_helper_order_step doc root "method" 0
achates_tv_helper_order_step doc root "method" 1
achates_tv_helper_order_finish doc root "method" 2
run_cmd liftTermElabM do
  unless (← PreparedHelperOrder.get (mkConst ``doc) (mkConst ``root) .method).isEmpty do
    throwError "excluded region was retained"

def poly.{u} (α : Type u) (x : α) : JResult α := poly α x
partial_fixpoint
achates_tv_component_member doc poly.{0} 0
achates_tv_component_dependencies doc poly.{0}
achates_tv_helper_order_begin doc poly.{0} "all"
achates_tv_helper_order_step doc poly.{0} "all" 0
achates_tv_helper_order_step doc poly.{0} "all" 1
achates_tv_helper_order_finish doc poly.{0} "all" 2
/-- error: tv.helper.order.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedHelperOrder.get (mkConst ``doc) (mkConst ``poly [Level.succ Level.zero]) .all
/-- error: tv.helper.closed -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `doc (mkConst ``Sem.Ir.Doc) fun doc => do
    discard <| PreparedHelperOrder.get doc (mkConst ``root) .all
end Cycle
end AchatesProof.Tv.PreparedHelperOrderTests
