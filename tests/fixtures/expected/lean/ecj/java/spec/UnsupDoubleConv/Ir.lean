import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleConv#intViaDouble(I)I" [{ code := "FLOAT", detail := (some "i2d") }, { code := "FLOAT", detail := (some "d2i") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleConv#intViaFloatToLong(I)J" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "f2l") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleConv#longViaDouble(J)J" [{ code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "d2l") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleConv#longViaFloat(J)I" [{ code := "FLOAT", detail := (some "l2f") }, { code := "FLOAT", detail := (some "f2i") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2e18c334ddd4c8e0c534179d87dcf22d71528f919700b31adf8b62e9a7d70c00"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
