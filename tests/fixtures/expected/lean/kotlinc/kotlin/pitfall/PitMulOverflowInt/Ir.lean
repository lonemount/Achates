import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowIntKt#mul(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowIntKt#mulMax(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "2147483647"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowIntKt#mulMin(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.const .I "-2147483648"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowIntKt#square(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowIntKt#widenAfter(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.binop "imul" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitMulOverflowIntKt#widenBefore(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8b1f6ef7cad31c3bdaa748a3d71c8da4bcf9d3f201538c1781a15f0cc7410be5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitMulOverflowIntKt#mul(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowIntKt#mulMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowIntKt#mulMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowIntKt#square(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowIntKt#widenAfter(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitMulOverflowIntKt#widenBefore(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
