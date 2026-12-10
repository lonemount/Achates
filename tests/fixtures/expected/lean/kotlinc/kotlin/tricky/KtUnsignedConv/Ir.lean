import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#b2u-7apg3OU(B)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#b2ul-7apg3OU(B)J", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .J }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a_1"))) (.const .J "255"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#i2u(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#i2ub(I)B", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.load (.local "a")))] none)), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#i2us(I)S", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UShort#constructor-impl(S)S" [(.conv "i2s" (.load (.local "a")))] none)), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#l2u-VKZWuLQ(J)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.conv "l2i" (.load (.local "a")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#literals()J", params := [], ret := { ty := .J, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.const .J "4295033085")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#long2ul(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#roundTrip(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "t1"))) (.const .J "4294967295"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.conv "l2i" (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#s2u-xj2QHRw(S)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#s2ul-xj2QHRw(S)J", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .J }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a_1"))) (.const .J "65535"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#sb2u(B)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "a_1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#sb2ub(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UByte#constructor-impl(B)B" [(.load (.local "a_1"))] none)), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#signExtendVsZero(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "a"))] none)), (.ret (some (.binop "lsub" (.conv "i2l" (.load (.local "a"))) (.binop "land" (.conv "i2l" (.load (.local "t1"))) (.const .J "4294967295")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#ss2us(S)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UShort#constructor-impl(S)S" [(.load (.local "a_1"))] none)), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtUnsignedConvKt#toDouble-WZ4Q5Ns(I)D" [{ code := "FLOAT", detail := (some "D") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UnsignedKt#uintToDouble(I)D") }, { code := "FLOAT", detail := (some "dreturn") }])

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#u2b-WZ4Q5Ns(I)B", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.load (.local "a")))] none)), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#u2i-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#u2l-WZ4Q5Ns(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#u2long-WZ4Q5Ns(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#u2s-WZ4Q5Ns(I)S", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UShort#constructor-impl(S)S" [(.conv "i2s" (.load (.local "a")))] none)), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#ub2i-7apg3OU(B)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.binop "iand" (.load (.local "a_1")) (.const .I "255"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#ub2sb-7apg3OU(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.conv "toByte" (.load (.local "a_1")))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#ul2b-VKZWuLQ(J)B", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.conv "l2i" (.load (.local "a"))))] none)), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#ul2long-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#ul2s-VKZWuLQ(J)S", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UShort#constructor-impl(S)S" [(.conv "i2s" (.conv "l2i" (.load (.local "a"))))] none)), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#us2i-xj2QHRw(S)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.ret (some (.binop "iand" (.load (.local "a_1")) (.const .I "65535"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#us2ss-xj2QHRw(S)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.ret (some (.conv "toShort" (.load (.local "a_1")))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedConvKt#widenNarrow-7apg3OU(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "t1"))) (.const .J "4294967295"))] none)), (.assign "t3" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.conv "l2i" (.load (.local "t2"))))] none)), (.ret (some (.conv "toByte" (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8ed5781b5181d0ee0ca21f5f0873bc93e726ca5d77ff7c105f551cd0d30742db"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUnsignedConvKt#b2u-7apg3OU(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#b2ul-7apg3OU(B)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#i2u(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#i2ub(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#i2us(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#l2u-VKZWuLQ(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#literals()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#long2ul(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#roundTrip(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#s2u-xj2QHRw(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#s2ul-xj2QHRw(S)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#sb2u(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#sb2ub(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#signExtendVsZero(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#ss2us(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#u2b-WZ4Q5Ns(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#u2i-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#u2l-WZ4Q5Ns(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#u2long-WZ4Q5Ns(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#u2s-WZ4Q5Ns(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#ub2i-7apg3OU(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#ub2sb-7apg3OU(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#ul2b-VKZWuLQ(J)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#ul2long-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#ul2s-VKZWuLQ(J)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#us2i-xj2QHRw(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#us2ss-xj2QHRw(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedConvKt#widenNarrow-7apg3OU(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
