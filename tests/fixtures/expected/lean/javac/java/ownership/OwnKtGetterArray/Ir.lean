import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtGetterArray#getCells()[I", params := [{ name := "this", ty := (.cls "ownership.OwnKtGetterArray"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnKtGetterArray" "cells")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.OwnKtGetterArray", kind := "final", super := "java.lang.Object", fields := [{ name := "cells", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a064f08c90e169d4a33ac571e7b603d1e271392eb3d16615f1538e719adc26be"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
