import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#decr(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#decrWide(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-32768")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#incr(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#incrMax(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "127")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#incrMin(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-128")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#incrTwice(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#incrWide(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1000")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIncOverflowIntKt#postIncr(I)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x" (.load (.local "p")) false), (.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "af6cce6a7d00da3cb7e243b35f872cb5505f9084528c9f124db56a15a4b6c204"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitIncOverflowIntKt#decr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#decrWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#incr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#incrMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#incrMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#incrTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#incrWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIncOverflowIntKt#postIncr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
