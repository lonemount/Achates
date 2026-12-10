import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "end", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "limit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "start")) false), (.loop 0 [(.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "end"))) [(.brk 0)] []), (.ite (.cmp "icmpge" (.load (.local "c")) (.load (.local "limit"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "s0" (.binop "imul" (.load (.local "c")) (.const .I "1000")) false), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "start"))) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLoopCounterOverflowKt#downFrom(II)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "count", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "start")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "c")) (.load (.local "count"))) [(.brk 0)] []), (.ite (.cmp "icmplt" (.load (.local "i")) (.load (.local "start"))) [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLoopCounterOverflowKt#lastValue(II)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "count", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "k", ty := .I }], body := [(.assign "i" (.load (.local "start")) false), (.assign "k" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "k")) (.load (.local "count"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "count", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "start")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.binop "iadd" (.load (.local "start")) (.load (.local "count")))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "count", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "k", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "start")) false), (.assign "k" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "k")) (.load (.local "count"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "45c59617e7641a5e51588e996aedc3eb4c376bb1b3f7e40688ddd6ddb92cca2b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitLoopCounterOverflowKt#countInclusive(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLoopCounterOverflowKt#downFrom(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLoopCounterOverflowKt#lastValue(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLoopCounterOverflowKt#sumFrom(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
