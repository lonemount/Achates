import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvNearKeepPart#keep(Lspec/Slot;[I)V", params := [{ name := "s", ty := (.cls "spec.Slot"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.store (.field (.local "s") "spec.Slot" "w") (.load (.local "a"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvNearKeepPart#keepRow(Lspec/Slot;[[I)V", params := [{ name := "s", ty := (.cls "spec.Slot"), nullable := false, unsigned := false, kind := .ordinary }, { name := "g", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t1" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "s")), (.store (.field (.local "s") "spec.Slot" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "spec.Slot", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "7a88fe2f6313734ce61c26b895bd4a88d18e6f7699d55c5900505f0f266aec5f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
