import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#atLeast(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#cmp(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#digitSum(J)I", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "x", ty := .J }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "s" (.const .I "0") false), (.assign "x" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "x")), (.const .J "10")] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.conv "l2i" (.load (.local "t1")))) false), (.assign "t2" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "x")), (.const .J "10")] none)), (.assign "x" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#div(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#divConst(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.const .J "10")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#divZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.const .J "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#less(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#maxU(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#quotRem(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "t1")) (.load (.local "b"))) (.load (.local "t2")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#rem(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#remConst(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.const .J "1000000007")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedLongKt#remZero(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.const .J "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "03daf5577fd756dbac884da7421778e04f7ad6e74a2131f5f8637a0da6c41ddc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkUnsignedLongKt#atLeast(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#cmp(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#digitSum(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#div(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#divConst(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#divZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#less(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#maxU(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#quotRem(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#rem(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#remConst(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedLongKt#remZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
