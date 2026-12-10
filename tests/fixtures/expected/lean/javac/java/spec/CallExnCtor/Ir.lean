import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallExnCtor#bothForms(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "0")) [(.throw "java.lang.UnsupportedOperationException")] []), (.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "java.lang.UnsupportedOperationException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallExnCtor#conditional(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallExnCtor#dropped(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallExnCtor#errorExn(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Error#<init>(Ljava/lang/String;)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallExnCtor#ioExn(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.IOException#<init>(Ljava/lang/String;)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallExnCtor#msgOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallExnCtor#noArg(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.throw "java.lang.ArithmeticException")] []), (.checkDivisor (.load (.local "x"))), (.ret (some (.binop "idiv" (.const .I "100") (.load (.local "x")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cf89edcf4b6fe3990139f2560540cbcba0fed131647fe40920b579ea8a6367e9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallExnCtor#bothForms(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallExnCtor#conditional(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallExnCtor#dropped(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallExnCtor#msgOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallExnCtor#noArg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
