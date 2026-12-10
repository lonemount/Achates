import AchatesProof.Tv.Tactic
import AchatesProof.Tv.TestWords

/-! Three reached reference methods force an asymmetric balanced conjunction.
Every root checks the complete public correspondence, including both of its
recursive callees, without a verdict fixture or a changed model statement. -/
namespace AchatesProof.Tv.ContextualRecursionTests
open Sem Sem.Ir Sem.Tv

private def load (name : String) : Ir.Expr := .load (.local name)

def first : Method := {
  id := "Context#first([II)I"
  params := [{name := "a",ty := .arr .I},{name := "n",ty := .I}]
  ret := {ty := .I}
  body := [.ite (.cmp "icmpgt" (load "n") (.const .I "0"))
    [.assign "r" (.call "Context#second([II)I"
      [load "a", .binop "isub" (load "n") (.const .I "1")] (some "static")),
     .ret (some (load "r"))]
    [.ret (some (load "n"))]]}

def second : Method := {first with
  id := "Context#second([II)I"
  body := [.assign "r" (.call "Context#third([II)I" [load "a",load "n"] (some "static")),
    .ret (some (load "r"))]}

def third : Method := {first with
  id := "Context#third([II)I"
  body := [.assign "r" (.call "Context#first([II)I" [load "a",load "n"] (some "static")),
    .ret (some (load "r"))]}

mutual
  def firstModel (a : JArrayRef JInt) (n : JInt) : JResult JInt := do
    if Java.icmpgt n 0#32 then
      let r ← secondModel a (Java.isub n 1#32)
      .ok r
    else .ok n
  partial_fixpoint

  def secondModel (a : JArrayRef JInt) (n : JInt) : JResult JInt := do
    let r ← thirdModel a n
    .ok r
  partial_fixpoint

  def thirdModel (a : JArrayRef JInt) (n : JInt) : JResult JInt := do
    let r ← firstModel a n
    .ok r
  partial_fixpoint
end

def doc : Doc := {methods := [.lifted third,.lifted first,.lifted second]}
def entries : List (String × List Nat × List Word) := [
  (first.id,[],tv_test_words% doc first.id),
  (second.id,[],tv_test_words% doc second.id),
  (third.id,[],tv_test_words% doc third.id)]

achates_tv_test_equations doc firstModel
achates_tv_metadata_source entries
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata doc "entries" entries
achates_tv_forward_target doc (.lifted first) firstModel "reference"
achates_tv_forward_target doc (.lifted second) secondModel "reference"
achates_tv_forward_target doc (.lifted third) thirdModel "reference"

theorem first_tv : tv doc first.id firstModel [] (tv_test_words% doc first.id) := by achates_tv
theorem second_tv : tv doc second.id secondModel [] (tv_test_words% doc second.id) := by achates_tv
theorem third_tv : tv doc third.id thirdModel [] (tv_test_words% doc third.id) := by achates_tv

run_cmd Lean.Elab.Command.liftTermElabM do
  for name in [``first_tv, ``second_tv, ``third_tv] do
    unless (← Lean.collectAxioms name).all
        (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
      throwError "reference cycle has unexpected axioms"

namespace ReorderedLoop

-- The join precedes the loop root in Lean's metadata. Both branches reach
-- the same join with different scalar arguments; the array keeps this on
-- the reference proof path without requiring an ownership fixture.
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

achates_tv_test_equations doc loopRoot

run_cmd Lean.Elab.Command.liftTermElabM do
  let some info := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← Lean.getEnv) ``loopRoot
    | throwError "missing reordered loop metadata"
  unless info.declNames[1]? == some ``loopRoot do throwError "loop root must exercise index one"

theorem loop_tv : tv doc method.id model [] (tv_test_words% doc method.id) := by achates_tv

run_cmd Lean.Elab.Command.liftTermElabM do
  unless (← Lean.collectAxioms ``loop_tv).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "reordered reference loop has unexpected axioms"

end ReorderedLoop

end AchatesProof.Tv.ContextualRecursionTests
