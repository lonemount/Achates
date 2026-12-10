import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupEnumKt#first()Lspec/Dir;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Dir;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupEnumKt#second()Lspec/Dir;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Dir;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d4602c752bf76c5fdc208e8bb51116e6ef1db563b3c031b1436c420178f7a41d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
