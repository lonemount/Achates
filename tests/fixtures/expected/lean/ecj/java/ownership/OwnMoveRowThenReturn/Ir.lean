import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMoveRowThenReturn#moveThenReturn([[I)[I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t"))), (.ret (some (.load (.local "t"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e6c00ed75bb343653025de7cfb27c4d682067f229e2973d7de5e3518b19ffcd4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
