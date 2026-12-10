import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnAmbigLoopRebindKt#loopRebind([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "l5", ty := (.arr .I) }, { name := "t1", ty := .I }, { name := "l6", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t" (.load (.local "a")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "l5" (.load (.local "t")) false), (.checkNonnull (.local "l5")), (.checkIndex (.local "l5") (.const .I "0")), (.assign "t1" (.load (.elem (.local "l5") (.const .I "0"))) false), (.assign "l6" (.load (.local "t1")) false), (.checkNonnull (.local "l5")), (.checkIndex (.local "l5") (.const .I "0")), (.store (.elem (.local "l5") (.const .I "0")) (.binop "iadd" (.load (.local "l6")) (.const .I "1"))), (.assign "t" (.load (.local "b")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f466d4fed2008126f7584d9d3030ae0c815750e5dc8e0359d2d75ac7a28fc70c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
