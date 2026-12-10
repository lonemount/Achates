import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupNelDetailLifterKt#h(I)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupNelDetailLifterKt#viaFloat(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.UnsupNelDetailLifterKt#h�(I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "49469dee3f25049e012bfff80d775c32e736d59d8cb870d1607161c51cfc6251"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
