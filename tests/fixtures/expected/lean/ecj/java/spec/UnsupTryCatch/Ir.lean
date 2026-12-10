import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryCatch#safeDiv(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Throwable#getMessage()Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryCatch#safeLongDiv(JJ)J" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Throwable#getMessage()Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryCatch#safeRem(II)I" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Throwable#getMessage()Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "802079e2498c0befb6a7d2dc8cbfd7de5c73a95b15508efb4a75e9a48b01b30a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
