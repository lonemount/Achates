import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatCmpKt#cmpDouble(JJ)I" [{ code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dcmpg") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dcmpl") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatCmpKt#cmpFloat(II)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fcmpg") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fcmpl") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a30408766a72cafccbf2f479164dae8293b0bf8c035427ef4727e3345e27a5ef"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
