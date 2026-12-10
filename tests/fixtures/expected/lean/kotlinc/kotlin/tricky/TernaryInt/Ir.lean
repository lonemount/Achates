import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#abs(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.unop "ineg" (.load (.local "a"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#asOperand(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.binop "isub" (.load (.local "b")) (.load (.local "a"))) false)] [(.assign "s0" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "s0")) (.const .I "3")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#clampBelow(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#compoundArm(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "r" (.binop "ixor" (.load (.local "a")) (.const .I "5")) false), (.assign "s0" (.load (.local "r")) false), (.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "7")) [(.assign "s1" (.const .I "2") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "r" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#constArms(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "-100") false)] [(.assign "s0" (.const .I "100") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#max(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#min(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#onFlag(ZII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#selectEq(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "y")) false)] [(.assign "s0" (.load (.local "x")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#selectLe(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.binop "imul" (.load (.local "b")) (.const .I "3")) false)] [(.assign "s0" (.binop "imul" (.load (.local "a")) (.const .I "2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#selectNe(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.binop "isub" (.load (.local "b")) (.load (.local "a"))) false)] [(.assign "s0" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryIntKt#stackNames(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s0_1", ty := .I }, { name := "t1", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.binop "imul" (.load (.local "a")) (.const .I "3")) false), (.ite (.cmp "icmple" (.load (.local "s0")) (.const .I "5")) [(.assign "s0_1" (.unop "ineg" (.load (.local "s0"))) false)] [(.assign "s0_1" (.load (.local "s0")) false)]), (.assign "t1" (.load (.local "s0_1")) false), (.assign "s0_1" (.load (.local "t1")) false), (.ite (.cmp "icmpge" (.load (.local "s0")) (.load (.local "t1"))) [(.assign "s1" (.load (.local "t1")) false)] [(.assign "s1" (.load (.local "s0")) false)]), (.ret (some (.binop "iadd" (.load (.local "s0_1")) (.load (.local "s1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "013cf735d69d5237ab0ba498f36a17bb0a81713e0720464573f1df46c1fabaa3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TernaryIntKt#abs(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#asOperand(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#clampBelow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#compoundArm(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#constArms(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#max(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#min(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#onFlag(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#selectEq(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#selectLe(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#selectNe(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryIntKt#stackNames(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
