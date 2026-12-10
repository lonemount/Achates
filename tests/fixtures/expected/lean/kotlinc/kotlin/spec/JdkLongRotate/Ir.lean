import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateBy0(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "0")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "0")] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateBy1(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "1")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "1")] none)), (.ret (some (.binop "lxor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateBy32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "32")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "32")] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateBy63(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "63")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "63")] none)), (.ret (some (.binop "lxor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateBy64(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "64")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "64")] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateBy65(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "65")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "65")] none)), (.ret (some (.binop "lxor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateByMax(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "2147483647")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "2147483647")] none)), (.ret (some (.binop "lxor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateByMin(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "-2147483648")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "-2147483648")] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateByMinusOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.const .I "-1")] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.const .I "-1")] none)), (.ret (some (.binop "lxor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotateSweep(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "d", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "d" (.const .I "-3") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "d")) (.const .I "134")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.assign "s" (.binop "ladd" (.binop "ladd" (.binop "lmul" (.load (.local "s")) (.const .J "31")) (.load (.local "t1"))) (.load (.local "t2"))) false), (.assign "d" (.binop "iadd" (.load (.local "d")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotl(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#rotr(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLongRotateKt#roundTrip(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.assign "t2" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "t1")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "51d1f2ef47a1d83b3463b484053ce2076301a97c5994ecfb7a794dd791948fac"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkLongRotateKt#rotateBy0(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateBy1(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateBy32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateBy63(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateBy64(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateBy65(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateByMax(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateByMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateByMinusOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotateSweep(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotl(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#rotr(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLongRotateKt#roundTrip(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
