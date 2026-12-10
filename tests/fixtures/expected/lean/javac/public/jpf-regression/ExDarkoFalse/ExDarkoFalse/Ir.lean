import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExDarkoFalse#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExDarkoFalse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExDarkoFalse#boxed(II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#<init>(I)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#<init>(I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#equals(Ljava/lang/Object;)Z") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExDarkoFalse#customBoxed(II)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExDarkoFalse#entry(III)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExDarkoFalse#unboxed(II)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExDarkoFalse#boxed(II)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExDarkoFalse#customBoxed(II)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExDarkoFalse#unboxed(II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.MyInteger#<init>(I)V", params := [{ name := "this", ty := (.cls "jpf_regression.MyInteger"), nullable := false, unsigned := false, kind := .ordinary }, { name := "value", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "jpf_regression.MyInteger" "value") (.load (.local "value"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "jpf_regression.ExDarkoFalse", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "jpf_regression.MyInteger", kind := "class", super := "java.lang.Object", fields := [{ name := "value", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "53cb38a28beba23b31dbe4ae915d875684412c35a2e5243038a06d59806b023a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExDarkoFalse#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("jpf_regression.MyInteger#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
