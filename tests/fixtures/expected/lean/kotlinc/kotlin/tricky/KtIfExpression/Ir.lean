import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#abs(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.load (.local "x")) false)] [(.assign "s0" (.unop "ineg" (.load (.local "x"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#asStatement(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "5")) [(.assign "r" (.const .I "2") false)] [(.assign "r" (.const .I "1") false)]), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "100")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "10")) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#chained(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "10")) [(.assign "s0" (.const .I "2") false)] [(.assign "s0" (.const .I "1") false)])] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#inCondition(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ite (.cmp "icmple" (.load (.local "s0")) (.const .I "10")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#longIf(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.binop "lsub" (.load (.local "b")) (.load (.local "a"))) false)] [(.assign "s0" (.binop "lsub" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#maxOf3(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmple" (.load (.local "b")) (.load (.local "c"))) [(.assign "s0" (.load (.local "c")) false)] [(.assign "s0" (.load (.local "b")) false)])] [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "c"))) [(.assign "s0" (.load (.local "c")) false)] [(.assign "s0" (.load (.local "a")) false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtIfExpressionKt#noElseUnit(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "3")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9f1f4f9cf82f6d7c38ca573c9582303cd311d77feec40ccf662d8579c391e9d0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtIfExpressionKt#abs(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtIfExpressionKt#asStatement(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtIfExpressionKt#chained(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtIfExpressionKt#inCondition(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtIfExpressionKt#longIf(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtIfExpressionKt#maxOf3(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtIfExpressionKt#noElseUnit(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
