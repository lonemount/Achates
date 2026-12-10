import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknown#rev(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#reverse(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknown#reverseAbs(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#reverse(I)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknown#twice(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.OwnExternalUnknown#rev(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "ownership.OwnExternalUnknown#rev(I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4b6ce53e149d8af0abec2f850f7060cd23016d94f4214af3e7b53c23272bb4d6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
