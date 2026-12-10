import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeLocals#asObject(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeLocals#loop(I[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeLocals#loopRead(I[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeLocals#viaSwitch(I[[I[[J[[I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f04c5b33ab11699bbb7a8d657d1aad877ae6ce3448ff71ae5394afa11938d576"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
