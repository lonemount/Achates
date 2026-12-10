import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#atLeast(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#cmp(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#digits(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .I }, { name := "x", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "d" (.const .I "0") false), (.assign "x" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "x")), (.const .I "10")] none)), (.assign "x" (.load (.local "t1")) false), (.assign "d" (.binop "iadd" (.load (.local "d")) (.const .I "1")) false)]), (.ret (some (.load (.local "d"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#div(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#divConst(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.const .I "10")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#divZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#less(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#minU(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#quotRem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.load (.local "b"))) (.load (.local "t2")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#rem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#remConst(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.const .I "1000000007")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#remZero(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#wide(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Integer#toUnsignedLong(I)J" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkUnsignedIntKt#widenSum(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Integer#toUnsignedLong(I)J" [(.load (.local "a"))] none)), (.assign "t2" (.call "java.lang.Integer#toUnsignedLong(I)J" [(.load (.local "b"))] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b5a18aeb5db955d6805aa97d6d61098dd3fad21fc2899a21d4a49bdc5abb6d94"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkUnsignedIntKt#atLeast(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#cmp(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#digits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#divConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#divZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#less(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#minU(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#quotRem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#rem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#remConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#remZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#wide(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkUnsignedIntKt#widenSum(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
