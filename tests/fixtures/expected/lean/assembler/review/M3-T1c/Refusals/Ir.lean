import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "kotlin.jvm.internal.Intrinsics#checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#aastoreCube([[[J[[J)V", params := [{ name := "p0", ty := (.arr (.arr (.arr .J))), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr (.arr .J)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#aastoreDepth([[[I[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "aastore") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#aastoreMismatch([[J[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "aastore") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#aastoreRow([[I[I)V", params := [{ name := "p0", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.const .I "0")), (.store (.elem (.local "p0") (.const .I "0")) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#acmp([I[I)I" [{ code := "IDENTITY", detail := none }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#anew(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#checkNotNullBare([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#checkNotNullTwoArgs([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#classArrayReturn(I)[Ljava/lang/Object;" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/Object;") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#deadAfterReturn([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "nop") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#expressionValue([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#floatArrayParam([[F)I" [{ code := "FLOAT", detail := (some "[[F") }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#floatParam(F)I" [{ code := "FLOAT", detail := (some "F") }])

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ldcAlone(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }])

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ldcAtTarget([II)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V") }])

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ldcBeforeCheckNotNull([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V") }])

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ldcBeforeNop([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V") }])

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ldcOtherDescriptor([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)Z") }])

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#ldcOtherOwner([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V") }])

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#multiClass(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[[Ljava/lang/String;") }])

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#multiClassFewer(I)I" [{ code := "NULL_ELEMENTS", detail := none }, { code := "UNSUPPORTED_TYPE", detail := (some "[[Ljava/lang/String;") }])

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#multiFewer(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#multiFloatOne(I)I" [{ code := "FLOAT", detail := (some "multianewarray") }, { code := "NULL_ELEMENTS", detail := none }])

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#multiOne(I)[I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "p0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "p0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#multiThree(III)[[[J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr (.arr .J))), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .J))) }], body := [(.checkNewsize (.load (.local "p0"))), (.checkNewsize (.load (.local "p1"))), (.checkNewsize (.load (.local "p2"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .J))) [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#newDouble(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#newFloat(I)I" [{ code := "FLOAT", detail := (some "newarray") }])

def «#method30» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Refusals#paramNarrow(BSC)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "p1_1", ty := .I }, { name := "p2_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.assign "p1_1" (.conv "ofShort" (.load (.local "p1"))) false), (.assign "p2_1" (.conv "ofChar" (.load (.local "p2"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "p0_1")) (.load (.local "p1_1"))) (.load (.local "p2_1")))))], outlines := [] })

def «#method31» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Refusals#textEntry([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29», «#method30», «#method31»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cbd2ca1a3d4b79e117d1b1df8187eaabdf30c35f081241f55b1142b5ca52e33d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Refusals#multiOne(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refusals#multiThree(III)[[[J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Refusals#paramNarrow(BSC)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
