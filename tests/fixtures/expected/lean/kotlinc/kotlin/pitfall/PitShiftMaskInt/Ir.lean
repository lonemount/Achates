import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#oneShlBy(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.const .I "1") (.load (.local "n")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shl(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shl31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "31"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shl32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shl33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shlNeg1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shr32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#shr33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#ushr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#ushr32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#ushr33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "33"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5926f174d5f9cd513c0d1e648bded14269dc29e2e8b27de43b3871d6b65a44be"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitShiftMaskIntKt#oneShlBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shl31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shl32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shl33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shlNeg1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shr32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#shr33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#ushr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#ushr32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#ushr33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftMaskIntKt#ushrNeg1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
