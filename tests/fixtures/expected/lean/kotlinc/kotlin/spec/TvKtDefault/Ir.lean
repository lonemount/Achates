import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .I "1") false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "4")) (.const .I "0")) [(.assign "p2" (.const .I "2") false)] []), (.assign "t1" (.call "spec.TvKtDefaultKt#offset(III)I" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#offset(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "x")) (.binop "imul" (.load (.local "a")) (.const .I "10"))) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .I "3") false)] []), (.assign "t1" (.call "spec.TvKtDefaultKt#scale(II)I" [(.load (.local "p0")), (.load (.local "p1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#scale(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "k")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#useOffsetAll(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.TvKtDefaultKt#offset(III)I" [(.load (.local "x")), (.const .I "4"), (.const .I "9")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#useOffsetOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I" [(.load (.local "x")), (.const .I "4"), (.const .I "0"), (.const .I "4")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#useScale(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I" [(.load (.local "x")), (.const .I "0"), (.const .I "2")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtDefaultKt#useScaleGiven(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.TvKtDefaultKt#scale(II)I" [(.load (.local "x")), (.const .I "5")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b6224b65dd516beb43cb2d735047cfba9e182e3843a49ad80228159fe770e8c2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvKtDefaultKt#offset(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtDefaultKt#scale(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtDefaultKt#useOffsetAll(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtDefaultKt#useOffsetOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtDefaultKt#useScale(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtDefaultKt#useScaleGiven(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

def helpers : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
