import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeBoolTrue#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeBoolTrue"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeBoolTrue#entry()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeBoolTrue#test(ZI)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeBoolTrue#test(ZI)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.ExSymExeBoolTrue", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b72edfb406813e019e2b3dcb28e838c914c41494fe3a9758c9f67b75b7deb814"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeBoolTrue#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
