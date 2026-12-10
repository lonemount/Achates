import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#ignoreDoubles(I[D)I" [{ code := "FLOAT", detail := (some "[D") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#ignoreRowsDouble([[DI)I" [{ code := "FLOAT", detail := (some "[[D") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#lenDouble([D)I" [{ code := "FLOAT", detail := (some "[D") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#lenFloat([F)I" [{ code := "FLOAT", detail := (some "[F") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#lenNewDouble(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#lenNewFloat(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArrayKt#makeDoubles(I)[D" [{ code := "FLOAT", detail := (some "[D") }, { code := "FLOAT", detail := (some "newarray") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "46f56866074b0b5d6ded24bc68b38594a1a52b1cb25b43b81a70f35bcfdbcbd6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
