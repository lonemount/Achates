import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupJsrRet#f(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "jsr") }, { code := "UNSUPPORTED_INSN", detail := (some "ret") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f6eddc5f146c3df72c5e46e7163100521dd3b76af91c417341f60841035f7149"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
