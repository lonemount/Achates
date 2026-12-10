import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnAppSetsField#check(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lownership/CodeFailure;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "ownership.CodeFailure#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "891b037ba663d7cc53bbb2bf3fd8f0e96455b4b73b8640b95977afbce44ce856"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
