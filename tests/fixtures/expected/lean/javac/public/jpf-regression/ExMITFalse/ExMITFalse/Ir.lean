import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExMITFalse#boo(F)I" [{ code := "FLOAT", detail := (some "F") }, { code := "FLOAT", detail := (some "fload") }, { code := "FLOAT", detail := (some "fconst_1") }, { code := "FLOAT", detail := (some "fadd") }, { code := "FLOAT", detail := (some "fconst_2") }, { code := "FLOAT", detail := (some "fmul") }, { code := "FLOAT", detail := (some "ldc") }, { code := "FLOAT", detail := (some "fcmpl") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExMITFalse#entry(I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExMITFalse#foo(I)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExMITFalse#foo(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b20218d9d33d8fb178dd2d88a3ed5c1db1afcbcf9bc11fad992ad6504a81ae0c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
