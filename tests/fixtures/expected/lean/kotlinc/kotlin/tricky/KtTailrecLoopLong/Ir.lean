import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecLoopLongKt#countDownLong(JJ)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .J }, { name := "s", ty := .J }, { name := "l8", ty := .J }, { name := "l10", ty := .J }, { name := "s0", ty := .J }], body := [(.loop 0 [(.assign "k" (.load (.local "n")) false), (.assign "s" (.load (.local "acc")) false), (.loop 1 [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "k")) (.const .J "100")) (.const .I "0")) [(.brk 1)] []), (.checkDivisor (.const .J "7")), (.assign "s" (.binop "ladd" (.load (.local "s")) (.binop "lrem" (.load (.local "k")) (.const .J "7"))) false), (.checkDivisor (.const .J "10")), (.assign "k" (.binop "ldiv" (.load (.local "k")) (.const .J "10")) false)]), (.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "n")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "l8" (.binop "lsub" (.load (.local "n")) (.const .J "1")) false), (.assign "l10" (.binop "ladd" (.load (.local "s")) (.load (.local "k"))) false), (.assign "n" (.load (.local "l8")) false), (.assign "acc" (.load (.local "l10")) false)]), (.assign "s0" (.binop "ladd" (.load (.local "s")) (.load (.local "k"))) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecLoopLongKt#digitRoot(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "y", ty := .J }, { name := "s0", ty := .J }], body := [(.loop 0 [(.assign "s" (.const .J "0") false), (.assign "y" (.load (.local "x")) false), (.loop 1 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "y")) (.const .J "0")) (.const .I "0")) [(.brk 1)] []), (.checkDivisor (.const .J "10")), (.assign "s" (.binop "ladd" (.load (.local "s")) (.binop "lrem" (.load (.local "y")) (.const .J "10"))) false), (.checkDivisor (.const .J "10")), (.assign "y" (.binop "ldiv" (.load (.local "y")) (.const .J "10")) false)]), (.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "s")) (.const .J "10")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "s")) (.const .J "-10")) (.const .I "0")) [(.brk 0)] [])] []), (.assign "x" (.load (.local "s")) false)]), (.assign "s0" (.load (.local "s")) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecLoopLongKt#mixedSlots(JIJI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "l7", ty := .J }, { name := "l9", ty := .I }, { name := "l10", ty := .J }, { name := "l12", ty := .I }, { name := "s0", ty := .J }], body := [(.loop 0 [(.assign "t" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "t")) (.const .I "3")) [(.brk 1)] []), (.assign "t" (.binop "iadd" (.load (.local "t")) (.const .I "1")) false)]), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.brk 0)] []), (.assign "l7" (.load (.local "b")) false), (.assign "l9" (.binop "isub" (.load (.local "n")) (.const .I "1")) false), (.assign "l10" (.binop "ladd" (.load (.local "a")) (.const .J "1")) false), (.assign "l12" (.binop "iadd" (.load (.local "acc")) (.load (.local "t"))) false), (.assign "a" (.load (.local "l7")) false), (.assign "n" (.load (.local "l9")) false), (.assign "b" (.load (.local "l10")) false), (.assign "acc" (.load (.local "l12")) false)]), (.assign "s0" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.load (.local "a")) (.load (.local "b"))) (.conv "i2l" (.load (.local "acc")))) (.conv "i2l" (.load (.local "t")))) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecLoopLongKt#shrinkAndStep(JI)I", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "steps", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }, { name := "k", ty := .I }, { name := "l6", ty := .J }, { name := "l8", ty := .I }, { name := "s0", ty := .I }], body := [(.loop 0 [(.assign "m" (.load (.local "n")) false), (.assign "k" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "m")) (.const .J "1000")) (.const .I "0")) [(.brk 1)] []), (.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "4")) [(.brk 1)] []), (.checkDivisor (.const .J "2")), (.assign "m" (.binop "ldiv" (.load (.local "m")) (.const .J "2")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "m")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "l6" (.binop "lsub" (.load (.local "m")) (.const .J "1")) false), (.assign "l8" (.binop "iadd" (.binop "iadd" (.load (.local "steps")) (.const .I "1")) (.load (.local "k"))) false), (.assign "n" (.load (.local "l6")) false), (.assign "steps" (.load (.local "l8")) false)]), (.assign "s0" (.binop "iadd" (.load (.local "steps")) (.load (.local "k"))) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "fb3294185c2b36b9375b338e315f3b1e2c416eb852bf8859e7cf97fc7ba81f9b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtTailrecLoopLongKt#countDownLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecLoopLongKt#digitRoot(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecLoopLongKt#mixedSlots(JIJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecLoopLongKt#shrinkAndStep(JI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
