import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnLocalReborrow#readThroughLocal([[III)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "r") (.load (.local "j")))) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "j"))), (.store (.elem (.local "r") (.load (.local "j"))) (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "r") (.load (.local "j")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnLocalReborrow#reborrow([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }], body := [(.assign "t" (.load (.local "a")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnLocalReborrow#rowReborrow([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "s", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.store (.elem (.local "r") (.const .I "0")) (.const .I "1")), (.assign "s" (.load (.local "r")) false), (.checkNonnull (.local "s")), (.checkIndex (.local "s") (.const .I "1")), (.store (.elem (.local "s") (.const .I "1")) (.const .I "2")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "589995f4382bde77d370310306a52925097cb82d4687f785a7ef9b9c8a0b9510"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnLocalReborrow#readThroughLocal([[III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnLocalReborrow#reborrow([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnLocalReborrow#rowReborrow([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
