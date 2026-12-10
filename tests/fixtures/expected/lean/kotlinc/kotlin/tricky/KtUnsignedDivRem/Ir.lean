import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#avg-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "a")) (.load (.local "b")))] none)), (.assign "t2" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "t1")), (.const .I "2")] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#digitSumL-VKZWuLQ(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "s", ty := .J }, { name := "x", ty := .J }, { name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "x" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "x")), (.const .J "10")] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "s")) (.load (.local "t1")))] none)), (.assign "s" (.load (.local "t2")) false), (.assign "t3" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "x")), (.const .J "10")] none)), (.assign "x" (.load (.local "t3")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#digits-WZ4Q5Ns(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .I }, { name := "x", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "d" (.const .I "0") false), (.assign "x" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "x")), (.const .I "10")] none)), (.assign "x" (.load (.local "t1")) false), (.assign "d" (.binop "iadd" (.load (.local "d")) (.const .I "1")) false)]), (.ret (some (.load (.local "d"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divB-YVftJsw(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divByConst-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.const .I "7")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divByZero-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divMix-8GdB7C8(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divS-HQPci0I(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t3" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#divU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#floorDivL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#floorDivU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#modL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#modU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#quotRem-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "t1")) (.load (.local "b")))] none)), (.assign "t3" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t4" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))] none)), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#remB-YVftJsw(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#remByConst-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.const .J "1000000007")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#remL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#remMix-8GdB7C8(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#remS-HQPci0I(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t3" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedDivRemKt#remU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "04442b415b541da7affe531cec4f9dac723d1c8b6bd6e13d67b0c5a0df4ba941"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUnsignedDivRemKt#avg-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#digitSumL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#digits-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divB-YVftJsw(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divByConst-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divByZero-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divMix-8GdB7C8(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divS-HQPci0I(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#divU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#floorDivL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#floorDivU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#modL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#modU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#quotRem-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#remB-YVftJsw(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#remByConst-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#remL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#remMix-8GdB7C8(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#remS-HQPci0I(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedDivRemKt#remU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
