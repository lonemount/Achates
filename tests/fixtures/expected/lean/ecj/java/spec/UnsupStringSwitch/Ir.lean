import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringSwitch#code(Ljava/lang/String;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#hashCode()I") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#equals(Ljava/lang/Object;)Z") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#equals(Ljava/lang/Object;)Z") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "81285f8f2f27ab57f37fa5f2cf00ac96197f3200770a121f7e03eea155167332"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
