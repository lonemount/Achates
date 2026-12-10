import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowLongKt#mul(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowLongKt#mulMax(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.const .J "9223372036854775807"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowLongKt#mulMin(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.const .J "-9223372036854775808"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowLongKt#mulTwoPow32(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.const .J "4294967296"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowLongKt#square(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "a")) (.load (.local "a")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2d3a3b3e86a0419ca3684c1be702a56ae29efe72fe3bfa0869b4e86c2d8a007a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitMulOverflowLongKt#mul(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowLongKt#mulMax(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowLongKt#mulMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowLongKt#mulTwoPow32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowLongKt#square(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
