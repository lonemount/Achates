import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#cmpB-YVftJsw(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.jvm.internal.Intrinsics#compare(II)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255")), (.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#cmpL-PWzV0Is(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#cmpMix-LMfZGw8(IB)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t2" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#cmpS-HQPci0I(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.jvm.internal.Intrinsics#compare(II)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535")), (.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#cmpU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#cmpWide-8GdB7C8(JI)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#countBelow-qim9Vi0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "i"))] none)), (.assign "t2" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "t1")), (.load (.local "a"))] none)), (.ite (.cmp "icmplt" (.load (.local "t2")) (.const .I "0")) [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#eqL-PWzV0Is(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#eqU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#geB-YVftJsw(BB)Z", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.jvm.internal.Intrinsics#compare(II)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255")), (.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#geL-PWzV0Is(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#geU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmplt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#gtL-PWzV0Is(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#gtS-HQPci0I(SS)Z", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.jvm.internal.Intrinsics#compare(II)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535")), (.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#gtU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#isMax-WZ4Q5Ns(I)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.const .I "-1")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#leL-PWzV0Is(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#leU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#ltB-YVftJsw(BB)Z", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.jvm.internal.Intrinsics#compare(II)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255")), (.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#ltL-PWzV0Is(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#ltMix-s_vtm1Y(IS)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "t1"))] none)), (.ite (.cmp "icmpge" (.load (.local "t2")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#ltS-HQPci0I(SS)Z", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.jvm.internal.Intrinsics#compare(II)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535")), (.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#ltU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#maxL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#minU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#neU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#ordered-zly0blg(III)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "t2" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "b")), (.load (.local "c"))] none)), (.ite (.cmp "icmple" (.load (.local "t2")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#signBoundary-WZ4Q5Ns(I)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.const .I "2147483647")] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#signBoundaryL-VKZWuLQ(J)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.const .J "9223372036854775807")] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedCompareKt#three-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5ec098b202edc25b4e7fcc9126de9184ac6a95db3e9fed6064b345782d45c326"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUnsignedCompareKt#cmpB-YVftJsw(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#cmpL-PWzV0Is(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#cmpMix-LMfZGw8(IB)I", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#cmpS-HQPci0I(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#cmpU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#cmpWide-8GdB7C8(JI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#countBelow-qim9Vi0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#eqL-PWzV0Is(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#eqU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#geB-YVftJsw(BB)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#geL-PWzV0Is(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#geU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#gtL-PWzV0Is(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#gtS-HQPci0I(SS)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#gtU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#isMax-WZ4Q5Ns(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#leL-PWzV0Is(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#leU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#ltB-YVftJsw(BB)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#ltL-PWzV0Is(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#ltMix-s_vtm1Y(IS)Z", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#ltS-HQPci0I(SS)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#ltU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#maxL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#minU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#neU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#ordered-zly0blg(III)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#signBoundary-WZ4Q5Ns(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#signBoundaryL-VKZWuLQ(J)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedCompareKt#three-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
