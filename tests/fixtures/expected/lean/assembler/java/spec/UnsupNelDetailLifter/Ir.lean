import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NelFloat#h(I)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupNelDetailLifter#viaFloat(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.NelFloat#h�(I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a0ae61ec0dd2dc684032b36b2eb295197e0e2c46f95c3e45b8ae6134d4462c07"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
