import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnIndexLenRowKt#lenRow([[I[[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "u", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "n")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkNonnull (.local "n")), (.checkIndex (.local "n") (.binop "iand" (.alen (.local "t")) (.const .I "1"))), (.assign "t2" (.load (.elem (.local "n") (.binop "iand" (.alen (.local "t")) (.const .I "1")))) false), (.assign "u" (.load (.local "t2")) false), (.checkNonnull (.local "u")), (.checkIndex (.local "u") (.const .I "0")), (.store (.elem (.local "u") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "acdf96cac5dacfc43693d4fbe71e8af63328f76c0a3442952943562c28a97e01"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
