import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#div(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#divByNegTwo(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-2")), (.ret (some (.binop "idiv" (.load (.local "a")) (.const .I "-2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.const .I "-7") (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#divSevenBy(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.const .I "7") (.load (.local "b")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#floorHalf(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#half(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "2")), (.ret (some (.binop "idiv" (.load (.local "a")) (.const .I "2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "2")), (.ret (some (.binop "isub" (.binop "idiv" (.load (.local "a")) (.const .I "2")) (.binop "ishr" (.load (.local "a")) (.const .I "1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "126278630fbc58deee21994fe0876fcad43d06fc845f926e3730e3c52cc02adc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitDivRoundIntKt#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundIntKt#divByNegTwo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundIntKt#divNegSevenBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundIntKt#divSevenBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundIntKt#floorHalf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundIntKt#half(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivRoundIntKt#halfMinusFloor(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
