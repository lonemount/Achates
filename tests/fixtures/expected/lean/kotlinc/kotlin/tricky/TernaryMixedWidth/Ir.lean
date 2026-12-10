import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#constArms(Z)J", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.const .J "2") false)] [(.assign "s0" (.const .J "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#intLong(ZIJ)J", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.conv "i2l" (.load (.local "a"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#longInt(ZJI)J", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.conv "i2l" (.load (.local "b"))) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#mixedCondition(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.conv "i2l" (.load (.local "a"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#narrowed(ZIJ)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .J }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.conv "i2l" (.load (.local "a"))) false)]), (.ret (some (.conv "l2i" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#narrowedSum(IJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) false)]), (.ret (some (.conv "l2i" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryMixedWidthKt#sumArms(IIJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.binop "ladd" (.conv "i2l" (.load (.local "b"))) (.load (.local "c"))) false)] [(.assign "s0" (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "c"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "61164ff7fd5b1b5a6e71e82dc39b65f80110ec98ffe7968061287209f799b805"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TernaryMixedWidthKt#constArms(Z)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryMixedWidthKt#intLong(ZIJ)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryMixedWidthKt#longInt(ZJI)J", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryMixedWidthKt#mixedCondition(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryMixedWidthKt#narrowed(ZIJ)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryMixedWidthKt#narrowedSum(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryMixedWidthKt#sumArms(IIJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
