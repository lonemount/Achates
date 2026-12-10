import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupLambda#addOne(I)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.function.IntUnaryOperator#applyAsInt(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupLambda#capture(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.function.IntUnaryOperator#applyAsInt(I)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupLambda#twoArgs(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.function.IntBinaryOperator#applyAsInt(II)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4d8a5914e3a71a1db7463fdac729455022ae08ecc1f6045b66014e060db0e72b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
