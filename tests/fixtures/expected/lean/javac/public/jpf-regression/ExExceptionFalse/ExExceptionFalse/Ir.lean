import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExExceptionFalse#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExExceptionFalse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExExceptionFalse#entry(I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExExceptionFalse#test(I)I") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(I)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExExceptionFalse#test(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExExceptionFalse#zero()I", params := [{ name := "this", ty := (.cls "jpf_regression.ExExceptionFalse"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "jpf_regression.ExExceptionFalse", kind := "class", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b1e15a209e8cf24fb174113d42d5f38875dc1642a80485ea74fd789313079dc5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("jpf_regression.ExExceptionFalse#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("jpf_regression.ExExceptionFalse#zero()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
