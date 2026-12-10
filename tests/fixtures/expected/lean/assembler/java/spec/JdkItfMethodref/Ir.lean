import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkItfMethodref#absItf(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#abs(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkItfMethodref#absRef(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkItfMethodref#bitCountItf(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#bitCount(I)I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkItfMethodref#bitCountRef(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkItfMethodref#copyItf([I[II)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkItfMethodref#maxItf(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#max(II)I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkItfMethodref#maxRef(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "p0")), (.load (.local "p1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6a3bd81042fcc2564bc016bbaffacaecdefb5208dfedf3183a97757abf1d5b33"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkItfMethodref#absRef(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkItfMethodref#bitCountRef(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkItfMethodref#maxRef(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
