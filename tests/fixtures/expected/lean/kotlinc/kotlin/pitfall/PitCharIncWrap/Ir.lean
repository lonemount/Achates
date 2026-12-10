import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#dec(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "x" (.load (.local "c_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2c" (.binop "iadd" (.load (.local "l2")) (.const .I "-1"))) false), (.ret (some (.conv "toChar" (.load (.local "x")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#decZero()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "l1" (.load (.local "c")) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "l1")) (.const .I "-1"))) false), (.ret (some (.conv "toChar" (.load (.local "c")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#inc(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "x" (.load (.local "c_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2c" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "x")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#incAsInt(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "x" (.load (.local "c_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2c" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#incMax()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "c" (.const .I "65535") false), (.assign "l1" (.load (.local "c")) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "l1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#loopDown(CI)I", params := [{ name := "start", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "start_1", ty := .I }, { name := "c", ty := .I }, { name := "i", ty := .I }, { name := "l4", ty := .I }], body := [(.assign "start_1" (.conv "ofChar" (.load (.local "start"))) false), (.assign "c" (.load (.local "start_1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "l4" (.load (.local "c")) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "l4")) (.const .I "-1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#loopWrap(CI)I", params := [{ name := "start", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "start_1", ty := .I }, { name := "c", ty := .I }, { name := "i", ty := .I }, { name := "l4", ty := .I }], body := [(.assign "start_1" (.conv "ofChar" (.load (.local "start"))) false), (.assign "c" (.load (.local "start_1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "l4" (.load (.local "c")) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "l4")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#postIncValue(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "x" (.load (.local "c_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2c" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "l2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrapKt#preIncValue(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "x", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "x" (.load (.local "c_1")) false), (.assign "x" (.conv "i2c" (.binop "iadd" (.load (.local "x")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "x")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f11d2075541b7376ca9392e5fc694f604bfbbf562891e7a299d274664d5a6075"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitCharIncWrapKt#dec(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#decZero()C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#inc(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#incAsInt(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#incMax()C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#loopDown(CI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#loopWrap(CI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#postIncValue(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrapKt#preIncValue(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
