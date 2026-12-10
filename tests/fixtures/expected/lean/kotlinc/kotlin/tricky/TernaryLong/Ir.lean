import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#abs(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.unop "lneg" (.load (.local "a"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#asOperand(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) false)] [(.assign "s0" (.binop "lsub" (.load (.local "b")) (.load (.local "a"))) false)]), (.ret (some (.binop "lmul" (.load (.local "s0")) (.const .J "5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#constArms(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .J "-4294967296") false)] [(.assign "s0" (.const .J "4294967296") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#intCondition(IJJ)J", params := [{ name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "c")) (.const .I "0")) [(.assign "s0" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) false)] [(.assign "s0" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#max(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#min(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#orOne(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .J "1") false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#pick(ZJJ)J", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryLongKt#selectEq(JJJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.load (.local "y")) false)] [(.assign "s0" (.load (.local "x")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "88728d41f2b0634610e431ebda4a3400db4088e635c2097b4c862dfd86a0d9d9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TernaryLongKt#abs(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#asOperand(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#constArms(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#intCondition(IJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#max(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#min(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#orOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#pick(ZJJ)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryLongKt#selectEq(JJJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
