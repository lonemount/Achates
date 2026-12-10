import AchatesProof.Tv.Tactic
import AchatesProof.Tv.TestWords

namespace AchatesProof.Tv.ReferenceDivisionTests
open Sem Sem.Ir Sem.Tv

private def load (name : String) : Ir.Expr := .load (.local name)
private def int (value : String) : Ir.Expr := .const .I value

/-- `for (i = 0; i < xs.length; i++) s += i / 3 + i / 5`. -/
def method : Method := {
  id := "test.Array#twoDivisions([I)I"
  params := [{name := "xs",ty := .arr .I}]
  ret := {ty := .I}
  locals := [{name := "s",ty := .I},{name := "i",ty := .I}]
  body := [.assign "s" (int "0"),.assign "i" (int "0"),
    .loop 0 [.checkNonnull (.local "xs"),
      .ite (.cmp "icmpge" (load "i") (.alen (.local "xs"))) [.brk 0] [],
      .checkDivisor (int "3"),.checkDivisor (int "5"),
      .assign "s" (.binop "iadd" (load "s") (.binop "iadd"
        (.binop "idiv" (load "i") (int "3")) (.binop "idiv" (load "i") (int "5")))),
      .assign "i" (.binop "iadd" (load "i") (int "1"))],
    .ret (some (load "s"))]}

def doc : Doc := {methods := [.lifted method]}

def loop (xs : JArrayRef JInt) (s i : JInt) : JResult JInt := do
  Java.checkNonnull xs
  let len ← Java.arraylength xs
  if Java.icmpge i len then .ok s
  else
    Java.checkDivisor 3#32
    Java.checkDivisor 5#32
    let q1 ← Java.idiv i 3#32
    let q2 ← Java.idiv i 5#32
    loop xs (Java.iadd s (Java.iadd q1 q2)) (Java.iadd i 1#32)
partial_fixpoint

def model (xs : JArrayRef JInt) : JResult JInt := do
  let s ← loop xs 0#32 0#32
  .ok s

achates_tv_test_equations doc model

theorem two_divisions_tv : tv doc method.id model [] (tv_test_words% doc method.id) := by
  achates_tv

def wrongLoop (xs : JArrayRef JInt) (s i : JInt) : JResult JInt := do
  Java.checkNonnull xs
  let len ← Java.arraylength xs
  if Java.icmpge i len then .ok s
  else
    Java.checkDivisor 3#32
    Java.checkDivisor 5#32
    let q1 ← Java.idiv i 3#32
    let _q2 ← Java.idiv i 5#32
    wrongLoop xs (Java.iadd s (Java.iadd q1 q1)) (Java.iadd i 1#32)
partial_fixpoint

def wrongModel (xs : JArrayRef JInt) : JResult JInt := do
  let s ← wrongLoop xs 0#32 0#32
  .ok s

achates_tv_test_equations doc wrongModel

-- For an array of length four, the i = 3 iteration adds 1 in the IR and 2 in the model.
/--
error: achates_tv: Sem.Ir.Method.id AchatesProof.Tv.ReferenceDivisionTests.method: stuck at statement /body/2/body/5 (assign), forward
loop local "s" differs from the walk's state
-/
#guard_msgs in
example : tv doc method.id wrongModel [] (tv_test_words% doc method.id) := by
  achates_tv

/-- Return `8 / d - xs.length % 3`. The length bind follows the quotient. -/
def lengthMethod : Method := {
  id := "test.Array#lengthRemainder([II)I"
  params := [{name := "xs",ty := .arr .I},{name := "d",ty := .I}]
  ret := {ty := .I}
  body := [.checkDivisor (load "d"),.checkNonnull (.local "xs"),.checkDivisor (int "3"),
    .ret (some (.binop "isub" (.binop "idiv" (int "8") (load "d"))
      (.binop "irem" (.alen (.local "xs")) (int "3"))))]}

def lengthDoc : Doc := {methods := [.lifted lengthMethod]}

def lengthModel (finish : JInt → JInt → JInt) (xs : JArrayRef JInt) (d : JInt) : JResult JInt := do
  Java.checkDivisor d
  Java.checkNonnull xs
  Java.checkDivisor 3#32
  let q ← Java.idiv 8#32 d
  let len ← Java.arraylength xs
  let r ← Java.irem len 3#32
  .ok (finish q r)

theorem length_remainder_tv :
    tv lengthDoc lengthMethod.id (lengthModel Java.isub) [] (tv_test_words% lengthDoc lengthMethod.id) := by
  achates_tv

-- For d = 2 and an array of length one, the model returns 5 in place of 3.
/--
error: achates_tv: Sem.Ir.Method.id AchatesProof.Tv.ReferenceDivisionTests.lengthMethod: stuck at statement /body/3 (return), forward
entry preservation is not reflexive
-/
#guard_msgs in
example : tv lengthDoc lengthMethod.id (lengthModel Java.iadd) [] (tv_test_words% lengthDoc lengthMethod.id) := by
  achates_tv

end AchatesProof.Tv.ReferenceDivisionTests
