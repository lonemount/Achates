import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivZeroInt#div(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivZeroInt#divByZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "0")), (.ret (some (.binop "idiv" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivZeroInt#rem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivZeroInt#remByZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "0")), (.ret (some (.binop "irem" (.load (.local "a")) (.const .I "0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivZeroInt#zeroDiv(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.const .I "0") (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivZeroInt#zeroRem(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.const .I "0") (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "72a6c2f287c388ae2fc75ccb4bbed9b9490feb45167a329b550488394aee0b3c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitDivZeroInt#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivZeroInt#divByZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivZeroInt#rem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivZeroInt#remByZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivZeroInt#zeroDiv(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivZeroInt#zeroRem(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
