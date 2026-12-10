import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeSuzetteTrue#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeSuzetteTrue"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeSuzetteTrue#entry(I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExSymExeSuzetteTrue#test(II)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeSuzetteTrue#method_a(II)I", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeSuzetteTrue"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "10")) [(.ret (some (.load (.local "x"))))] []), (.ite (.cmp "icmple" (.load (.local "y")) (.const .I "10")) [(.ret (some (.const .I "0")))] []), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExSymExeSuzetteTrue#method_b(I)I", params := [{ name := "this", ty := (.cls "jpf_regression.ExSymExeSuzetteTrue"), nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "z")) (.const .I "10")) [(.assign "t2" (.load (.local "z")) false), (.assign "z" (.binop "iadd" (.load (.local "z")) (.const .I "-1")) false), (.ret (some (.load (.local "t2"))))] []), (.assign "t1" (.load (.local "z")) false), (.assign "z" (.binop "iadd" (.load (.local "z")) (.const .I "1")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExSymExeSuzetteTrue#test(II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "jpf_regression.ExSymExeSuzetteTrue", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3e0c528483459d209e573c6af1d7cf623f419fce78445336c1e29e69899173b7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExSymExeSuzetteTrue#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("jpf_regression.ExSymExeSuzetteTrue#method_a(II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("jpf_regression.ExSymExeSuzetteTrue#method_b(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
