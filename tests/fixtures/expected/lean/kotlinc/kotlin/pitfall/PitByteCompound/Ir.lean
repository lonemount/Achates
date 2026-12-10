import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#at127()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "b" (.const .I "127") false), (.assign "l1" (.load (.local "b")) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "l1")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#atMinus128()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "b" (.const .I "-128") false), (.assign "l1" (.load (.local "b")) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "l1")) (.const .I "-1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#incInto(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.load (.local "b_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#incPost(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.load (.local "b_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "x")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#loopInc(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }], body := [(.assign "b" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "l3" (.load (.local "b")) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "l3")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#loopWrap(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "step", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "i", ty := .I }], body := [(.assign "b" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.load (.local "step")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#plusOneAssign(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#plusOneCast(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "r" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "r")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompoundKt#times2(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "imul" (.load (.local "b_1")) (.const .I "2"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e19525c4ff5df8a57762e79b7f860fec462795b45447d212fc87ff7756348d07"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitByteCompoundKt#at127()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#atMinus128()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#incInto(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#incPost(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#loopInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#loopWrap(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#plusOneAssign(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#plusOneCast(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompoundKt#times2(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
