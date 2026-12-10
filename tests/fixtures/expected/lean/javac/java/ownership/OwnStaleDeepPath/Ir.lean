import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaleDeepPath#deep([[[I)V", params := [{ name := "c", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }], body := [(.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t1" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "1")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "1"))) false), (.assign "t" (.load (.local "t2")) false), (.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t3" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.store (.elem (.local "c") (.const .I "0")) (.load (.local "t3"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a3e741aab7294bf03648f902ae568db9a7df363e02d83ba904b1deeb8a5abb86"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
