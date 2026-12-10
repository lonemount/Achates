import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeTrue#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeTrue"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#entry()V" [{ code := "MUTABLE_STATIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeTrue#test(II)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#test(II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#test1(IZ)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#<init>(I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#intValue()I") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#intValue()I") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#test2(II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#test3(DD)V" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#sin(D)D") }, { code := "FLOAT", detail := (some "dload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#cos(D)D") }, { code := "FLOAT", detail := (some "dadd") }, { code := "FLOAT", detail := (some "dconst_1") }, { code := "FLOAT", detail := (some "dcmpl") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "FLOAT", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#sin(D)D") }, { code := "FLOAT", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#cos(D)D") }, { code := "FLOAT", detail := (some "dadd") }, { code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "FLOAT", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#sin(D)D") }, { code := "FLOAT", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#cos(D)D") }, { code := "FLOAT", detail := (some "dadd") }, { code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "FLOAT", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#sin(D)D") }, { code := "FLOAT", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#cos(D)D") }, { code := "FLOAT", detail := (some "dadd") }, { code := "INVOKEDYNAMIC", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#test4(II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#test5(DD)V" [{ code := "FLOAT", detail := (some "D") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dcmpg") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dload") }, { code := "FLOAT", detail := (some "dcmpl") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeTrue#testa(I[Z)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "jpf_regression.ExSymExeTrue", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "075dbf4bd034a1db977561ef0077c22a0faaed8a4aaba3d4903d2fb7c79efd31"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeTrue#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
