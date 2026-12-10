import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyMixed#bothNull()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyMixed#byteToBoolean([B[ZI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyMixed#charToInt([C[I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyMixed#intToLong([I[JI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyMixed#longToInt([J[II)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }], body := [(.assign "t1" (.const (.arr .C) "null") false), (.checkNonnull (.local "a")), (.checkNonnull (.local "t1")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "t1")), (.const .I "0"), (.const .I "1")] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V", params := [{ name := "b", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.assign "t1" (.const (.arr .J) "null") false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "b")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "b")), (.const .I "0"), (.const .I "1")] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyMixed#nullThenRange([S)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }], body := [(.assign "t1" (.const (.arr .S) "null") false), (.checkNonnull (.local "a")), (.checkNonnull (.local "t1")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "-1"), (.load (.local "t1")), (.const .I "-1"), (.const .I "-1")] none), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyMixed#sameTypeControl([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "b")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkArraycopyMixed#shortToChar([S[CI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c413e91e794b143638423270bde25ee236e81f6313f1ef89ef4037d0aa499cdd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyMixed#nullThenRange([S)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyMixed#sameTypeControl([I[II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
