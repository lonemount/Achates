import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedCallers#floatCopy([I[IF)I" [{ code := "FLOAT", detail := (some "F") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedCallers#floatFill([IF)I" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedCallers#handlerCopy([I[II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }, { code := "EXCEPTION_HANDLER", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedCallers#syncCopy([I[II)I" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e7c658ad76a2aec0c259d036d20f72dc3dddba9a887522410ded7224c24b75b8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
