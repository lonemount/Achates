import AchatesProof.Tv.ReadPreservation

namespace ReadFlowRegression
open Sem Sem.Ir Sem.Tv
private def load (name : String) : Ir.Expr := .load (.local name)
private def table : Ir.Expr := .load (.static "flow.Tables" "T" (.arr .I))
private def fresh : List Stmt := [.checkNewsize (.const .I "2"),
  .assign "a" (.newarray (.arr .I) (.const .I "2"))]
private def write : List Stmt := [.checkNonnull (.local "a"),
  .checkIndex (.local "a") (.const .I "0"),
  .store (.elem (.local "a") (.const .I "0")) (.const .I "9")]

def reset : Method := {
  id := "flow.C#reset()V",ret := {ty := .V},
  locals := [{name := "a",ty := .arr .I}],
  body := [.assign "a" table] ++ fresh ++ write ++ [.ret none]}
def dead : Method := {
  id := "flow.C#dead()V",ret := {ty := .V},
  locals := [{name := "a",ty := .arr .I},{name := "x",ty := .arr .I}],
  body := [.assign "a" table,.assign "x" (.const (.arr .I) "null"),
    .ite (.nullcmp "notnull" (load "x")) write [],.ret none]}
def throws : Method := {dead with
  id := "flow.C#throws()V",body := [
  .assign "x" (.const (.arr .I) "null"),.assign "a" table,
  .checkNonnull (.local "x")] ++ write ++ [.ret none]}
def join : Method := {reset with
  id := "flow.C#join([II)V",
  params := [{name := "p",ty := .arr .I},{name := "c",ty := .I}],body := [
  .ite (.cmp "icmpne" (load "c") (.const .I "0"))
    [.assign "a" table] [.assign "a" (load "p")]] ++ fresh ++ write ++ [.ret none]}
def copyNull : Method := {dead with
  id := "flow.C#copyNull()V",
  locals := dead.locals ++ [{name := "y",ty := .arr .I}],body := [
  .assign "a" table,.assign "x" (.const (.arr .I) "null"),.assign "y" (load "x"),
  .assign "x" (.newarray (.arr .I) (.const .I "2")),.checkNonnull (.local "y")] ++ write ++ [.ret none]}

def badWrite : Method := {reset with
  id := "flow.C#badWrite()V",body := [.assign "a" table] ++ write ++ [.ret none]}
def staleNull : Method := {dead with
  id := "flow.C#staleNull()V",body := [
  .assign "a" table,.assign "x" (.const (.arr .I) "null"),
  .assign "x" (.newarray (.arr .I) (.const .I "2")),
  .ite (.nullcmp "notnull" (load "x")) write [],.ret none]}
def oneArm : Method := {join with
  id := "flow.C#oneArm([II)V",body := [
  .ite (.cmp "icmpne" (load "c") (.const .I "0"))
    ([.assign "a" table] ++ fresh) [.assign "a" table]] ++ write ++ [.ret none]}
def doc : Doc := {methods := [.lifted reset,.lifted dead,.lifted throws,.lifted join,.lifted copyNull,
  .lifted badWrite,.lifted staleNull,.lifted oneArm]}

def Frame (method : Method) (entry : Entry) : Prop := ∀ heap statics value,
    run doc method.id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value)) →
    HeapFrame entry.heap heap (ReadScope entry)

open Lean Meta Elab Tactic in
elab "flow_frame " doc:term " using " method:term " at " entry:term : tactic => do
  let goal ← getMainGoal
  goal.withContext do
    let doc ← Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let method ← Term.elabTermEnsuringType method (mkConst ``Sem.Ir.Method)
    let entry ← Term.elabTermEnsuringType entry (mkConst ``Sem.Entry)
    goal.assign (← AchatesProof.Tv.ReadFlow.buildFrame doc method entry)
  replaceMainGoal []

example (entry : Entry) : Frame reset entry := by
  flow_frame doc using reset at entry

theorem overwritten_static (entry : Entry) : Frame reset entry := by
  achates_tv_read_frame doc using reset at entry
theorem constant_dead_branch (entry : Entry) : Frame dead entry := by
  achates_tv_read_frame doc using dead at entry
theorem constant_throw_prefix (entry : Entry) : Frame throws entry := by
  achates_tv_read_frame doc using throws at entry
theorem overwritten_join (entry : Entry) : Frame join entry := by
  achates_tv_read_frame doc using join at entry
theorem copied_null_is_separate_from_its_rebound_source (entry : Entry) : Frame copyNull entry := by
  achates_tv_read_frame doc using copyNull at entry

/--
error: stuck at statement /body/0 (assign), preservation
read-frame write dependency reaches a static reference
-/
#guard_msgs in
example (entry : Entry) : Frame badWrite entry := by
  achates_tv_read_frame doc using badWrite at entry

/--
error: stuck at statement /body/0 (assign), preservation
read-frame write dependency reaches a static reference
-/
#guard_msgs in
example (entry : Entry) : Frame staleNull entry := by
  achates_tv_read_frame doc using staleNull at entry

/--
error: stuck at statement /body/0/then/0 (assign), preservation
read-frame write dependency reaches a static reference
-/
#guard_msgs in
example (entry : Entry) : Frame oneArm entry := by
  achates_tv_read_frame doc using oneArm at entry

#print axioms Sem.Tv.ReadFlow.assignment
#print axioms Sem.Tv.ReadFlow.store
#print axioms Sem.Tv.ReadFlow.body_cons
#print axioms Sem.Tv.ReadFlow.branch
#print axioms Sem.Tv.ReadFlow.branch_known
#print axioms Sem.Tv.ReadFlow.nonnull_abort
#print axioms Sem.Tv.ReadFlow.run_frame
#print axioms overwritten_static
#print axioms constant_dead_branch
#print axioms constant_throw_prefix
#print axioms overwritten_join
#print axioms copied_null_is_separate_from_its_rebound_source
end ReadFlowRegression
