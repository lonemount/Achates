import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#copied(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#dims3(Z[[[I[[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#dims32(Z[[[I[[I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#elem(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#elemStore(Z[[I[[J)V" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#nullArm(ZZ[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#rowMerge(Z[[I[[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#serials(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#three(I[[I[[J[[[I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeRefuse#withStrings(Z[[I[Ljava/lang/String;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/String;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "fa25965a324de2a182d3bb31fc972f9fc9508ac3a89d9a579157f11651e0c4a7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
