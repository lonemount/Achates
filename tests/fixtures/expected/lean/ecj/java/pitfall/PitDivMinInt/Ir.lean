import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivMinInt#div(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivMinInt#divByNegOne(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-1")), (.ret (some (.binop "idiv" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivMinInt#divThenNeg(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-1")), (.ret (some (.unop "ineg" (.binop "idiv" (.load (.local "a")) (.const .I "-1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitDivMinInt#minDivBy(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.const .I "-2147483648") (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bc52b2da31168a1ed3e7e1020134cdde5b2d79605c65fc98da07d78f22781270"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitDivMinInt#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivMinInt#divByNegOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivMinInt#divThenNeg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitDivMinInt#minDivBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
