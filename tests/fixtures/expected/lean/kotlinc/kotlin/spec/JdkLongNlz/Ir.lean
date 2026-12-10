import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#bitLength(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.load (.local "x"))] none)), (.ret (some (.binop "isub" (.const .I "64") (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#highWordOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.binop "lshl" (.conv "i2l" (.load (.local "x"))) (.const .I "32"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlz(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzIntMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.const .J "4294967295")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.const .J "9223372036854775807")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.const .J "-9223372036854775808")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzMinusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.const .J "-1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzSingleBits()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "64")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.binop "lshl" (.const .J "1") (.load (.local "i")))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.binop "iadd" (.load (.local "i")) (.const .I "1")) (.load (.local "t1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzSum([J)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.load (.local "t1"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongNlzKt#nlzZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.const .J "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "70f1c9de9eb57dd496318bbd92b0c8b597140b77ead5c7c040b57d63f8cb84f9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkLongNlzKt#bitLength(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#highWordOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlz(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzIntMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzMinusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzSingleBits()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzSum([J)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongNlzKt#nlzZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
