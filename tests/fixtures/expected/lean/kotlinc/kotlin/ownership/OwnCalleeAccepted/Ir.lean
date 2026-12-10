import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAcceptedKt#callsLenOfNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnCalleeAcceptedKt#lenOfNew(I)I" [(.load (.local "n"))] none)), (.assign "t2" (.call "ownership.OwnCalleeAcceptedKt#lenOfNew(I)I" [(.binop "iadd" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAcceptedKt#callsTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnCalleeAcceptedKt#twice(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAcceptedKt#isEven(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "ownership.OwnCalleeAcceptedKt#isOdd(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAcceptedKt#isOdd(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "ownership.OwnCalleeAcceptedKt#isEven(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAcceptedKt#lenOfNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.load (.local "n"))), (.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.alen (.local "t")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAcceptedKt#twice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "80e20db7a63dca25357a534634521ade0df545301af1b541f50a0a7aae6cdd95"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCalleeAcceptedKt#callsLenOfNew(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAcceptedKt#callsTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAcceptedKt#isEven(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAcceptedKt#isOdd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAcceptedKt#lenOfNew(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAcceptedKt#twice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
