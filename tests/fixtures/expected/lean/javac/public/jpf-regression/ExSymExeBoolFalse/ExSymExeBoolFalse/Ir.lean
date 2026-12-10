import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeBoolFalse#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeBoolFalse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeBoolFalse#entry()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeBoolFalse#test(ZI)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeBoolFalse#test(ZI)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.ExSymExeBoolFalse", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "36c397696516386e88d682e1a07a6d6cccb015aa242d43db3bcbc5aa53750325"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeBoolFalse#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
