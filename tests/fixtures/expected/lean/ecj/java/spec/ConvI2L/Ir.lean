import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#mulNarrow(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "imul" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#mulWide(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#negWiden(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "lneg" (.conv "i2l" (.load (.local "a"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#sumThenWiden(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#widen(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.load (.local "x")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#widenBoth(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#widenMask(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#widenShift(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.conv "i2l" (.load (.local "a"))) (.const .I "32"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2L#widenThenSum(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "de9d2f1c1731fa38155854abd1e0782fc2b9c01e4ec97ba221d1dce1be59c634"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvI2L#mulNarrow(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#mulWide(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#negWiden(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#sumThenWiden(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#widen(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#widenBoth(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#widenMask(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#widenShift(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2L#widenThenSum(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
