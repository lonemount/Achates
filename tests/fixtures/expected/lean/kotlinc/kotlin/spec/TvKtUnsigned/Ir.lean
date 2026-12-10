import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#addB-YVftJsw(BB)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "a_1")) (.const .I "255"))] none)), (.assign "t2" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iand" (.load (.local "b_1")) (.const .I "255"))] none)), (.assign "t3" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))] none)), (.assign "t4" (.call "kotlin.UByte#constructor-impl(B)B" [(.conv "i2b" (.load (.local "t3")))] none)), (.ret (some (.conv "toByte" (.load (.local "t4")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "ladd" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#addU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "kotlin.UInt#constructor-impl(I)I" [(.binop "iadd" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.binop "iand" (.load (.local "a_1")) (.const .I "255"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#divideUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#divU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#divideUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#idB-7apg3OU(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.conv "toByte" (.load (.local "a_1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#idS-xj2QHRw(S)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := true }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.ret (some (.conv "toShort" (.load (.local "a_1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#compareUnsigned(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#maxU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#compareUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#remainderUnsigned(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#remU-feOb9K0(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#remainderUnsigned(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := true, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := true }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "kotlin.ULong#constructor-impl(J)J" [(.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a13df2e9c0169816edc8228195da435b1f12ef71891c404d3c7ad60985fc5cd2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvKtUnsignedKt#addB-YVftJsw(BB)B", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#addL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#addU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#byteToInt-7apg3OU(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#divL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#divU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#idB-7apg3OU(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#idL-VKZWuLQ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#idS-xj2QHRw(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#idU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#ltL-PWzV0Is(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#ltU-feOb9K0(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#maxU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#remL-PWzV0Is(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#remU-feOb9K0(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#toIntU-WZ4Q5Ns(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtUnsignedKt#widenU-WZ4Q5Ns(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
