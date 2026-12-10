import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#lowWordZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.binop "lshl" (.conv "i2l" (.load (.local "x"))) (.const .I "32"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#lowestBitIndex(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.load (.local "x"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntz(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntzMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.const .J "9223372036854775807")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntzMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.const .J "-9223372036854775808")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntzMinusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.const .J "-1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntzSingleBits()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "64")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.binop "lshl" (.const .J "1") (.load (.local "i")))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.load (.local "t1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntzSum([J)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.load (.local "t1"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNtz#ntzZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.const .J "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "52aacc8bd124d49ad78126f7262d2c9f1a7585b978f5becc248aca479f338dfc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkLongNtz#lowWordZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#lowestBitIndex(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntz(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntzMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntzMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntzMinusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntzSingleBits()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntzSum([J)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNtz#ntzZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
