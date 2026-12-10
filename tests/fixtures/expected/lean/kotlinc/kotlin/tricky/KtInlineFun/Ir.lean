import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#callMix(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }, { name := "b_iv", ty := .I }, { name := "_i_f_mixBits", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "l2" (.load (.local "a")) false), (.assign "b_iv" (.load (.local "b")) false), (.assign "_i_f_mixBits" (.const .I "0") false), (.assign "t1" (.binop "ixor" (.binop "ishl" (.load (.local "l2")) (.const .I "3")) (.binop "iushr" (.load (.local "b_iv")) (.const .I "2"))) false), (.assign "l2" (.load (.local "b")) false), (.assign "b_iv" (.load (.local "a")) false), (.assign "_i_f_mixBits" (.const .I "0") false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.binop "ixor" (.binop "ishl" (.load (.local "l2")) (.const .I "3")) (.binop "iushr" (.load (.local "b_iv")) (.const .I "2"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#callTwice(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_iv", ty := .I }, { name := "_i_f_twice", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x_iv" (.load (.local "a")) false), (.assign "_i_f_twice" (.const .I "0") false), (.assign "t1" (.binop "iadd" (.binop "imul" (.load (.local "x_iv")) (.const .I "2")) (.const .I "1")) false), (.assign "x_iv" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "_i_f_twice" (.const .I "0") false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.binop "iadd" (.binop "imul" (.load (.local "x_iv")) (.const .I "2")) (.const .I "1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#callWiden(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "l3", ty := .I }, { name := "b_iv", ty := .J }, { name := "_i_f_widenSum", ty := .I }, { name := "t1", ty := .J }], body := [(.assign "l3" (.load (.local "a")) false), (.assign "b_iv" (.load (.local "b")) false), (.assign "_i_f_widenSum" (.const .I "0") false), (.assign "t1" (.binop "ladd" (.conv "i2l" (.load (.local "l3"))) (.binop "lmul" (.load (.local "b_iv")) (.const .J "3"))) false), (.assign "l3" (.load (.local "a")) false), (.assign "b_iv" (.const .J "1") false), (.assign "_i_f_widenSum" (.const .I "0") false), (.ret (some (.binop "lsub" (.load (.local "t1")) (.binop "ladd" (.conv "i2l" (.load (.local "l3"))) (.binop "lmul" (.load (.local "b_iv")) (.const .J "3"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#inlineInArgument(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_iv", ty := .I }, { name := "_i_f_twice", ty := .I }, { name := "_i_f_mixBits", ty := .I }], body := [(.assign "x_iv" (.load (.local "a")) false), (.assign "_i_f_twice" (.const .I "0") false), (.assign "x_iv" (.binop "iadd" (.binop "imul" (.load (.local "x_iv")) (.const .I "2")) (.const .I "1")) false), (.assign "_i_f_twice" (.load (.local "b")) false), (.assign "_i_f_mixBits" (.const .I "0") false), (.ret (some (.binop "ixor" (.binop "ishl" (.load (.local "x_iv")) (.const .I "3")) (.binop "iushr" (.load (.local "_i_f_twice")) (.const .I "2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#mixBits(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_i_f_mixBits", ty := .I }], body := [(.assign "_i_f_mixBits" (.const .I "0") false), (.ret (some (.binop "ixor" (.binop "ishl" (.load (.local "a")) (.const .I "3")) (.binop "iushr" (.load (.local "b")) (.const .I "2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#nestedTwice(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_iv", ty := .I }, { name := "_i_f_twice", ty := .I }], body := [(.assign "x_iv" (.load (.local "a")) false), (.assign "_i_f_twice" (.const .I "0") false), (.assign "x_iv" (.binop "iadd" (.binop "imul" (.load (.local "x_iv")) (.const .I "2")) (.const .I "1")) false), (.assign "_i_f_twice" (.const .I "0") false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x_iv")) (.const .I "2")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#shadowedNames(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "l3", ty := .I }, { name := "b_iv", ty := .I }, { name := "_i_f_mixBits", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "b" (.binop "imul" (.load (.local "a")) (.const .I "3")) false), (.assign "l3" (.load (.local "b")) false), (.assign "b_iv" (.load (.local "a")) false), (.assign "_i_f_mixBits" (.const .I "0") false), (.assign "t1" (.binop "ixor" (.binop "ishl" (.load (.local "l3")) (.const .I "3")) (.binop "iushr" (.load (.local "b_iv")) (.const .I "2"))) false), (.assign "l3" (.load (.local "a")) false), (.assign "b_iv" (.const .I "0") false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.binop "iadd" (.binop "imul" (.load (.local "l3")) (.const .I "2")) (.const .I "1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#twice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_i_f_twice", ty := .I }], body := [(.assign "_i_f_twice" (.const .I "0") false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "2")) (.const .I "1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineFunKt#widenSum(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "_i_f_widenSum", ty := .I }], body := [(.assign "_i_f_widenSum" (.const .I "0") false), (.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.binop "lmul" (.load (.local "b")) (.const .J "3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8705e48fe3f668b83463c67dfb50552f50308c100d4e4675b32b34cd468a1206"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtInlineFunKt#callMix(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#callTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#callWiden(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#inlineInArgument(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#mixBits(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#nestedTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#shadowedNames(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#twice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineFunKt#widenSum(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
