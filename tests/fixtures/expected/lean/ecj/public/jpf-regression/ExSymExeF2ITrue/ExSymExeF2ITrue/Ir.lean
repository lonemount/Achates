import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeF2ITrue#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeF2ITrue"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeF2ITrue#entry(F)V" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fconst_0") }, { code := "FLOAT", detail := (some "fcmpl") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "ldc") }, { code := "FLOAT", detail := (some "fcmpg") }, { code := "FLOAT", detail := (some "fload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeF2ITrue#test(F)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeF2ITrue#test(F)V" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fconst_1") }, { code := "FLOAT", detail := (some "fadd") }, { code := "FLOAT", detail := (some "fstore") }, { code := "FLOAT", detail := (some "f2i") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.ExSymExeF2ITrue", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "e1109941ba82917f7775165aedd46e85af4b427ceb3ce3ff297794f933d3fd1b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeF2ITrue#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
