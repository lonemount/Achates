import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnTypeObjectKt#f(Ljava/lang/Object;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "91ef3b7d0478f61f2f6d3644d5686d38f7c4caddc3062099b98aeac9df697f9f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
