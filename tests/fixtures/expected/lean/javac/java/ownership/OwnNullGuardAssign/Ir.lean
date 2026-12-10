import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullGuardAssign#guardAssign([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a6c76a98ead44863353e7abe6c233debb66c8d5ad2cee093a84a20a76594a580"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
