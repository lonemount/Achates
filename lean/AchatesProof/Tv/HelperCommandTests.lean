import AchatesProof.Tv.TestWords
import AchatesProof.Tv.Tactic

namespace AchatesProof.Tv.HelperCommandTests
open Lean Meta Sem Sem.Ir

def load (name : String) : Ir.Expr := .load (.local name)
def helper : Method := {
  id := "helper#fill$default([ILjava/lang/Object;)V"
  params := [{name := "a", ty := .arr .I}, {name := "marker", ty := .cls "java.lang.Object", kind := .marker}]
  body := [.checkNonnull (.local "a"), .checkIndex (.local "a") (.const .I "0"),
    .store (.elem (.local "a") (.const .I "0")) (.const .I "7"), .ret none] }
def caller : Method := {
  id := "helper#caller([I)V", params := [{name := "a", ty := .arr .I}],
  body := [.call helper.id [load "a"], .ret none] }
def callerTwo : Method := {caller with id := "helper#callerTwo([I)V"}
def scalar : Method := {
  id := "helper#scalar$default(ILjava/lang/Object;)I",
  params := [{name := "x", ty := .I}, {name := "marker", ty := .cls "java.lang.Object", kind := .marker}],
  ret := {ty := .I}, body := [.ret (some (load "x"))] }
def scalarCaller : Method := {
  id := "helper#scalarCaller(I)I", params := [{name := "x", ty := .I}],
  ret := {ty := .I}, locals := [{name := "r", ty := .I}],
  body := [.assign "r" (.call scalar.id [load "x"]), .ret (some (load "r"))] }
def doc : Doc := { methods := [.lifted helper, .lifted caller, .lifted callerTwo, .lifted scalar, .lifted scalarCaller] }
def words : List Word := [.nonnull 0, .unshared 0]
def entries : List (String × List Nat × List Word) := [(caller.id, [0], words), (callerTwo.id, [0], words), (scalarCaller.id, [], [])]
def helpers : List (String × List Nat × List Word) := [(helper.id, [0], words), (scalar.id, [], [])]
def fill (a : JArrayRef JInt) : JResult (JArrayRef JInt) := do
  Java.checkNonnull a
  Java.checkIndex a 0#32
  let a ← Java.iastore a 0#32 7#32
  .ok (some a)
def callFill (a : JArrayRef JInt) : JResult (JArrayRef JInt) := do
  let a ← fill a
  .ok a
def scalarModel (x : JInt) : JResult JInt := .ok x
def callScalar (x : JInt) : JResult JInt := do
  let r ← scalarModel x
  .ok r

achates_tv_helper doc "helper#fill$default([ILjava/lang/Object;)V" fill
run_cmd Elab.Command.liftTermElabM do
  let type ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulations
    #[mkConst ``doc, mkStrLit "helper#fill$default([ILjava/lang/Object;)V", mkConst ``fill,
      ← mkListLit (mkConst ``Nat) [mkNatLit 0], mkConst ``words]
  unless ← ReferenceCall.recorded type do throwError "helper certificate missing"
example : tv doc caller.id callFill [0] (tv_test_words% doc caller.id) := by achates_tv
example : tv doc callerTwo.id callFill [0] (tv_test_words% doc callerTwo.id) := by achates_tv

achates_tv_helper doc "helper#scalar$default(ILjava/lang/Object;)I" scalarModel
run_cmd Elab.Command.liftTermElabM do
  let type ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulations
    #[mkConst ``doc, mkStrLit "helper#scalar$default(ILjava/lang/Object;)I", mkConst ``scalarModel,
      ← mkListLit (mkConst ``Nat) [], ← mkListLit (mkConst ``Word) []]
  if ← ReferenceCall.recorded type then throwError "scalar helper recorded a certificate"
example : tv doc scalarCaller.id callScalar [] (tv_test_words% doc scalarCaller.id) := by achates_tv

-- A first scalar helper in a new document must add no declaration at all.
elab "helper_without_declarations " body:command : command => do
  let count := fun env : Environment => env.constants.fold (init := 0) fun n _ _ => n + 1
  let before := count (← getEnv)
  Elab.Command.elabCommand body
  unless count (← getEnv) == before do throwError "scalar helper added a declaration"

namespace ScalarOnly
 def doc : Doc := {methods := [.lifted scalar]}
 def entries : List (String × List Nat × List Word) := []
 def helpers : List (String × List Nat × List Word) := [(scalar.id, [], [])]
 helper_without_declarations
 achates_tv_helper doc "helper#scalar$default(ILjava/lang/Object;)I" scalarModel
end ScalarOnly

/-- error: achates_tv_helper: helper#caller([I)V: method has an Ir.entries row -/
#guard_msgs in
achates_tv_helper doc "helper#caller([I)V" callFill
/-- error: achates_tv_helper: missing: no Ir.helpers row -/
#guard_msgs in
achates_tv_helper doc "missing" fill

-- A wrong model cannot populate the cache with the expected certificate.
def wrong (a : JArrayRef JInt) : JResult (JArrayRef JInt) := .ok a
/--
error: achates_tv_helper: helper#fill$default([ILjava/lang/Object;)V: reference callee helper#fill$default([ILjava/lang/Object;)V: stuck at statement /body/0 (check.nonnull), forward
expected the model's checked bind
-/
#guard_msgs in
achates_tv_helper doc "helper#fill$default([ILjava/lang/Object;)V" wrong
end AchatesProof.Tv.HelperCommandTests
