import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#div(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#divByNegTwo(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-2")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "-2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.const .J "-7") (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#divSevenBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.const .J "7") (.load (.local "b")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#floorHalf(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#half(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "2")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "2")), (.ret (some (.binop "lsub" (.binop "ldiv" (.load (.local "a")) (.const .J "2")) (.binop "lshr" (.load (.local "a")) (.const .I "1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c32ec0c21eeee2be7c2d1f8a8ab108adf4d59817568ea21d2df03997eef69b42"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitDivRoundLongKt#div(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLongKt#divByNegTwo(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLongKt#divNegSevenBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLongKt#divSevenBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLongKt#floorHalf(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLongKt#half(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundLongKt#halfMinusFloor(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
