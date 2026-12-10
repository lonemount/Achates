import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#atEnds(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "l1" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.const .I "-2147483648") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "0") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpgt" (.load (.local "l1")) (.const .I "2147483647")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#bucket(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "l1" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.const .I "1") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "6")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "6") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "11")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "11") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "101")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#grade(I)I", params := [{ name := "score", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "score")) (.const .I "90")) [(.ite (.cmp "icmplt" (.load (.local "score")) (.const .I "80")) [(.ite (.cmp "icmplt" (.load (.local "score")) (.const .I "70")) [(.ite (.cmp "icmplt" (.load (.local "score")) (.const .I "60")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])] [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "4") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#inOut(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "l1" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.const .I "0") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "10")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "0") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "5")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#longRange(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .J }, { name := "s0", ty := .I }], body := [(.assign "l2" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.const .J "0") (.load (.local "l2"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "l2")) (.const .J "10")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.binop "lcmp" (.const .J "10") (.load (.local "l2"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "l2")) (.const .J "4294967297")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "3") false)] [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#mixedBranches(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "l1" (.load (.local "x")) false), (.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "1") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "4")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "l1")) (.const .I "7")) [(.ite (.cmp "icmpgt" (.const .I "-5") (.load (.local "l1"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "400") false)])] [(.assign "s0" (.const .I "300") false)])] [(.assign "s0" (.const .I "200") false)])] [(.assign "s0" (.const .I "100") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenRangesKt#subjectUsed(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "s0", ty := .I }, { name := "r", ty := .I }], body := [(.assign "y" (.binop "imul" (.load (.local "x")) (.const .I "2")) false), (.ite (.cmp "icmpgt" (.const .I "0") (.load (.local "y"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "y")) (.const .I "10")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.const .I "10") (.load (.local "y"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "y")) (.const .I "20")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.unop "ineg" (.load (.local "y"))) false)] [(.assign "s0" (.binop "isub" (.load (.local "y")) (.const .I "10")) false)])] [(.assign "s0" (.load (.local "y")) false)]), (.assign "r" (.load (.local "s0")) false), (.ret (some (.binop "iadd" (.load (.local "r")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5fd9d99a4ce174af1da0d0433bce2992293460610cf9b5338fffae48f31b6b6b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtWhenRangesKt#atEnds(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenRangesKt#bucket(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenRangesKt#grade(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenRangesKt#inOut(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenRangesKt#longRange(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenRangesKt#mixedBranches(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenRangesKt#subjectUsed(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
