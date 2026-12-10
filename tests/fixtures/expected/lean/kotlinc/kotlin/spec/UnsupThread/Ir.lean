import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupThreadKt#spawn(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Thread#<init>()V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Thread#start()V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupThreadKt#startGiven(Ljava/lang/Thread;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Thread;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Thread#start()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1055de08352549cb8fd33d7346cd3141987a569d4119c83be0488d5268c185e7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
