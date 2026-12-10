import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreak#bitLength(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "n", ty := .I }], body := [(.assign "n" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "iushr" (.load (.local "x")) (.const .I "1")) false), (.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "1")) false)]), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreak#countDown(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.brk 0)] []), (.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "-3")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreak#firstPow2Above(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p", ty := .I }], body := [(.assign "p" (.const .I "1") false), (.loop 0 [(.ite (.cmp "icmpgt" (.load (.local "p")) (.load (.local "n"))) [(.brk 0)] []), (.assign "p" (.binop "ishl" (.load (.local "p")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "p")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreak#gcdBreak(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .J }], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.WhileTrueBreak#sqrtFloor(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpgt" (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.binop "iadd" (.load (.local "i")) (.const .I "1"))) (.load (.local "x"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7ecc7d24683cf174a730459c1b02503333b8056564478f95ee80ab8c1cf4f087"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.WhileTrueBreak#bitLength(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreak#countDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreak#firstPow2Above(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreak#gcdBreak(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.WhileTrueBreak#sqrtFloor(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
