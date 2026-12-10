import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalRead#read()I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalRead#readLong()J" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalRead#readPlus(I)I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticNonFinalRead#tableAt(I)I" [{ code := "MUTABLE_STATIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9789f3990fa57199224783e09e343681f1114d9f7a872b6a6834a3c99b876688"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
