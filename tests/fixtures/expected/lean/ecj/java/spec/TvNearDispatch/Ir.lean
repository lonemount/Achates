import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvNearDispatch#viaOne(Lspec/One;)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvNearDispatch#viaTwo(Lspec/Base;)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3a0b5213c27bd6412f9448a4224c7b4b89f4dbb6472fa692300005dfec283fa3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
