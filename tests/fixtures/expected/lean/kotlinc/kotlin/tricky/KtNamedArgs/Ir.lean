import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#namedEvalOrder([I)I", params := [{ name := "t", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }, { name := "t2", ty := .I }, { name := "l2", ty := .I }, { name := "t3", ty := .I }, { name := "l3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "t")), (.assign "t1" (.call "tricky.KtNamedArgsKt#tick([II)I" [(.load (.local "t")), (.const .I "1")] none)), (.assign "l1" (.load (.local "t1")) false), (.assign "t2" (.call "tricky.KtNamedArgsKt#tick([II)I" [(.load (.local "t")), (.const .I "2")] none)), (.assign "l2" (.load (.local "t2")) false), (.assign "t3" (.call "tricky.KtNamedArgsKt#tick([II)I" [(.load (.local "t")), (.const .I "3")] none)), (.assign "l3" (.load (.local "t3")) false), (.assign "t4" (.call "tricky.KtNamedArgsKt#weigh(III)I" [(.load (.local "l2")), (.load (.local "l3")), (.load (.local "l1"))] none)), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I", params := [{ name := "t", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }, { name := "t2", ty := .I }, { name := "l2", ty := .I }, { name := "t3", ty := .I }, { name := "l3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "t")), (.assign "t1" (.call "tricky.KtNamedArgsKt#tick([II)I" [(.load (.local "t")), (.const .I "4")] none)), (.assign "l1" (.load (.local "t1")) false), (.assign "t2" (.call "tricky.KtNamedArgsKt#tick([II)I" [(.load (.local "t")), (.const .I "5")] none)), (.assign "l2" (.load (.local "t2")) false), (.assign "t3" (.call "tricky.KtNamedArgsKt#tick([II)I" [(.load (.local "t")), (.const .I "6")] none)), (.assign "l3" (.load (.local "t3")) false), (.assign "t4" (.call "tricky.KtNamedArgsKt#weigh(III)I" [(.load (.local "l1")), (.load (.local "l3")), (.load (.local "l2"))] none)), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#namedLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "tricky.KtNamedArgsKt#scale(JI)J" [(.load (.local "x")), (.load (.local "k"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#namedMixed(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtNamedArgsKt#weigh(III)I" [(.load (.local "x")), (.load (.local "z")), (.load (.local "y"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#namedReorder(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtNamedArgsKt#weigh(III)I" [(.load (.local "y")), (.load (.local "z")), (.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#scale(JI)J", params := [{ name := "value", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "factor", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "value")) (.conv "i2l" (.load (.local "factor"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#tick([II)I", params := [{ name := "t", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "10")) (.load (.local "v")))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtNamedArgsKt#weigh(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "isub" (.load (.local "a")) (.binop "imul" (.load (.local "b")) (.const .I "2"))) (.binop "imul" (.load (.local "c")) (.const .I "3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "41744207e38527f7a77c4d01538ff089740431d964cc300b7a3df4eafd69a968"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtNamedArgsKt#namedEvalOrder([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#namedEvalOrderSecond([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#namedLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#namedMixed(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#namedReorder(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#scale(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#tick([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtNamedArgsKt#weigh(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
