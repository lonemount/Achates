import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeD2LFalse#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeD2LFalse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeD2LFalse#entry(D)V" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "dload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeD2LFalse#test(D)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeD2LFalse#test(D)V" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dconst_1") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "dstore") }, { code := "FLOAT", detail := (some "d2l") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.ExSymExeD2LFalse", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "096b69e4b5ca008589ba1342e54e78ec6b2203ca194dba15089d4d65af89ee45"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeD2LFalse#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
