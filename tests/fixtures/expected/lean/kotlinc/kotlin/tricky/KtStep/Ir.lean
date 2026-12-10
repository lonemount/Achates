import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepKt#stepClosed(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepKt#stepDown(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepKt#stepLong(J)J" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(JJJ)J") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepKt#stepThree(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtStepKt#stepToLast(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "adbe2968265c200fde2881130ba3df8484335cbb0c86cdf29ad6073b22517db0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
