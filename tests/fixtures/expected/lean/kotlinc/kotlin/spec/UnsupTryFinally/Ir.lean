import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryFinallyKt#doubleInTry(I)I" [{ code := "EXCEPTION_HANDLER", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryFinallyKt#longInTry(JJ)J" [{ code := "EXCEPTION_HANDLER", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryFinallyKt#returnInTry(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a50af0b1e81b827ccf183e56198b005ae12c483dc0a0567fd190c21c11de1b4d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
