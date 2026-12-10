import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#decr(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#decrWide(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-32768")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#incr(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#incrMax(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "127")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#incrMin(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-128")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#incrTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#incrWide(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1000")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowInt#postIncr(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "af799ff9a5969b1f8ebcb16bd87cdfe42f9797ddca57ea04dc7937682e51161b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitIncOverflowInt#decr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#decrWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#incr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#incrMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#incrMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#incrTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#incrWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowInt#postIncr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
