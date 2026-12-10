import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtCtorPropParam#<init>([I)V", params := [{ name := "this", ty := (.cls "ownership.OwnKtCtorPropParam"), nullable := false, unsigned := false, kind := .ordinary }, { name := "cells", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtCtorPropParam" "cells") (.load (.local "cells"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.OwnKtCtorPropParam", kind := "final", super := "java.lang.Object", fields := [{ name := "cells", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8d750561c45053140aed6a7a91795a23fcd2e31744773127d9d140be5aa9a303"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
