import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedRaw#deadAfter([I[II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }, { code := "UNSUPPORTED_INSN", detail := (some "iconst_0") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedRaw#deadAfterAbs(II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_0") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d8f72eccd28be7732d65b6ea52b0aac6c45e359456c1fba6b584ce09808010ba"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
