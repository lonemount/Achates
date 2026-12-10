import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#add(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#addViaLocals(II)I" [{ code := "FLOAT", detail := (some "i2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "i2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "d2i") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#div(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "ddiv") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#divViaLocals(JJ)J" [{ code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "ddiv") }, { code := "FLOAT", detail := (some "d2l") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#mul(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dmul") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#neg(D)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dneg") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#rem(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "drem") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupDoubleArithKt#sub(DD)D" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dsub") }, { code := "FLOAT", detail := (some "dreturn") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6bc22055d68b295fe051f8f8ad74fe39173a4f6bcb87b08315c5d43cea0aaaa6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
