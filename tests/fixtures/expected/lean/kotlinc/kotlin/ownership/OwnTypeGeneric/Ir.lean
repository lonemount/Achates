import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeGenericKt#f(Lownership/Cell;)I", params := [{ name := "c", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.ret (some (.const .I "1")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := (.cls "java.lang.Object"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "0d55dce91519ca834f4bb2d9fde0a613e69f9f7266490e804d313f0441e769da"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
