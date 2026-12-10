import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoNestedLoopsKt#countPairs([JJ)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "t", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "a"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.ite (.cmp "icmpeq" (.binop "lcmp" (.binop "ladd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t"))) (.const .I "0")) [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoNestedLoopsKt#gridMax([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "best", ty := .I }, { name := "row", ty := .I }, { name := "s", ty := .I }, { name := "k", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "best" (.const .I "0") false), (.assign "row" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpgt" (.binop "iadd" (.load (.local "row")) (.load (.local "w"))) (.alen (.local "a"))) [(.brk 0)] []), (.assign "s" (.const .I "0") false), (.assign "k" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "k")) (.load (.local "w"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "iadd" (.load (.local "row")) (.load (.local "k")))), (.assign "t1" (.load (.elem (.local "a") (.binop "iadd" (.load (.local "row")) (.load (.local "k"))))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.block 2 [(.ite (.cmp "icmpne" (.load (.local "row")) (.const .I "0")) [(.ite (.cmp "icmple" (.load (.local "s")) (.load (.local "best"))) [(.brk 2)] [])] []), (.assign "best" (.load (.local "s")) false)]), (.assign "row" (.binop "iadd" (.load (.local "row")) (.load (.local "w"))) false)]), (.ret (some (.load (.local "best"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoNestedLoopsKt#pairXor([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "acc" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "a"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.assign "acc" (.binop "ixor" (.load (.local "acc")) (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoNestedLoopsKt#triSum(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "i"))) [(.brk 1)] []), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.binop "imul" (.load (.local "i")) (.load (.local "j")))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoNestedLoopsKt#triSumLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .J }, { name := "i", ty := .J }, { name := "j", ty := .J }, { name := "l8", ty := .J }], body := [(.assign "acc" (.const .J "0") false), (.assign "i" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 0)] []), (.assign "j" (.const .J "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "j")) (.load (.local "i"))) (.const .I "0")) [(.brk 1)] []), (.assign "acc" (.binop "ladd" (.load (.local "acc")) (.binop "lmul" (.load (.local "i")) (.load (.local "j")))) false), (.assign "l8" (.load (.local "j")) false), (.assign "j" (.binop "ladd" (.load (.local "l8")) (.const .J "1")) false)]), (.assign "l8" (.load (.local "i")) false), (.assign "i" (.binop "ladd" (.load (.local "l8")) (.const .J "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4dd974260d9a00243e6b24a7c3ad96fb4360ae4b0c6a75ebe2db13b799ca72f3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoNestedLoopsKt#countPairs([JJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoNestedLoopsKt#gridMax([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoNestedLoopsKt#pairXor([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoNestedLoopsKt#triSum(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoNestedLoopsKt#triSumLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
