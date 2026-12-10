import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#atLeastHalf(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmplt" (.binop "iand" (.load (.local "b_1")) (.const .I "255")) (.const .I "128")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#compare(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpge" (.load (.local "a_1")) (.load (.local "b_1"))) [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.load (.local "b_1"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#compareUnsigned(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "x", ty := .I }, { name := "y", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.binop "iand" (.load (.local "a_1")) (.const .I "255")) false), (.assign "y" (.binop "iand" (.load (.local "b_1")) (.const .I "255")) false), (.ite (.cmp "icmpge" (.load (.local "x")) (.load (.local "y"))) [(.ite (.cmp "icmpne" (.load (.local "x")) (.load (.local "y"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#eq128(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "128")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#eq128Masked(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "b_1")) (.const .I "255")) (.const .I "128")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#eq255(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "255")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#eqCastFF(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "-1")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#eqMinus128(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "-128")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#less(BB)Z", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpge" (.load (.local "a_1")) (.load (.local "b_1"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#lessUnsigned(BB)Z", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpge" (.binop "iand" (.load (.local "a_1")) (.const .I "255")) (.binop "iand" (.load (.local "b_1")) (.const .I "255"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#positive(B)Z", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmple" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompareKt#sameBit([BII)Z", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.ite (.cmp "icmpne" (.load (.local "t1")) (.load (.local "t2"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "86a28f6e7e21ef3f87fb2768da9033ac68ca0333920e0f9cf6e0086f92c14bee"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitByteCompareKt#atLeastHalf(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#compare(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#compareUnsigned(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#eq128(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#eq128Masked(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#eq255(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#eqCastFF(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#eqMinus128(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#less(BB)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#lessUnsigned(BB)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#positive(B)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompareKt#sameBit([BII)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
