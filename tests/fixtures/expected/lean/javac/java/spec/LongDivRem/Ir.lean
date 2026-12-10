import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#div(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#divConst(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "7")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "7"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#divMinusOne(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-1")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "-1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#divZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "0")), (.ret (some (.binop "ldiv" (.load (.local "a")) (.const .J "0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#rem(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#remConst(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "7")), (.ret (some (.binop "lrem" (.load (.local "a")) (.const .J "7"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#remMinusOne(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-1")), (.ret (some (.binop "lrem" (.load (.local "a")) (.const .J "-1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongDivRem#remZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "0")), (.ret (some (.binop "lrem" (.load (.local "a")) (.const .J "0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1f0438909067e00274eb65075a68b0c4419e5df443fa80a5aa570330da3e6f61"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LongDivRem#div(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#divConst(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#divMinusOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#divZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#rem(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#remConst(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#remMinusOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongDivRem#remZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
