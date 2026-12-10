import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecKt#collatzSteps(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "steps", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "s0", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "1")) [(.brk 0)] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "n")) (.const .I "2")) (.const .I "0")) [(.assign "l2" (.binop "iadd" (.binop "imul" (.const .I "3") (.load (.local "n"))) (.const .I "1")) false), (.assign "l3" (.binop "iadd" (.load (.local "steps")) (.const .I "1")) false), (.assign "n" (.load (.local "l2")) false), (.assign "steps" (.load (.local "l3")) false)] [(.checkDivisor (.const .I "2")), (.assign "l2" (.binop "idiv" (.load (.local "n")) (.const .I "2")) false), (.assign "l3" (.binop "iadd" (.load (.local "steps")) (.const .I "1")) false), (.assign "n" (.load (.local "l2")) false), (.assign "steps" (.load (.local "l3")) false)])]), (.assign "s0" (.load (.local "steps")) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecKt#gcd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "s0", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.brk 0)] []), (.assign "l2" (.load (.local "b")) false), (.checkDivisor (.load (.local "b"))), (.assign "l3" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "l2")) false), (.assign "b" (.load (.local "l3")) false)]), (.assign "s0" (.load (.local "a")) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecKt#lastDigit(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "x")) (.const .J "10")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.const .J "-10")) (.const .I "0")) [(.brk 0)] [])] []), (.checkDivisor (.const .J "10")), (.assign "x" (.binop "ldiv" (.load (.local "x")) (.const .J "10")) false)]), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.conv "l2i" (.load (.local "x"))) false)] [(.assign "s0" (.conv "l2i" (.unop "lneg" (.load (.local "x")))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecKt#power(III)I", params := [{ name := "base", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "e", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l3", ty := .I }, { name := "l4", ty := .I }, { name := "l5", ty := .I }, { name := "s0", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "e")) (.const .I "0")) [(.brk 0)] []), (.assign "l3" (.load (.local "base")) false), (.assign "l4" (.binop "isub" (.load (.local "e")) (.const .I "1")) false), (.assign "l5" (.binop "imul" (.load (.local "acc")) (.load (.local "base"))) false), (.assign "base" (.load (.local "l3")) false), (.assign "e" (.load (.local "l4")) false), (.assign "acc" (.load (.local "l5")) false)]), (.assign "s0" (.load (.local "acc")) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtTailrecKt#sumTo(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "s0", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.brk 0)] []), (.assign "l2" (.binop "isub" (.load (.local "n")) (.const .I "1")) false), (.assign "l3" (.binop "iadd" (.load (.local "acc")) (.load (.local "n"))) false), (.assign "n" (.load (.local "l2")) false), (.assign "acc" (.load (.local "l3")) false)]), (.assign "s0" (.load (.local "acc")) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bf15c55c745f838f4fca1704760a57d62ce3291d4c86d8556734e196c8074977"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtTailrecKt#collatzSteps(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecKt#gcd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecKt#lastDigit(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecKt#power(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtTailrecKt#sumTo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
