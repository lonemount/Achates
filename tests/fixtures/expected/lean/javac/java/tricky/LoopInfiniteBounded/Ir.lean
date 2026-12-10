import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopInfiniteBounded#countBits(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "x" (.binop "iand" (.load (.local "x")) (.binop "isub" (.load (.local "x")) (.const .I "1"))) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopInfiniteBounded#firstBitSet(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpne" (.binop "iand" (.binop "iushr" (.load (.local "x")) (.load (.local "i"))) (.const .I "1")) (.const .I "0")) [(.brk 0)] []), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "31")) [(.brk 1)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopInfiniteBounded#gcdLoop(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopInfiniteBounded#lastSet(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "63") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.ite (.cmp "icmpne" (.binop "lcmp" (.binop "land" (.binop "lshr" (.load (.local "x")) (.load (.local "i"))) (.const .J "1")) (.const .J "0")) (.const .I "0")) [(.brk 1)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.conv "i2l" (.load (.local "i")))))]), (.ret (some (.const .J "-1")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopInfiniteBounded#searchDown(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-5")) false)]), (.ret (some (.binop "isub" (.load (.local "n")) (.load (.local "i")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "02abc4a28ffba27d612abbaf9bb8cc6d04bc04eefcfa6943ca38e228fbd400b4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LoopInfiniteBounded#countBits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopInfiniteBounded#firstBitSet(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopInfiniteBounded#gcdLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopInfiniteBounded#lastSet(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopInfiniteBounded#searchDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
