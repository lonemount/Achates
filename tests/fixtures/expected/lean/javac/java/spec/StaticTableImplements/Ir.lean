import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableImplements#at(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableImplements#sum(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableImplementsOwn#at(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableImplementsOwn#size()I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "091f50e28981701b8cdea3d379e9cbb8065cdde3f966bc7de02a28d6aadaf3fe"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
