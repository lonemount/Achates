import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatCmp#cmpDouble(JJ)I" [{ code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "l2d") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dcmpg") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dcmpl") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupFloatCmp#cmpFloat(II)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fcmpg") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fcmpl") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5b05bdc2b415d29f6840ac313cdf456dbed0e14d804304bd3ae1f12d04c3a4f3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
