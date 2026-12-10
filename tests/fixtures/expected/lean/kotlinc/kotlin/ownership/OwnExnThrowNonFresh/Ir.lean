import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnThrowNonFreshKt#rethrow(Ljava/lang/RuntimeException;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/RuntimeException;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8fac87d2f3d20b250e996abc42c2a34eb8c1240aa5977e3e0f93ceb0c8ffe5a0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
