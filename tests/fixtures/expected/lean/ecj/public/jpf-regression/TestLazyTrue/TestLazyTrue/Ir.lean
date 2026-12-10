import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.TestLazyTrue#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.TestLazyTrue"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.TestLazyTrue#entry(I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.TestLazyTrue#f(II)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.TestLazyTrue#f(II)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#floatValue()F") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.TestLazyTrue", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "783c813ef7d4fd312bbdd70bc1b9add43cff0ef556f343048bbfed73f991681c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.TestLazyTrue#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
