import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#aboveHalf(C)Z", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ite (.cmp "icmple" (.load (.local "c_1")) (.const .I "32767")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#castMinusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "65535")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#castToLong(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#fromInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.load (.local "x")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#fromNegByte(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "i2c" (.load (.local "b_1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#fromShort(S)I", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.ret (some (.conv "i2c" (.load (.local "s_1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#loadAt([CI)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#loadNegative([CI)Z", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#minusOneChar()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.const .I "65535"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#neverNegative(C)Z", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ite (.cmp "icmpge" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#shiftRight([CI)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.binop "ishr" (.load (.local "t1")) (.const .I "8"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#sum([C)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharUnsignedKt#toLong([CI)J", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.conv "i2l" (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0735f479e29df15b68a4268188498971668e4e75efcdd6d07563bdcb53c804af"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitCharUnsignedKt#aboveHalf(C)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#castMinusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#castToLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#fromInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#fromNegByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#fromShort(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#loadAt([CI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#loadNegative([CI)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#minusOneChar()C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#neverNegative(C)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#shiftRight([CI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#sum([C)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharUnsignedKt#toLong([CI)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
