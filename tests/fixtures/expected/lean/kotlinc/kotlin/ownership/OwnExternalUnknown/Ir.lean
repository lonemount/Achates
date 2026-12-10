import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownKt#rev(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#reverse(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownKt#reverseAbs(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#reverse(I)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownKt#twice(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.OwnExternalUnknownKt#rev(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "ownership.OwnExternalUnknownKt#rev(I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5250207c0c5b43da75392c1d27844d7e3ed0e95d5bd48ada624e02e5545d4b86"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
