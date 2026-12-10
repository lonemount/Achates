import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeFrame#cloneables(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeFrame#dims(Z[[I[[[I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeFrame#viaLocal(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeFrame#viaStack(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7854b36f6f811c2a525a9b8e7297be4527eaa4f20534af66cb5f42058f1a024a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
