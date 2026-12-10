import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#dec(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "isub" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#decZero()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "c" (.conv "i2c" (.binop "isub" (.load (.local "c")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#inc(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#incAsInt(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.load (.local "c_1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#incMax()C", params := [], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "65535") false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "c")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#loopDown(CI)I", params := [{ name := "start", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "start_1", ty := .I }, { name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "start_1" (.conv "ofChar" (.load (.local "start"))) false), (.assign "c" (.load (.local "start_1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "c" (.conv "i2c" (.binop "isub" (.load (.local "c")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#loopWrap(CI)I", params := [{ name := "start", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "start_1", ty := .I }, { name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "start_1" (.conv "ofChar" (.load (.local "start"))) false), (.assign "c" (.load (.local "start_1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "c")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#postIncValue(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.load (.local "c_1")) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCharIncWrap#preIncValue(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "50101d064b6a7b68057415d6f5236cbb7ffb4bdc75651e863f398b09fb25eb62"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitCharIncWrap#dec(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#decZero()C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#inc(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#incAsInt(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#incMax()C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#loopDown(CI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#loopWrap(CI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#postIncValue(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCharIncWrap#preIncValue(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
