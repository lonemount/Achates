import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#clamp(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "x")), (.load (.local "lo"))] none)), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "t1")), (.load (.local "hi"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#clampLong(JJJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.load (.local "x")), (.load (.local "lo"))] none)), (.assign "t2" (.call "java.lang.Math#min(JJ)J" [(.load (.local "t1")), (.load (.local "hi"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#maxAtEdges()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.const .I "-2147483648"), (.const .I "1")] none)), (.assign "t2" (.call "java.lang.Math#max(II)I" [(.const .I "2147483647"), (.const .I "-1")] none)), (.assign "t3" (.call "java.lang.Math#max(II)I" [(.const .I "-2147483648"), (.const .I "2147483647")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#maxAtEdgesLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "1")] none)), (.assign "t2" (.call "java.lang.Math#max(JJ)J" [(.const .J "9223372036854775807"), (.const .J "-1")] none)), (.assign "t3" (.call "java.lang.Math#max(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "9223372036854775807")] none)), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#maxI(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#maxJ(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#maxOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "m" (.const .I "-2147483648") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#max(II)I" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#maxOfLong([J)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }, { name := "i", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "m" (.const .J "-9223372036854775808") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l4" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#max(JJ)J" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#minAtEdges()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#min(II)I" [(.const .I "-2147483648"), (.const .I "1")] none)), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.const .I "2147483647"), (.const .I "-1")] none)), (.assign "t3" (.call "java.lang.Math#min(II)I" [(.const .I "-2147483648"), (.const .I "2147483647")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#minAtEdgesLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#min(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "1")] none)), (.assign "t2" (.call "java.lang.Math#min(JJ)J" [(.const .J "9223372036854775807"), (.const .J "-1")] none)), (.assign "t3" (.call "java.lang.Math#min(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "9223372036854775807")] none)), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#minI(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#min(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#minJ(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#min(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#minOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "m" (.const .I "2147483647") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMaxKt#minOfLong([J)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }, { name := "i", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "m" (.const .J "9223372036854775807") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l4" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#min(JJ)J" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "98fc809dd91ab13d4cd2dd481c8a82833dc6ca3ad673e269e8c82f0ac08420b6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkMathMinMaxKt#clamp(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#clampLong(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#maxAtEdges()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#maxAtEdgesLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#maxI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#maxJ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#maxOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#maxOfLong([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#minAtEdges()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#minAtEdgesLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#minI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#minJ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#minOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMaxKt#minOfLong([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
