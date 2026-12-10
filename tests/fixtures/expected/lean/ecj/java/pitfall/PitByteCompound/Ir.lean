import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#at127()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.const .I "127") false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#atMinus128()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.const .I "-128") false), (.assign "b" (.conv "i2b" (.binop "isub" (.load (.local "b")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#incInto(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "b_1" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))) false), (.ret (some (.load (.local "b_1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#incPost(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "b_1" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "b_1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#loopInc(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "i", ty := .I }], body := [(.assign "b" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#loopWrap(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "step", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "i", ty := .I }], body := [(.assign "b" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.load (.local "step")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#plusOneAssign(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "b_1" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "b_1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#plusOneCast(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "b_1" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "b_1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitByteCompound#times2(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "b_1" (.conv "i2b" (.binop "imul" (.load (.local "b_1")) (.const .I "2"))) false), (.ret (some (.conv "toByte" (.load (.local "b_1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3fdbb69c048f5ccd9e045a94be0c416dcd735373eb205a019b7ca6aaf1230e21"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitByteCompound#at127()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#atMinus128()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#incInto(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#incPost(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#loopInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#loopWrap(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#plusOneAssign(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#plusOneCast(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitByteCompound#times2(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
