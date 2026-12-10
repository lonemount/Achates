import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#aioobe(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArrayIndexOutOfBoundsException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#arith(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArithmeticException")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#arrayStore(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArrayStoreException")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#exception(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.Exception")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#illegalArg(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#illegalState(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#ioobe(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IndexOutOfBoundsException")], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#negSize(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.NegativeArraySizeException")], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#npe(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.NullPointerException")], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#runtime(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.RuntimeException")], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#throwable(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.Throwable")], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowJdk#unsupported(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.UnsupportedOperationException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a0b2718b946fce344245e6c162ecabf62072d824d5a91ce014e6a0f92322f2e2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowJdk#aioobe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#arith(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#arrayStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#exception(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#illegalArg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#illegalState(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#ioobe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#negSize(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#npe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#runtime(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#throwable(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowJdk#unsupported(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
