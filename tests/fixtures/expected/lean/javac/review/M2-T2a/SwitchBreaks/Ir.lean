import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#breakLoopFromSwitch(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "isub" (.load (.local "x")) (.const .I "1")) false), (.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.load (.local "x")) (.const .I "3")) [(["0"], [(.brk 1)]), (["1"], [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "y"))) false)])] [(.assign "acc" (.binop "isub" (.load (.local "acc")) (.const .I "1")) false)]), (.assign "acc" (.binop "imul" (.load (.local "acc")) (.const .I "2")) false)]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["2"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "2")) false)])] []), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#breaksNextToDefault(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1", "2", "4"], []), (["3"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "3")) false)])] [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "9")) false)]), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#continueInSwitch(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "x"))) [(.brk 0)] []), (.block 1 [(.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.brk 1)]), (["1"], [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "y"))) false)]), (["2"], [])] [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1")) false)]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "2")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#defaultIsBreak(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "1")) false)]), (["5"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "5")) false)])] []), (.ret (some (.binop "iadd" (.load (.local "y")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#everyArmBreaks(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [] [(.ret (some (.binop "imul" (.load (.local "y")) (.const .I "2"))))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "x"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.block 1 [(.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "y"))) [(.brk 2)] []), (.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.const .I "3")) [(["0"], [(.brk 1)]), (["1"], [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1")) false)])] [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "10")) false), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "100")) false)]), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1000")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.switch (.load (.local "x")) [(["1"], [(.switch (.load (.local "y")) [(["1"], [(.brk 0)]), (["2"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "2")) false)])] [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "3")) false)]), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "10")) false)]), (["2"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "20")) false)])] [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "30")) false)])]), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.block 0 [(.block 1 [(.loop 2 [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.brk 2)] []), (.assign "x" (.binop "isub" (.load (.local "x")) (.const .I "1")) false), (.checkDivisor (.const .I "5")), (.switch (.binop "irem" (.load (.local "x")) (.const .I "5")) [(["0"], [(.brk 0)]), (["1"], [(.cont 2)]), (["2"], [(.brk 1)]), (["3"], [])] [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1")) false)]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "3")) false)]), (.ret (some (.load (.local "acc"))))]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "y"))) false), (.ret (some (.load (.local "acc"))))]), (.ret (some (.binop "iadd" (.load (.local "acc")) (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.switch (.load (.local "x")) [(["1"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "1")) false)]), (["3"], [(.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "3")) false), (.brk 0)])] []), (.assign "y" (.binop "iadd" (.load (.local "y")) (.const .I "2")) false)]), (.ret (some (.load (.local "y"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5f055adb77aeda3a58c6e823cb59eee1395bbabc43ec9f4ba4595f1475372d17"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.SwitchBreaks#breakLoopFromSwitch(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#breaksNextToDefault(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#continueInSwitch(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#defaultIsBreak(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#everyArmBreaks(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#nestedSwitchBreaksOuter(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#returnsAndContinuesInSwitch(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
