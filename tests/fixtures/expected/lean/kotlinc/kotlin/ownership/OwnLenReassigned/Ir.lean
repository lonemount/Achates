import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnLenReassignedKt#lenReassigned([[I[I[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "x" (.load (.local "a")) false), (.checkNonnull (.local "x")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.alen (.local "x")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.alen (.local "x")) (.const .I "1")))) false), (.assign "t" (.load (.local "t1")) false), (.assign "x" (.load (.local "b")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "14861d96ec53b9838bb58859fba7b6132b7a34f471d8e6b6c4b109fd0e7b9161"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
