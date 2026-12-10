import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#div(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#divByNegTwo(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-2")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "-2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#divNegSevenBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.const .J "-7") (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#divSevenBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.const .J "7") (.load (.local "b")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#floorHalf(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#half(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "2")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLong#halfMinusFloor(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "2")), (.ret (some (.binop "lsub" (.binop "ldiv" (.load (.local "a")) (.const .J "2")) (.binop "lshr" (.load (.local "a")) (.const .I "1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d4e5db52b124c42991ae54d3544796e59539f2a53284500805b88a246f4a07b3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitDivRoundLong#div(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLong#divByNegTwo(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLong#divNegSevenBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLong#divSevenBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLong#floorHalf(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLong#half(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLong#halfMinusFloor(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
