import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnRecordEqualsKt#same(Lownership/Pnt;Lownership/Pnt;)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.Pnt#equals(Ljava/lang/Object;)Z") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Pnt#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1f490648cb4c5f29395fad5eb577acdc714fcd4915b4a48846296a66a4c4e685"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
