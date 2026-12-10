import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#bump(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "3")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#bumpLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "x")) (.const .J "3")) (.const .J "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#discardDiv(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.StackPop#quot(II)I" [(.load (.local "a")), (.load (.local "b"))] none), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#discardDivLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.StackPop#quotLong(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#popAmongLive(IJ)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "keep", ty := .J }, { name := "t1", ty := .I }, { name := "r", ty := .J }], body := [(.assign "keep" (.binop "ladd" (.load (.local "y")) (.conv "i2l" (.load (.local "x")))) false), (.assign "t1" (.call "spec.StackPop#bump(I)I" [(.load (.local "x"))] none)), (.assign "r" (.binop "ladd" (.load (.local "keep")) (.conv "i2l" (.load (.local "t1")))) false), (.call "spec.StackPop#bumpLong(J)J" [(.load (.local "keep"))] none), (.call "spec.StackPop#bump(I)I" [(.conv "l2i" (.load (.local "keep")))] none), (.ret (some (.binop "ladd" (.load (.local "r")) (.load (.local "keep")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#popInLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.call "spec.StackPop#bump(I)I" [(.load (.local "i"))] none), (.call "spec.StackPop#bumpLong(J)J" [(.conv "i2l" (.load (.local "i")))] none), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#popInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.StackPop#bump(I)I" [(.load (.local "x"))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#popLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.StackPop#bumpLong(J)J" [(.load (.local "x"))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#popMixed(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.StackPop#bump(I)I" [(.load (.local "x"))] none), (.call "spec.StackPop#bumpLong(J)J" [(.load (.local "y"))] none), (.ret (some (.binop "isub" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#popTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.StackPop#bump(I)I" [(.load (.local "x"))] none), (.call "spec.StackPop#bump(I)I" [(.binop "iadd" (.load (.local "x")) (.const .I "1"))] none), (.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#quot(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackPop#quotLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "dcce5b1f2b20581f52f13a3edc3616df85791ae1688cb2534aed1a533ab2cc1d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StackPop#bump(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#bumpLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#discardDiv(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#discardDivLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#popAmongLive(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#popInLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#popInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#popLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#popMixed(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#popTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#quot(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackPop#quotLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
