import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyObjectOperandKt#fromMerge(Z[I[J[II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_0") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyObjectOperandKt#intoMerge(Z[I[I[JI)V" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_0") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c521df85700b631337276b7ec6f9d8700e0807164169e52fe19337dbc829f7fd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
