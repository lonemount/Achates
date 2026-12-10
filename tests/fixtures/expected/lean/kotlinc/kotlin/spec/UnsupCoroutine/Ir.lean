import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupCoroutineKt#plainSuspend(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/coroutines/Continuation;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.coroutines.jvm.internal.Boxing#boxInt(I)Ljava/lang/Integer;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupCoroutineKt#suspendLong(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/coroutines/Continuation;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.coroutines.jvm.internal.Boxing#boxLong(J)Ljava/lang/Long;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c04bdcf84adc4613863756d38c75c1fbe6ce9b0e1aa7a9d761f1f351600deaf6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
