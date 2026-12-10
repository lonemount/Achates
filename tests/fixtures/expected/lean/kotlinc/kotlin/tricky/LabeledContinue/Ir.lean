import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledContinueKt#longSum(J)J", params := [{ name := "m", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "6")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "6")) [(.brk 1)] []), (.ite (.cmp "icmpgt" (.binop "lcmp" (.conv "i2l" (.binop "imul" (.load (.local "i")) (.load (.local "j")))) (.load (.local "m"))) (.const .I "0")) [(.brk 1)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.binop "lshl" (.conv "i2l" (.load (.local "i"))) (.load (.local "j")))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledContinueKt#sumSkip(I)I", params := [{ name := "skip", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "8")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "8")) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.load (.local "j")) (.load (.local "skip"))) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.binop "imul" (.load (.local "i")) (.load (.local "j"))) (.const .I "1"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledContinueKt#whileContinue(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }, { name := "j", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "10")) [(.brk 1)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.checkDivisor (.const .I "3")), (.ite (.cmp "icmpeq" (.binop "irem" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.const .I "3")) (.load (.local "k"))) [(.cont 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "j"))) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1000")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ce53881f87e6dfd18b7e1568b14d9958f6b948b4f1f9b0e8ca428d21fd3ea89a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LabeledContinueKt#longSum(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LabeledContinueKt#sumSkip(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LabeledContinueKt#whileContinue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
