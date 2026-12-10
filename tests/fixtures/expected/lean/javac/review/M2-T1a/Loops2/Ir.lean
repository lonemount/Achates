import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#bodyIsIf(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "i")) (.const .I "2")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#breakOuterAfterInner(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "i"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.load (.local "j")) (.const .I "3")) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "20")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#continueOuterFromDo(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.load (.local "m")) false), (.block 1 [(.loop 2 [(.ite (.cmp "icmpeq" (.load (.local "j")) (.load (.local "i"))) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "j"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "j")) (.const .I "0")) [(.brk 2)] [])]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1000")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#doWhileInFor(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.load (.local "i")) false), (.loop 1 [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "j"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "j")) (.const .I "0")) [(.brk 1)] [])]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#labeled(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "k", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.block 1 [(.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 2)] []), (.assign "k" (.const .I "0") false), (.block 3 [(.loop 4 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "3")) [(.brk 4)] []), (.ite (.cmp "icmpeq" (.load (.local "k")) (.load (.local "j"))) [(.brk 3)] []), (.ite (.cmp "icmpeq" (.binop "iadd" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.load (.local "k"))) (.const .I "9")) [(.brk 0)] []), (.ite (.cmp "icmpeq" (.load (.local "j")) (.const .I "2")) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "k"))) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false)]), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#longCounter(J)I", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .J }, { name := "c", ty := .I }], body := [(.assign "i" (.const .J "0") false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "3")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#switchContinue(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.block 1 [(.block 2 [(.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.brk 1)]), (["1"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false), (.brk 2)]), (["2"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false)])] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "4")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#threeExits(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.block 1 [(.loop 2 [(.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpgt" (.binop "imul" (.load (.local "i")) (.load (.local "i"))) (.const .I "50")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "7")) [(.brk 1)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))]), (.ret (some (.const .I "7")))]), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Loops2#whileTrueReturn(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "3")) false), (.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] [])]), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bba0a9dafe4346c08d6bdf58d510435a70bd76cdefdb13ec4684fd21abac9a5a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Loops2#bodyIsIf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#breakOuterAfterInner(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#continueOuterFromDo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#doWhileInFor(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#labeled(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#longCounter(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#switchContinue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#threeExits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Loops2#whileTrueReturn(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
