import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinLambdaKt#applyTwice(Lkotlin/jvm/functions/Function1;I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/jvm/functions/Function1;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.functions.Function1#invoke(Ljava/lang/Object;)Ljava/lang/Object;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.functions.Function1#invoke(Ljava/lang/Object;)Ljava/lang/Object;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Number#intValue()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinLambdaKt#useCapture(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.UnsupKotlinLambdaKt#applyTwice(Lkotlin/jvm/functions/Function1;I)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinLambdaKt#useLambda(I)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.UnsupKotlinLambdaKt#applyTwice(Lkotlin/jvm/functions/Function1;I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f451b69649ddf94b3e049aeb581e37b13fa43493d18ebd13678d77398b25206f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
