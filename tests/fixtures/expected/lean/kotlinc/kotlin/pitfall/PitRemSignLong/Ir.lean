import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ladd" (.binop "lmul" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "b"))) (.binop "lrem" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#floorMod(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.binop "ladd" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) (.load (.local "b"))) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#rem(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#remByNegThree(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-3")), (.ret (some (.binop "lrem" (.load (.local "a")) (.const .J "-3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#remByThree(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "3")), (.ret (some (.binop "lrem" (.load (.local "a")) (.const .J "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#remNegSevenBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.const .J "-7") (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignLongKt#remSevenBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.const .J "7") (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "60430783667d044484befd39ab4df147d877436137f9fd311adabd3cf75435c0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitRemSignLongKt#divRemIdentity(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignLongKt#floorMod(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignLongKt#rem(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignLongKt#remByNegThree(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignLongKt#remByThree(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignLongKt#remNegSevenBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignLongKt#remSevenBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
