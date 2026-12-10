import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringOps#at(Ljava/lang/String;I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#charAt(I)C") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringOps#len(Ljava/lang/String;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringOps#same(Ljava/lang/String;Ljava/lang/String;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#equals(Ljava/lang/Object;)Z") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9af9e08bde3b9f89a3d1d4219f0fa17014cf784df8b99c574e2531828b4e149f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
