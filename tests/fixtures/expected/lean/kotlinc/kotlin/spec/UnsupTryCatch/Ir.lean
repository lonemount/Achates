import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryCatchKt#safeDiv(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "IDENTITY", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryCatchKt#safeLongDiv(JJ)J" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "IDENTITY", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryCatchKt#safeRem(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "IDENTITY", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c526cd668673d4d89aa188801378857097403be6ca94f795e2c5dafc3d6fc20f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
