import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3#entry([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "ownership.MutualBoundRefCycle3#f([II)I" [(.load (.local "a")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3#f([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "iadd" (.load (.local "t2")) (.load (.local "n")))), (.assign "t3" (.call "ownership.MutualBoundRefCycle3#g([II)I" [(.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3#g([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t1" (.load (.elem (.local "a") (.const .I "1"))) false), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t2" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.store (.elem (.local "a") (.const .I "1")) (.binop "ixor" (.load (.local "t2")) (.load (.local "n")))), (.assign "t3" (.call "ownership.MutualBoundRefCycle3#h([II)I" [(.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3#h([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t1" (.load (.elem (.local "a") (.const .I "2"))) false), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t2" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.store (.elem (.local "a") (.const .I "2")) (.binop "iadd" (.load (.local "t2")) (.binop "imul" (.const .I "2") (.load (.local "n"))))), (.assign "t3" (.call "ownership.MutualBoundRefCycle3#f([II)I" [(.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1c8c235492d7a8fab219bfe8da6639dc9ee21843692ee0b73077df02f5265c72"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.MutualBoundRefCycle3#entry([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefCycle3#f([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefCycle3#g([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefCycle3#h([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
