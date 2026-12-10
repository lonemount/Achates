import AchatesProof.Tv.Tactic
import AchatesProof.Tv.TestWords

namespace Sem.Tv.TotalEntryTests
open Ir

-- Production scalar and reference paths prove existence before agreement.
def scalar : Method := {
  id := "total.Entry#scalar(I)I"
  params := [{name := "x",ty := .I}]
  ret := {ty := .I}
  body := [.ret (some (.load (.local "x")))]}
def scalarDoc : Doc := {methods := [.lifted scalar]}
def identity (x : JInt) : JResult JInt := .ok x
theorem scalar_tv : tv scalarDoc scalar.id identity [] (tv_test_words% scalarDoc scalar.id) := by achates_tv

def constant (_ : JInt) : JResult JInt := .ok 0#32

theorem scalar_selection : findMethod scalarDoc "total.Entry#scalar(I)I" = some (.lifted scalar) :=
  rfl

theorem entry_total_for_another_function :
    EntryTotal scalarDoc "total.Entry#scalar(I)I" constant (tv_test_words% scalarDoc scalar.id) := by
  run_tac
    let doc := Lean.mkConst ``scalarDoc
    let id := Lean.mkStrLit "total.Entry#scalar(I)I"
    let goal ← Lean.Elab.Tactic.getMainGoal
    let type ← goal.getType
    AchatesProof.Tv.TotalEntry.prepare doc id (Lean.mkConst ``scalar) (Lean.mkConst ``identity)
      type.appArg! (Lean.mkConst ``scalar_selection)
    goal.assign (← AchatesProof.Tv.TotalEntry.get type doc id (Lean.mkConst ``constant))

def array : Method := {
  id := "total.Entry#array([[C)I"
  params := [{name := "a",ty := .arr (.arr .C)}]
  ret := {ty := .I}
  body := [.ret (some (.const .I "0"))]}
def arrayDoc : Doc := {methods := [.lifted array]}
def arrayModel (_ : JArrayRef (JArrayRef JChar)) : JResult JInt := .ok 0#32
theorem array_tv : tv arrayDoc array.id arrayModel [] (tv_test_words% arrayDoc array.id) := by achates_tv

-- An operation replacement with matching metadata cannot borrow the library
-- application's existence proof.
abbrev empty : Fn (JInt → JResult JInt) where
  Result := JInt
  resultAbs := inferInstance
  params := [{ty := .I}]
  applyAt _ _ _ _ _ := none
  unchangedAt _ _ _ _ _ _ := True

example : True := by
  fail_if_success
    have : @tv _ scalarDoc scalar.id empty identity [] (tv_test_words% scalarDoc scalar.id) := by achates_tv
  trivial

#print axioms scalar_tv
#print axioms array_tv

end Sem.Tv.TotalEntryTests
