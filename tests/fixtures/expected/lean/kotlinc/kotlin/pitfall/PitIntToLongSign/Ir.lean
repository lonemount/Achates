import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#addWidened(IJ)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "x"))) (.load (.local "y")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#mulWidened(IJ)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "x"))) (.load (.local "y")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#notUnsigned(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.load (.local "x"))) (.const .J "-1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "ishl" (.load (.local "x")) (.const .I "16")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#sumOfInts(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#unsigned(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.load (.local "x"))) (.const .J "4294967295"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#widen(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.load (.local "x")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#widenCast(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitIntToLongSignKt#widenShifted(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.conv "i2l" (.load (.local "x"))) (.const .I "32"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e9842d0c6122d084f8fde9e3fddd65aa4ef32801ea0ad9adff5b409115716e21"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitIntToLongSignKt#addWidened(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#mulWidened(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#notUnsigned(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#sumOfInts(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#unsigned(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#widen(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#widenCast(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitIntToLongSignKt#widenShifted(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
