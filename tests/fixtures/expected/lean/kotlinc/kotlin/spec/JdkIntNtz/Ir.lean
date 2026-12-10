import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "x"))] none)), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.load (.local "i"))) [(.ite (.cmp "icmpeq" (.binop "iushr" (.load (.local "x")) (.load (.local "i"))) (.const .I "1")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#lowestBitIndex(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "x"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntz(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntzMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.const .I "2147483647")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntzMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.const .I "-2147483648")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntzMinusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.const .I "-1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntzSingleBits()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "32")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.binop "ishl" (.const .I "1") (.load (.local "i")))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.load (.local "t1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntzSum([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "t1"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntNtzKt#ntzZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "72212015bd29a37a35415f84c89910c6461bde210ca3895d9d085f4fae5d0cdf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#lowestBitIndex(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntz(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntzMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntzMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntzMinusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntzSingleBits()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntzSum([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntNtzKt#ntzZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
