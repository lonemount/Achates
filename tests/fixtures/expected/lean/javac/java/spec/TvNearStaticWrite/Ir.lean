import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvNearStaticWrite#count(I)I" [{ code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvNearStaticWrite#store(I)V" [{ code := "MUTABLE_STATIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "fff998dd6ce8f4f45afffe51f375d59227ae25a6c425ccc0d7e8767c13bc8f5a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
