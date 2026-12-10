import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveIntoFresh#buildGrid(II)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "3")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "3"), (.const .I "2")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNewsize (.load (.local "n"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.store (.elem (.local "g") (.const .I "0")) (.load (.local "t2"))), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t3" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.store (.elem (.local "t3") (.const .I "1")) (.load (.local "v"))), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveIntoFresh#replaceRow(II)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "3")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "3")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNewsize (.load (.local "n"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t2")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "1")), (.store (.elem (.local "g") (.const .I "1")) (.load (.local "t"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.load (.local "v"))), (.ret (some (.load (.local "g"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2822989acff4a6be77adcec62b5656080c0fcd450ffa61b2afae0a6cfd4e96c9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnFreshMoveIntoFresh#buildGrid(II)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveIntoFresh#replaceRow(II)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
