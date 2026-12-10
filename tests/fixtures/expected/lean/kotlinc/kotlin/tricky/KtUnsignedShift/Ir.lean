import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#andB-YVftJsw(BB)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.binop "iand" (.load (.local "a_1")) (.load (.local "b_1"))))] none)), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#andL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#andU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#clearBit-4PLdz1A(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lshl" (.const .J "1") (.load (.local "n")))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lxor" (.load (.local "t1")) (.const .J "-1"))] none)), (.assign "t3" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.load (.local "a")) (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#countOnes-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#countOnesL-VKZWuLQ(J)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#field-qim9Vi0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iushr" (.load (.local "a")) (.load (.local "n")))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "t1")) (.const .I "255"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedShiftKt#highest-WZ4Q5Ns(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#highestOneBit(I)I") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#invB-7apg3OU(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.binop "ixor" (.load (.local "a_1")) (.const .I "-1")))] none)), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#invL-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lxor" (.load (.local "a")) (.const .J "-1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#invU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ixor" (.load (.local "a")) (.const .I "-1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#leading-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfLeadingZeros(I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#orS-HQPci0I(SS)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UShort#constructor-impl(S)S" [(.conv "i2s" (.binop "ior" (.load (.local "a_1")) (.load (.local "b_1"))))] none)), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#orU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ior" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#rotl-qim9Vi0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#rotrL-4PLdz1A(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#setBit-qim9Vi0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ishl" (.const .I "1") (.load (.local "n")))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ior" (.load (.local "a")) (.load (.local "t1")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shlConst-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ishl" (.load (.local "a")) (.const .I "33"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shlL-4PLdz1A(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lshl" (.load (.local "a")) (.load (.local "n")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shlLongConst-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lshl" (.load (.local "a")) (.const .I "64"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shlU-qim9Vi0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ishl" (.load (.local "a")) (.load (.local "n")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shrConst-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iushr" (.load (.local "a")) (.const .I "32"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shrL-4PLdz1A(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lushr" (.load (.local "a")) (.load (.local "n")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shrLongConst-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lushr" (.load (.local "a")) (.const .I "63"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#shrU-qim9Vi0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iushr" (.load (.local "a")) (.load (.local "n")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#trailingL-VKZWuLQ(J)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#xorL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lxor" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedShiftKt#xorU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "ixor" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d29ac6c9fa1423cb04362524e936afc7490683e758860127a62b46b9c6ed3a2c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUnsignedShiftKt#andB-YVftJsw(BB)B", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#andL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#andU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#clearBit-4PLdz1A(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#countOnes-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#countOnesL-VKZWuLQ(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#field-qim9Vi0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#invB-7apg3OU(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#invL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#invU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#leading-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#orS-HQPci0I(SS)S", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#orU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#rotl-qim9Vi0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#rotrL-4PLdz1A(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#setBit-qim9Vi0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shlConst-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shlL-4PLdz1A(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shlLongConst-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shlU-qim9Vi0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shrConst-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shrL-4PLdz1A(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shrLongConst-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#shrU-qim9Vi0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#trailingL-VKZWuLQ(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#xorL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedShiftKt#xorU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
