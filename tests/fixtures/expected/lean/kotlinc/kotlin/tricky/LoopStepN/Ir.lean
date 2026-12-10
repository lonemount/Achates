import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#step2(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "2")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#step3(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "ixor" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.const .I "3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "3")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#stepBy(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.load (.local "k"))) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#stepDown(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.binop "iand" (.load (.local "i")) (.const .I "3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#stepLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "ladd" (.load (.local "i")) (.conv "i2l" (.const .I "7"))) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#untilOverflow(I)I", params := [{ name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "c", ty := .I }], body := [(.assign "i" (.load (.local "start")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1048576")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopStepNKt#untilOverflowLong(J)I", params := [{ name := "start", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .J }, { name := "c", ty := .I }], body := [(.assign "i" (.load (.local "start")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "i")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "4503599627370496")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "26fade2f248b70a862247ce16552575295ddd2bc2703a6fbcec8eefe4a025670"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LoopStepNKt#step2(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopStepNKt#step3(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopStepNKt#stepBy(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopStepNKt#stepDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopStepNKt#stepLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopStepNKt#untilOverflow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopStepNKt#untilOverflowLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
