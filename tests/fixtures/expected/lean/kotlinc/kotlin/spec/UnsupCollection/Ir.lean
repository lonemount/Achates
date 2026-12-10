import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupCollectionKt#ignoreList(Ljava/util/List;I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/util/List;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupCollectionKt#noList(I)Ljava/util/List;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/util/List;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupCollectionKt#sizeOfArrayList(Ljava/util/ArrayList;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/util/ArrayList;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.ArrayList#size()I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupCollectionKt#sizeOfList(Ljava/util/List;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/util/List;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.List#size()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0030547124136466e2e56706a950933368691b475f80633971988e0873286b6c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
