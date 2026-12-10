import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#add(FF)F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fadd") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#div(FF)F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fdiv") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#mul(FF)F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fmul") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#mulViaLocals(II)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fmul") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#neg(F)F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fneg") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#sub(FF)F" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fsub") }, { code := "FLOAT", detail := (some "freturn") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatArith#sumViaLocals(II)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fadd") }, { code := "FLOAT", detail := (some "f2i") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d34541ec81f0b516c2c3e39e85ae81b1561c00dfe3f8c7126f84ba7858e54842"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
