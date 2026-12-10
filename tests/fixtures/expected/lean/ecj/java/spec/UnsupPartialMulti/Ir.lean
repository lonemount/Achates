import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupPartialMulti#partial3(II)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupPartialMulti#partialLong(II)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupPartialMulti#rowsOnly(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupPartialMulti#rowsOnlyReturned(I)[[I" [{ code := "NULL_ELEMENTS", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7d55062166aea95f6fba53f43398bb049faaa9c6a109be376914b3c2d8e8c4ee"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
