import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#ignoreDoubles(I[D)I" [{ code := "FLOAT", detail := (some "[D") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#lenDouble([D)I" [{ code := "FLOAT", detail := (some "[D") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#lenFloat([F)I" [{ code := "FLOAT", detail := (some "[F") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#lenNewDouble(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#lenNewFloat(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#lenNewGrid(II)I" [{ code := "FLOAT", detail := (some "multianewarray") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#lenRowsDouble([[D)I" [{ code := "FLOAT", detail := (some "[[D") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArray#makeDoubles(I)[D" [{ code := "FLOAT", detail := (some "[D") }, { code := "FLOAT", detail := (some "newarray") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "13a4652db5a456fb227e3d9582f95b7e588882a5e9acf3083fbe8e7a6e34bb05"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
