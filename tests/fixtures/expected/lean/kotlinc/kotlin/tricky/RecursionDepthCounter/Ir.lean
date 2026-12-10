import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionDepthCounterKt#countdown(III)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "depth", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "max", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.ite (.cmp "icmplt" (.load (.local "depth")) (.load (.local "max"))) [(.assign "t1" (.call "tricky.RecursionDepthCounterKt#countdown(III)I" [(.binop "isub" (.load (.local "n")) (.const .I "1")), (.binop "iadd" (.load (.local "depth")) (.const .I "1")), (.load (.local "max"))] none)), (.ret (some (.load (.local "t1"))))] [])] []), (.ret (some (.load (.local "depth"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionDepthCounterKt#halvings(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "depth", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "depth"))))] []), (.checkDivisor (.const .I "2")), (.assign "t1" (.call "tricky.RecursionDepthCounterKt#halvings(II)I" [(.binop "idiv" (.load (.local "n")) (.const .I "2")), (.binop "iadd" (.load (.local "depth")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionDepthCounterKt#limited(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "limit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "limit")) (.const .I "0")) [(.ret (some (.load (.local "n"))))] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "n")) (.const .I "2")) (.const .I "0")) [(.assign "t2" (.call "tricky.RecursionDepthCounterKt#limited(II)I" [(.binop "iadd" (.binop "imul" (.const .I "3") (.load (.local "n"))) (.const .I "1")), (.binop "isub" (.load (.local "limit")) (.const .I "1"))] none)), (.ret (some (.binop "isub" (.load (.local "t2")) (.const .I "1"))))] []), (.checkDivisor (.const .I "2")), (.assign "t1" (.call "tricky.RecursionDepthCounterKt#limited(II)I" [(.binop "idiv" (.load (.local "n")) (.const .I "2")), (.binop "isub" (.load (.local "limit")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionDepthCounterKt#start(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "limit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "tricky.RecursionDepthCounterKt#limited(II)I" [(.load (.local "n")), (.load (.local "limit"))] none)), (.assign "t2" (.call "tricky.RecursionDepthCounterKt#halvings(II)I" [(.load (.local "n")), (.const .I "0")] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e3247b629f85f2d052d06c5eeca61833a880521d79c7d2b2c7eeae7ce40398bb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionDepthCounterKt#countdown(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionDepthCounterKt#halvings(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionDepthCounterKt#limited(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionDepthCounterKt#start(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
