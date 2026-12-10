import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#argMax([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "best", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "best" (.const .I "-1") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.block 1 [(.ite (.cmp "icmpge" (.load (.local "best")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "best"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "best")))) false), (.assign "t3" (.call "tricky.AlgoLoopCallsKt#better(II)Z" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ite (.cmp "icmpeq" (.load (.local "t3")) (.const .I "0")) [(.brk 1)] [])] []), (.assign "best" (.load (.local "i")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "best"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#better(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.load (.local "y"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#gcd(II)I", params := [{ name := "a0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "t", ty := .I }], body := [(.assign "a" (.load (.local "a0")) false), (.assign "b" (.load (.local "b0")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#gcdAll([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "g", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "g" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.AlgoLoopCallsKt#gcd(II)I" [(.load (.local "g")), (.load (.local "t1"))] none)), (.assign "g" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#iterate(II)I", params := [{ name := "x0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "tricky.AlgoLoopCallsKt#step(I)I" [(.load (.local "x"))] none)), (.assign "x" (.load (.local "t1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#pop(J)I", params := [{ name := "x0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "c", ty := .I }], body := [(.assign "x" (.load (.local "x0")) false), (.assign "c" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "land" (.load (.local "x")) (.binop "lsub" (.load (.local "x")) (.const .J "1"))) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#popTotal([J)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.AlgoLoopCallsKt#pop(J)I" [(.load (.local "t1"))] none)), (.assign "c" (.binop "iadd" (.load (.local "c")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#sq(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "x")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#step(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "1103515245")) (.const .I "12345"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoLoopCallsKt#sumSquares([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.AlgoLoopCallsKt#sq(I)I" [(.load (.local "t1"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "19b0201ec2a2aae566fbee5dd894931396322a3e828697cc0cf722b294d1bef1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoLoopCallsKt#argMax([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#better(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#gcd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#gcdAll([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#iterate(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#pop(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#popTotal([J)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#sq(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#step(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoLoopCallsKt#sumSquares([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
