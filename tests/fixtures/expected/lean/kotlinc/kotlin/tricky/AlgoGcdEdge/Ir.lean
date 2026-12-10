import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdEdgeKt#gcdAbs(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoGcdEdgeKt#gcdIter(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "java.lang.Math#abs(I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdEdgeKt#gcdIter(II)I", params := [{ name := "a0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "t", ty := .I }], body := [(.assign "a" (.load (.local "a0")) false), (.assign "b" (.load (.local "b0")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J", params := [{ name := "a0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .J }, { name := "b", ty := .J }, { name := "t", ty := .J }], body := [(.assign "a" (.load (.local "a0")) false), (.assign "b" (.load (.local "b0")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdEdgeKt#gcdRec(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "tricky.AlgoGcdEdgeKt#gcdRec(II)I" [(.load (.local "b")), (.binop "irem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J" [(.load (.local "b")), (.binop "lrem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdEdgeKt#gcdSame(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoGcdEdgeKt#gcdIter(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "tricky.AlgoGcdEdgeKt#gcdRec(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1")) (.load (.local "t2"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "32ef8374e639a4f6cc20bb4f3cdc811f8f3fb15f80853e5e795ce98c25ed0a85"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoGcdEdgeKt#gcdAbs(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdEdgeKt#gcdIter(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdEdgeKt#gcdIterLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdEdgeKt#gcdRec(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdEdgeKt#gcdRecLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdEdgeKt#gcdSame(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
