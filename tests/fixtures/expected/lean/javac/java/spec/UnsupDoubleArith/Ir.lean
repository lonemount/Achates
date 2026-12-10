import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#add(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#addViaLocals(II)I" [{ code := "FLOAT", detail := (some "i2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "i2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "d2i") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#div(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "ddiv") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#divViaLocals(JJ)J" [{ code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "ddiv") }, { code := "FLOAT", detail := (some "d2l") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#mul(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dmul") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#neg(D)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dneg") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#rem(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "drem") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArith#sub(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dsub") }, { code := "FLOAT", detail := (some "dreturn") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c8dfbf1c26093fcf7c3a44881c8992c8645d71b6e3e553c1c0126543c5d38860"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
