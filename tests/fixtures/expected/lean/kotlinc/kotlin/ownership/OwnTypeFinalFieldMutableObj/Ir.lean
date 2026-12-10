import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeFinalFieldMutableObjKt#f(Lownership/Holder;)I", params := [{ name := "h", ty := (.cls "ownership.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "ownership.Holder" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "sb", ty := (.cls "java.lang.StringBuilder"), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1992cfd341fe53d8e174c50074b57620bc0fb3d1c59421ebbe84dc2027d0389c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
