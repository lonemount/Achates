import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreakKt#bitLength(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "n", ty := .I }], body := [(.assign "y" (.load (.local "x")) false), (.assign "n" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "y")) (.const .I "0")) [(.brk 0)] []), (.assign "y" (.binop "iushr" (.load (.local "y")) (.const .I "1")) false), (.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "1")) false)]), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreakKt#countDown(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }, { name := "c", ty := .I }], body := [(.assign "m" (.load (.local "n")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "m")) (.const .I "0")) [(.brk 0)] []), (.assign "m" (.binop "iadd" (.load (.local "m")) (.const .I "-3")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreakKt#firstPow2Above(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p", ty := .I }], body := [(.assign "p" (.const .I "1") false), (.loop 0 [(.ite (.cmp "icmpgt" (.load (.local "p")) (.load (.local "n"))) [(.brk 0)] []), (.assign "p" (.binop "ishl" (.load (.local "p")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "p")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreakKt#gcdBreak(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "y", ty := .J }, { name := "t", ty := .J }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "y")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "y"))), (.assign "t" (.binop "lrem" (.load (.local "x")) (.load (.local "y"))) false), (.assign "x" (.load (.local "y")) false), (.assign "y" (.load (.local "t")) false)]), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreakKt#ownLine(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iushr" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreakKt#sqrtFloor(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpgt" (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.binop "iadd" (.load (.local "i")) (.const .I "1"))) (.load (.local "x"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "97d6510cb777620c1b826df66967025ce9aa8ec6b69d8b311400257aaa28e378"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.WhileTrueBreakKt#bitLength(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreakKt#countDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreakKt#firstPow2Above(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreakKt#gcdBreak(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreakKt#ownLine(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreakKt#sqrtFloor(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
