import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#afterWrite([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#always(I)V", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#alwaysArray(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.ArithmeticException")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#alwaysInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.UnsupportedOperationException")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#alwaysLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#notThrown(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowFreshKt#viaCall(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.ThrowFreshKt#always(I)V" [(.load (.local "x"))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "21f3018f650de383907d8a7b76477eae9d753b0c11a7882f27b55d26b4e3dc65"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowFreshKt#afterWrite([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowFreshKt#always(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowFreshKt#alwaysArray(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowFreshKt#alwaysInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowFreshKt#alwaysLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowFreshKt#notThrown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowFreshKt#viaCall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
