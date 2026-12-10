import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownTwo#maxOfMod(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorMod(II)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownTwo#modInt(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorMod(II)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownTwo#modLong(JJ)J" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorMod(JJ)J") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalUnknownTwo#modLongInt(JI)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorMod(JI)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5d35b15e9c428aaf6e537373ac9a28a5ca317d07326f3f79afedd4e82aef6701"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
