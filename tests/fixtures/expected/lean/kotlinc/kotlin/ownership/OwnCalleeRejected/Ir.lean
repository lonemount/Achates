import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeRejectedKt#f(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "s0_1", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.assign "s0" (.load (.local "t")) false), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.const .I "0")), (.assign "t2" (.load (.elem (.local "s0") (.const .I "0"))) false), (.assign "s0_1" (.load (.local "t2")) false)] [(.assign "s0_1" (.const .I "0") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeRejectedKt#g(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnCalleeRejectedKt#f(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeRejectedKt#h(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnCalleeRejectedKt#g(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6f0e56619b66c843566f64e80eae898f09ae7f199623f1a397ea69af700a9315"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCalleeRejectedKt#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeRejectedKt#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeRejectedKt#h(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
