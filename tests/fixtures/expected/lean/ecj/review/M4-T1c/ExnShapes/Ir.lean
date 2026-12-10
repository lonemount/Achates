import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnShapes#error()V" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Error#<init>(Ljava/lang/String;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnShapes#io()V" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.IOException#<init>()V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnShapes#message(Z)V" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ExnShapes#nested()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "review.E3")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ExnShapes#statement()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnShapes#stored()V" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNSUPPORTED_INSN", detail := (some "athrow") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.ExnShapes#ternary(Z)V" [{ code := "UNSUPPORTED_INSN", detail := (some "goto") }, { code := "UNSUPPORTED_INSN", detail := (some "invokespecial") }, { code := "UNSUPPORTED_INSN", detail := (some "athrow") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ExnShapes#twoArms(Z)V", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.throw "review.E2")] []), (.throw "review.E1")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "review.E1", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "review.E2", kind := "class", super := "java.lang.IllegalStateException", fields := [], «sealed» := none }, { name := "review.E3", kind := "class", super := "review.E1", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c47930c97bae0aff46895e1371e5a609c1ce6a888fdecd2ba9abde70d0105fb2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.ExnShapes#nested()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.ExnShapes#statement()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.ExnShapes#twoArms(Z)V", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
