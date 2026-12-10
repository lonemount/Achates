import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#bad(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.assign "s0" (.load (.local "t2")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#badRet(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#callerOfNullArm(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Closure#nullArmCall(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#cycA(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "review.Closure#cycB(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#cycB(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "s0", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "1")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t") (.const .I "0"))) false), (.assign "s0" (.load (.local "t3")) false)] [(.assign "t2" (.call "review.Closure#cycA(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#fact(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "1")) [(.assign "t1" (.call "review.Closure#fact(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.binop "imul" (.load (.local "n")) (.load (.local "t1"))) false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#good(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "n")) (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#nullArmCall(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.load (.local "n"))))] []), (.assign "t1" (.call "review.Closure#bad(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#nullArmGood(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.load (.local "n"))))] []), (.assign "t1" (.call "review.Closure#good(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#ownAndDead([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.assign "t1" (.load (.elem (.local "m") (.const .I "1"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t1"))), (.assign "t2" (.call "review.Closure#bad(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Closure#twoDead(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "review.Closure#bad(I)I" [(.load (.local "n"))] none)), (.assign "t2" (.call "review.Closure#badRet(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "70fec62c5a0b223a0e0105a2c20821a0843002234954e3e6a5261fd9b6861db2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Closure#bad(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#badRet(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#callerOfNullArm(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#cycA(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#cycB(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#fact(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#good(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#nullArmCall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#nullArmGood(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Closure#twoDead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
