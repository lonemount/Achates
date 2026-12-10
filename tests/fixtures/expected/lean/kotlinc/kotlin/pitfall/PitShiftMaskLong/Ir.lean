import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#oneShlBy(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.const .J "1") (.load (.local "n")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shl(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shl32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shl63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "63"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shl64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shl65(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "65"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shlNeg1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shr(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shr64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#shr65(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.const .I "65"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#ushr(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#ushr64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#ushr65(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "65"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "38ca0d53349c6463fb1cecdddfe949aa50c900b87ba4895b4a5aa7416de06147"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitShiftMaskLongKt#oneShlBy(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shl(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shl32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shl63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shl64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shl65(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shlNeg1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shr64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#shr65(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#ushr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#ushr64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#ushr65(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskLongKt#ushrNeg1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
