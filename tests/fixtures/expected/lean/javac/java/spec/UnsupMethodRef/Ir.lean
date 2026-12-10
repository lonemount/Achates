import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupMethodRef#viaAbs(I)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.function.IntUnaryOperator#applyAsInt(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupMethodRef#viaSum(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.function.IntBinaryOperator#applyAsInt(II)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2207a338de0cebc473432d2bd99bdba338c3f44c6a0534ab32738b8703e648b3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
