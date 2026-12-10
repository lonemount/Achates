import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalReadKt#read()I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalReadKt#readLong()J" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalReadKt#readPlus(I)I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalReadKt#tableAt(I)I" [{ code := "MUTABLE_STATIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e339dedd7c9b26487e5274c1e7b1ca46edf2721620d4f93d3ffe3906c2c7521a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
