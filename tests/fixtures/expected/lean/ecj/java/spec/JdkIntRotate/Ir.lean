import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateBy0(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "0")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "0")] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateBy1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "1")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "1")] none)), (.ret (some (.binop "ixor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateBy31(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "31")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "31")] none)), (.ret (some (.binop "ixor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateBy32(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "32")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "32")] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateBy33(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "33")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "33")] none)), (.ret (some (.binop "ixor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateByMax(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "2147483647")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "2147483647")] none)), (.ret (some (.binop "ixor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateByMin(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "-2147483648")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "-2147483648")] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateByMinusOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "-1")] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.const .I "-1")] none)), (.ret (some (.binop "ixor" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotateSweep(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "d", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "d" (.const .I "-3") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "d")) (.const .I "70")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.assign "s" (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "31")) (.load (.local "t1"))) (.load (.local "t2"))) false), (.assign "d" (.binop "iadd" (.load (.local "d")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotl(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#rotr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkIntRotate#roundTrip(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.assign "t2" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "t1")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "69578f28b495de3f18ee915a01c5b0fbecaad5461697fb90279099c55c140e3a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkIntRotate#rotateBy0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateBy1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateBy31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateBy32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateBy33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateByMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateByMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateByMinusOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotateSweep(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#rotr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkIntRotate#roundTrip(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
