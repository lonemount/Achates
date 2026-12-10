import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEquals#hashOf(Lownership/Tag;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEquals#sameEq(Lownership/Tag;Lownership/Tag;)Z" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEquals#shown(Lownership/Tag;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Tag#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Tag#hashCode()I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Tag#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1d295d0292f248bfc4dc20d1defc19e471c3e24fa0535bac912cb21a25815104"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
