import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#aioobe(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArrayIndexOutOfBoundsException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#arith(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArithmeticException")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#arrayStore(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArrayStoreException")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#exception(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.Exception")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#illegalArg(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#illegalState(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#ioobe(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IndexOutOfBoundsException")], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#negSize(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.NegativeArraySizeException")], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#npe(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.NullPointerException")], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#runtime(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.RuntimeException")], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#throwable(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.Throwable")], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdkKt#unsupported(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.UnsupportedOperationException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9fe894c58ef4daa61ede216d0a1b6e8f7e0debd1f5644d4314a8f1997545c93d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowJdkKt#aioobe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#arith(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#arrayStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#exception(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#illegalArg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#illegalState(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#ioobe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#negSize(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#npe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#runtime(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#throwable(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdkKt#unsupported(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
