import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#clamp(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "x")), (.load (.local "lo"))] none)), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "t1")), (.load (.local "hi"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#clampLong(JJJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.load (.local "x")), (.load (.local "lo"))] none)), (.assign "t2" (.call "java.lang.Math#min(JJ)J" [(.load (.local "t1")), (.load (.local "hi"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#maxAtEdges()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.const .I "-2147483648"), (.const .I "1")] none)), (.assign "t2" (.call "java.lang.Math#max(II)I" [(.const .I "2147483647"), (.const .I "-1")] none)), (.assign "t3" (.call "java.lang.Math#max(II)I" [(.const .I "-2147483648"), (.const .I "2147483647")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#maxAtEdgesLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "1")] none)), (.assign "t2" (.call "java.lang.Math#max(JJ)J" [(.const .J "9223372036854775807"), (.const .J "-1")] none)), (.assign "t3" (.call "java.lang.Math#max(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "9223372036854775807")] none)), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#maxI(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#maxJ(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#maxOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "m" (.const .I "-2147483648") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#max(II)I" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#maxOfLong([J)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "m" (.const .J "-9223372036854775808") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#max(JJ)J" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#minAtEdges()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#min(II)I" [(.const .I "-2147483648"), (.const .I "1")] none)), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.const .I "2147483647"), (.const .I "-1")] none)), (.assign "t3" (.call "java.lang.Math#min(II)I" [(.const .I "-2147483648"), (.const .I "2147483647")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#minAtEdgesLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#min(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "1")] none)), (.assign "t2" (.call "java.lang.Math#min(JJ)J" [(.const .J "9223372036854775807"), (.const .J "-1")] none)), (.assign "t3" (.call "java.lang.Math#min(JJ)J" [(.const .J "-9223372036854775808"), (.const .J "9223372036854775807")] none)), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#minI(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#min(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#minJ(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#min(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#minOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "m" (.const .I "2147483647") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkMathMinMax#minOfLong([J)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "m" (.const .J "9223372036854775807") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#min(JJ)J" [(.load (.local "m")), (.load (.local "t1"))] none)), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "292d174b20daf74828bd98aa5460738e54c1fe289470b192630e17f7cb39b57a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkMathMinMax#clamp(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#clampLong(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#maxAtEdges()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#maxAtEdgesLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#maxI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#maxJ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#maxOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#maxOfLong([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#minAtEdges()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#minAtEdgesLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#minI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#minJ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#minOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkMathMinMax#minOfLong([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
