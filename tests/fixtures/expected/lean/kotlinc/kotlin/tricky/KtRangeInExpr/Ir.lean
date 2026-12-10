import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#andOfTwo(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.const .I "1") (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "10")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.block 0 [(.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "1") (.load (.local "y"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "y")) (.const .I "10")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#flagsAdded(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "f", ty := .I }, { name := "g", ty := .I }, { name := "s1", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpgt" (.load (.local "x")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.assign "f" (.load (.local "s0")) false), (.ite (.cmp "icmpgt" (.const .I "0") (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "4")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "g" (.load (.local "s0")) false), (.ite (.cmp "icmpeq" (.load (.local "f")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ite (.cmp "icmpeq" (.load (.local "g")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "2") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#inLiteral(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.const .I "5") (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "11")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#inLong(JJJ)Z", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "a")) (.load (.local "x"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#inVariables(III)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpgt" (.load (.local "x")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#notInLiteral(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.const .I "5") (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "11")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#notInLong(J)Z", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.const .J "-3") (.load (.local "x"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "x")) (.const .J "4294967297")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRangeInExprKt#notInVariables(III)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpgt" (.load (.local "x")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3a8359e8d2c466adecdf0a6abd8355ac60f95a5d223399310c374259832eeedf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtRangeInExprKt#andOfTwo(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#flagsAdded(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#inLiteral(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#inLong(JJJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#inVariables(III)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#notInLiteral(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#notInLong(J)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRangeInExprKt#notInVariables(III)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
