import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeD2IFalse#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeD2IFalse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeD2IFalse#entry()V" [{ code := "FLOAT", detail := (some "ldc") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeD2IFalse#test(D)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeD2IFalse#test(D)V" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dconst_1") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "d2i") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.ExSymExeD2IFalse", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "f3c53385a76484271ae553697027327767cbe6c99ab19c9442bf638caa2b8800"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeD2IFalse#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
