import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addB-YVftJsw(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addBB-YVftJsw(BB)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.load (.local "t3")))] none)), (.ret (some (.conv "toByte" (.load (.local "t4")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addConst-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "a")) (.const .I "-1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addLongConst-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "a")) (.const .J "-1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addS-HQPci0I(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addSS-HQPci0I(SS)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "65535"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "65535"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.UShort#constructor-impl(S)S" [(.conv "i2s" (.load (.local "t3")))] none)), (.ret (some (.conv "toShort" (.load (.local "t4")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#addU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#decL-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lsub" (.load (.local "a")) (.const .J "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#decU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "isub" (.load (.local "a")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#incL-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "a")) (.const .J "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#incU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "a")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#maxPlusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#minMinusOne()J", params := [], ret := { ty := .J, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.const .J "-1")))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#mixL-8GdB7C8(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))] none)), (.assign "t2" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "a")) (.load (.local "t1")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#mixU-LMfZGw8(IB)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "a")) (.load (.local "t1")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#negU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "isub" (.const .I "0") (.load (.local "a")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#subBB-YVftJsw(BB)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "isub" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.load (.local "t3")))] none)), (.ret (some (.conv "toByte" (.load (.local "t4")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#subL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "lsub" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#subU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "isub" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#sumTo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "s")) (.const .I "-294967296"))] none)), (.assign "s" (.load (.local "t1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUnsignedAddKt#sumToL(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "s")) (.const .J "9223372036854775807"))] none)), (.assign "s" (.load (.local "t1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6c70d4f078bde5d91e809442a5387640b66c08ed36fd1b0dc8e7e7b364ac7ba0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUnsignedAddKt#addB-YVftJsw(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addBB-YVftJsw(BB)B", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addConst-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addLongConst-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addS-HQPci0I(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addSS-HQPci0I(SS)S", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#addU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#decL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#decU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#incL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#incU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#maxPlusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#minMinusOne()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#mixL-8GdB7C8(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#mixU-LMfZGw8(IB)I", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#negU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#subBB-YVftJsw(BB)B", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#subL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#subU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#sumTo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUnsignedAddKt#sumToL(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
