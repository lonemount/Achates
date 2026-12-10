import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnRecordEquals#same(Lownership/Pair;Lownership/Pair;)Z" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Pair#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "INVOKEDYNAMIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9aec9cc1fa3108992c3ca66869c239beed5aeebaf082050bf7520cea152b409c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
