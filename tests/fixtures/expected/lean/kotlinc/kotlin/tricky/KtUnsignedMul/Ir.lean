import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#factorial(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "r", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "r" (.const .I "1") false), (.assign "i" (.const .I "2") false), (.loop 0 [(.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.load (.local "i"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "r")) (.load (.local "t1")))] none)), (.assign "r" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulAdd-zly0blg(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "a")) (.load (.local "b")))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t1")) (.load (.local "c")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulB-YVftJsw(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "t1")) (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulBB-YVftJsw(BB)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.load (.local "t3")))] none)), (.ret (some (.conv "toByte" (.load (.local "t4")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulConst-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "a")) (.const .I "-1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulHigh-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }, { name := "t4", ty := .J }, { name := "t5", ty := .I }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t3" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lushr" (.load (.local "t3")) (.const .I "32"))] none)), (.assign "t5" (.call "kotlin.UInt#constructor-impl(I)I" [(.conv "l2i" (.load (.local "t4")))] none)), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulLongConst-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "a")) (.const .J "-1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulMix-8GdB7C8(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "a")) (.load (.local "t1")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulS-HQPci0I(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "t1")) (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulSS-HQPci0I(SS)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.UShort#constructor-impl(S)S" [(.conv "i2s" (.load (.local "t3")))] none)), (.ret (some (.conv "toShort" (.load (.local "t4")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#mulWiden-feOb9K0(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t3" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "t1")) (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#powL-4PLdz1A(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "r", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .J }], body := [(.assign "r" (.const .J "1") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "r")) (.load (.local "a")))] none)), (.assign "r" (.load (.local "t1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#squareL-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lmul" (.load (.local "a")) (.load (.local "a")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedMulKt#squareU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "imul" (.load (.local "a")) (.load (.local "a")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b23b4ba1273107d45760cb68116b243376cc6874a664f897c73592b3862c7bce"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUnsignedMulKt#factorial(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulAdd-zly0blg(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulB-YVftJsw(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulBB-YVftJsw(BB)B", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulConst-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulHigh-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulLongConst-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulMix-8GdB7C8(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulS-HQPci0I(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulSS-HQPci0I(SS)S", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#mulWiden-feOb9K0(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#powL-4PLdz1A(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#squareL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedMulKt#squareU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
