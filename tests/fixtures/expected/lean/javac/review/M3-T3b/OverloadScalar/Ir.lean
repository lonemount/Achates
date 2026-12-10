import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.OverloadScalar#f(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "k")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.OverloadScalar#f(IJ)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "k")) (.conv "l2i" (.load (.local "l"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.OverloadScalar#f(Z)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.OverloadScalar#g(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "k")) (.const .I "2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.OverloadScalar#g(II)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.OverloadScalar#h(I)I" [(.load (.local "k"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "j")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.OverloadScalar#h(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "k")) (.const .I "0")) [(.checkNewsize (.load (.local "k"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "k"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.assign "s0" (.load (.local "t2")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bede9df5d5ffb207632cc68dac00405ef38d99891343f9545e55f90143c2a927"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.OverloadScalar#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.OverloadScalar#f(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.OverloadScalar#f(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.OverloadScalar#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.OverloadScalar#g(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.OverloadScalar#h(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
