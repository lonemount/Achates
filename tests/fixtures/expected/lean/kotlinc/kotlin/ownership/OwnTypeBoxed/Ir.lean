import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeBoxedKt#field(Lownership/Slot;)I", params := [{ name := "s", ty := (.cls "ownership.Slot"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "ownership.Slot" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnTypeBoxedKt#param(Ljava/lang/Integer;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Integer;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.Slot", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "boxed", ty := (.cls "java.lang.Integer"), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "96b1a258e99cdc8fe4985d9459942494635848c8bb2f858da5a2df56002dee62"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
