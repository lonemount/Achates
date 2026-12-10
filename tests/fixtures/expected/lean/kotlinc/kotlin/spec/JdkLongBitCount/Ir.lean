import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#bitCountSingleBits()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "64")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.binop "lshl" (.const .J "1") (.load (.local "i")))] none)), (.assign "t2" (.call "java.lang.Long#bitCount(J)I" [(.binop "lsub" (.binop "lshl" (.const .J "1") (.load (.local "i"))) (.const .J "1"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.load (.local "t1"))) (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "3")) (.load (.local "t2"))))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#bits(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#bitsMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.const .J "9223372036854775807")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#bitsMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.const .J "-9223372036854775808")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#bitsMinusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.const .J "-1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#bitsZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.const .J "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#halves(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.binop "lushr" (.load (.local "x")) (.const .I "32"))] none)), (.assign "t2" (.call "java.lang.Long#bitCount(J)I" [(.binop "land" (.load (.local "x")) (.const .J "4294967295"))] none)), (.assign "t3" (.call "java.lang.Long#bitCount(J)I" [(.load (.local "x"))] none)), (.ret (some (.binop "isub" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#hamming(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.binop "lxor" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongBitCountKt#popSum([J)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Long#bitCount(J)I" [(.load (.local "t1"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e4fe8c8ef2076cfa6475a11e073298eae72daf592e3a264b91ec08e8963ee9e2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkLongBitCountKt#bitCountSingleBits()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#bits(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#bitsMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#bitsMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#bitsMinusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#bitsZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#halves(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#hamming(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongBitCountKt#popSum([J)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
