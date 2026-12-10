import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsMixed#afterLong(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "d", ty := .J }, { name := "e", ty := .I }], body := [(.assign "c" (.binop "iadd" (.load (.local "b")) (.const .I "1")) false), (.assign "d" (.binop "ladd" (.load (.local "a")) (.conv "i2l" (.load (.local "c")))) false), (.assign "e" (.binop "imul" (.load (.local "c")) (.const .I "3")) false), (.ret (some (.binop "ladd" (.load (.local "d")) (.conv "i2l" (.load (.local "e"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsMixed#beforeAndAfter(IJI)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .J }, { name := "u", ty := .I }], body := [(.assign "t" (.binop "ladd" (.load (.local "b")) (.conv "i2l" (.load (.local "a")))) false), (.assign "u" (.binop "iadd" (.conv "l2i" (.load (.local "t"))) (.load (.local "c"))) false), (.ret (some (.load (.local "u"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsMixed#mix(IJIJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "e", ty := .I }, { name := "f", ty := .J }], body := [(.assign "e" (.binop "iadd" (.load (.local "a")) (.load (.local "c"))) false), (.assign "f" (.binop "lmul" (.load (.local "b")) (.load (.local "d"))) false), (.ret (some (.binop "ladd" (.binop "lsub" (.binop "ladd" (.load (.local "f")) (.conv "i2l" (.load (.local "e")))) (.conv "i2l" (.load (.local "a")))) (.conv "i2l" (.load (.local "c"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsMixed#mixInt(IJIJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "e", ty := .I }, { name := "f", ty := .J }, { name := "g", ty := .I }], body := [(.assign "e" (.binop "ixor" (.load (.local "a")) (.load (.local "c"))) false), (.assign "f" (.binop "ladd" (.load (.local "b")) (.load (.local "d"))) false), (.assign "g" (.binop "iadd" (.conv "l2i" (.load (.local "f"))) (.load (.local "e"))) false), (.ret (some (.binop "isub" (.load (.local "g")) (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsMixed#widenMix(IIJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "sum", ty := .J }], body := [(.assign "sum" (.conv "i2l" (.load (.local "a"))) false), (.assign "sum" (.binop "ladd" (.load (.local "sum")) (.conv "i2l" (.load (.local "b")))) false), (.assign "sum" (.binop "ladd" (.load (.local "sum")) (.load (.local "c"))) false), (.ret (some (.load (.local "sum"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "74583ea1b8cb04ca460df00fdee26a53864a9524334d0f2c2015092e8d7538cd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsMixed#afterLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsMixed#beforeAndAfter(IJI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsMixed#mix(IJIJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsMixed#mixInt(IJIJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsMixed#widenMix(IIJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
