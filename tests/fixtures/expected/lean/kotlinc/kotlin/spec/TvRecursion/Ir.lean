import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#ackLike(II)I", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "m")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "n")) (.const .I "1"))))] []), (.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "spec.TvRecursionKt#ackLike(II)I" [(.binop "isub" (.load (.local "m")) (.const .I "1")), (.const .I "1")] none)), (.ret (some (.load (.local "t1"))))] []), (.assign "t2" (.call "spec.TvRecursionKt#ackLike(II)I" [(.load (.local "m")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "t3" (.call "spec.TvRecursionKt#ackLike(II)I" [(.binop "isub" (.load (.local "m")) (.const .I "1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#depth([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ite (.cmp "icmplt" (.load (.local "i")) (.alen (.local "a"))) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "spec.TvRecursionKt#depth([II)I" [(.load (.local "a")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] none)), (.assign "s0" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#fact(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "1")) [(.assign "t1" (.call "spec.TvRecursionKt#fact(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.binop "imul" (.load (.local "n")) (.load (.local "t1"))) false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#fib(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "2")) [(.assign "t1" (.call "spec.TvRecursionKt#fib(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "t2" (.call "spec.TvRecursionKt#fib(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "2"))] none)), (.assign "s0" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) false)] [(.assign "s0" (.load (.local "n")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#gcd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "b")) (.const .I "0")) [(.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "spec.TvRecursionKt#gcd(II)I" [(.load (.local "b")), (.binop "irem" (.load (.local "a")) (.load (.local "b")))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#isEven(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "spec.TvRecursionKt#isOdd(I)Z" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#isOdd(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "spec.TvRecursionKt#isEven(I)Z" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#sumArray([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "spec.TvRecursionKt#depth([II)I" [(.load (.local "a")), (.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#sumTo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "spec.TvRecursionKt#sumTo(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.binop "iadd" (.load (.local "n")) (.load (.local "t1"))) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvRecursionKt#throwsAtZero(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "0")) [(.throw "java.lang.IllegalStateException")] []), (.assign "t1" (.call "spec.TvRecursionKt#throwsAtZero(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "17fa8784785e7994ebcff683984de2b622edd01f9aeea5a93eb7a6fae0eb67d5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvRecursionKt#ackLike(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#depth([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#fact(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#fib(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#gcd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#isEven(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#isOdd(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#sumArray([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#sumTo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvRecursionKt#throwsAtZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
