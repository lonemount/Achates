import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#anyShared(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#asInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "pitfall.PitBoolFromIntKt#nonZero(I)Z" [(.load (.local "x"))] none)), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#flagSum(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "x")) (.const .I "1")) (.const .I "1")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "x")) (.const .I "2")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false)] []), (.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "4")) false)] []), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#lowBit(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "x")) (.const .I "1")) (.const .I "1")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#lowBitNe(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "x")) (.const .I "1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#nonZero(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#oddAbs(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkDivisor (.const .I "2")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "x")) (.const .I "2")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#oddByRem(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "x")) (.const .I "2")) (.const .I "1")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#truncated(J)Z", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.conv "l2i" (.load (.local "x"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoolFromIntKt#wide(J)Z", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "70786c158292a8583a40e41d566e94d30b3028043911bec66c974098c98e877c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitBoolFromIntKt#anyShared(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#asInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#flagSum(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#lowBit(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#lowBitNe(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#nonZero(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#oddAbs(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#oddByRem(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#truncated(J)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoolFromIntKt#wide(J)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
