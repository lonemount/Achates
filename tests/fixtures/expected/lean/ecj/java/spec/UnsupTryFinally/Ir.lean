import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryFinally#doubleInTry(I)I" [{ code := "EXCEPTION_HANDLER", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryFinally#longInTry(JJ)J" [{ code := "EXCEPTION_HANDLER", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryFinally#returnInTry(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "fccecd44b28f7ab9d62b3f9af6e30783ce040558cf5ad23a593bf5b31565cde0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
