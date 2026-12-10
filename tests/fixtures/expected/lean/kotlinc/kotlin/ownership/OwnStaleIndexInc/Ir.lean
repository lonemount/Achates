import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaleIndexIncKt#idx([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.assign "k" (.load (.local "i")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "k"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "k")))) false), (.assign "t" (.load (.local "t1")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "60081cedde99bc1f0b7d0308f896feef95fa12e1c509cf8cd97b0423c10718ad"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
