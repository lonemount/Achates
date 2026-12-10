import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#mulNarrow(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "imul" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#mulWide(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#negWiden(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "lneg" (.conv "i2l" (.load (.local "a"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#sumThenWiden(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#widen(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.load (.local "x")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#widenBoth(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#widenMask(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#widenShift(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.conv "i2l" (.load (.local "a"))) (.const .I "32"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2LKt#widenThenSum(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e750029f8f672da9b6c40a2b6998e499ab892b8604686ddced432cb4a440495c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvI2LKt#mulNarrow(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#mulWide(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#negWiden(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#sumThenWiden(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#widen(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#widenBoth(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#widenMask(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#widenShift(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2LKt#widenThenSum(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
