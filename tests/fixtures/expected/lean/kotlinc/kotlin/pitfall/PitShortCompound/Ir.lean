import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#at32767()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "s" (.const .I "32767") false), (.assign "l1" (.load (.local "s")) false), (.assign "s" (.conv "i2s" (.binop "iadd" (.load (.local "l1")) (.const .I "1"))) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#atMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "s" (.const .I "-32768") false), (.assign "l1" (.load (.local "s")) false), (.assign "s" (.conv "i2s" (.binop "iadd" (.load (.local "l1")) (.const .I "-1"))) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#incPost(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "x" (.load (.local "s_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2s" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "x")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#loopInc(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "l3" (.load (.local "s")) false), (.assign "s" (.conv "i2s" (.binop "iadd" (.load (.local "l3")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#loopWrap(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "step", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.conv "i2s" (.binop "iadd" (.load (.local "s")) (.load (.local "step")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#plusOneAssign(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.ret (some (.conv "toShort" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#plusOneCast(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "r" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "r")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShortCompoundKt#times2(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.ret (some (.conv "toShort" (.conv "i2s" (.binop "imul" (.load (.local "s_1")) (.const .I "2"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3cc46aae42276c0f003e41639b336dde774eeb6456847f11a460f6781a568b9b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitShortCompoundKt#at32767()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#atMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#incPost(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#loopInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#loopWrap(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#plusOneAssign(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#plusOneCast(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShortCompoundKt#times2(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
