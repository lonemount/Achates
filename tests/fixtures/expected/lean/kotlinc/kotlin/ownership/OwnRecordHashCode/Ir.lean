import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnRecordHashCodeKt#hash(Lownership/Pnt;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.Pnt#hashCode()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Pnt#hashCode()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b33310ada1626a67d50bde8b17516e9baf31669fc37f4378fb6043c4410d9406"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
