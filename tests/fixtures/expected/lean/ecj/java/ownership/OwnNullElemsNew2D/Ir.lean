import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnNullElemsNew2D#filled(I)[[I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnNullElemsNew2D#rowsOnly(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnNullElemsNew2D#rowsReturned(I)[[I" [{ code := "NULL_ELEMENTS", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "efcd7abef929b3269bcb3062b3ea7003b2a1d7607245d1fee101dd5dcb6b3336"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
