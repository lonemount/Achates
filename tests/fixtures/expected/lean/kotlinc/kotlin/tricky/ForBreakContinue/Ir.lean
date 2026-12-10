import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForBreakContinueKt#continueFirst(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "i" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "5")) [(.brk 1)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForBreakContinueKt#firstMultiple(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "i", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.assign "i" (.const .I "1") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "100")) [(.brk 0)] []), (.checkDivisor (.const .I "7")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "i")) (.const .I "7")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.binop "imul" (.load (.local "i")) (.load (.local "k"))) (.const .I "500")) [(.brk 0)] []), (.assign "r" (.load (.local "i")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForBreakContinueKt#longAccumulate(IJ)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "seed", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .J }, { name := "i", ty := .I }], body := [(.assign "acc" (.load (.local "seed")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "i")) (.const .I "1")) (.const .I "0")) [(.assign "acc" (.binop "ladd" (.binop "lmul" (.load (.local "acc")) (.conv "i2l" (.const .I "31"))) (.conv "i2l" (.load (.local "i")))) false), (.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "acc")) (.const .J "0")) (.const .I "0")) [(.brk 0)] [])] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForBreakContinueKt#sumSkipBreak(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "stop", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "3")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "i")) (.const .I "3")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "stop"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "df65141c0c16dbd8861ae3396a3306fd04c3c4b60888d30bf0e8ab086998abaa"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ForBreakContinueKt#continueFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ForBreakContinueKt#firstMultiple(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ForBreakContinueKt#longAccumulate(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ForBreakContinueKt#sumSkipBreak(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
