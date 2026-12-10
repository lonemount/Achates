import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#assignInTest(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "t1" (.call "tricky.LoopZeroIterKt#step(I)I" [(.binop "iadd" (.load (.local "a")) (.load (.local "i")))] none)), (.assign "x" (.load (.local "t1")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "t2" (.call "tricky.LoopZeroIterKt#step(I)I" [(.binop "iadd" (.load (.local "a")) (.load (.local "i")))] none)), (.assign "x" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#emptyRange(II)I", params := [{ name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "lo")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "hi"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#forZero(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#neverTrue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.assign "s" (.const .I "5") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.load (.local "x"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#step(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.const .I "10") (.binop "imul" (.load (.local "i")) (.const .I "3")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#whileZero(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "7") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopZeroIterKt#zeroOrOne(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.block 0 [(.assign "s" (.const .I "100") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "i" (.const .I "0") false), (.loop 1 [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] [])])] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e2ae8c43606e010f80646f593f85c4bbb1f4dcbcfe8c79ee816d0112dca187ed"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LoopZeroIterKt#assignInTest(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopZeroIterKt#emptyRange(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopZeroIterKt#forZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopZeroIterKt#neverTrue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopZeroIterKt#step(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopZeroIterKt#whileZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopZeroIterKt#zeroOrOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
