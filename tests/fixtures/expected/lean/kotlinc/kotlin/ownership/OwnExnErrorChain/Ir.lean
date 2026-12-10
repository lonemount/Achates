import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnErrorChainKt#chain(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lownership/Fatal;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "ownership.Fatal#<init>()V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnErrorChainKt#jdkAssertion(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnErrorChainKt#jdkError(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Error#<init>()V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnErrorChainKt#jdkStackOverflow(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.StackOverflowError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "391e2e2ec9a86c9535fdcf4eece372372d0a71747b00dd5d6413df5d6f168f22"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
