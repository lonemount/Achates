import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinStringTemplateKt#templateChar(I)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinStringTemplateKt#templateExpr(II)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinStringTemplateKt#templateLong(J)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinStringTemplateKt#templateOnlyPart(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#valueOf(I)Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupKotlinStringTemplateKt#templateSimple(I)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "650491a0dbb6c2e0388527bf2b33cc408add9b97528c6c1cae19dd4a8b72a25b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
