import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsSlotReuse#reuse(IJ)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "r", ty := .J }, { name := "u", ty := .J }], body := [(.assign "t" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "r" (.conv "i2l" (.load (.local "t"))) false), (.assign "u" (.binop "lmul" (.load (.local "y")) (.const .J "2")) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.load (.local "u"))) false), (.assign "t" (.binop "ixor" (.load (.local "x")) (.const .I "7")) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.conv "i2l" (.load (.local "t")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsSlotReuse#reuseBack(JI)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .J }, { name := "r", ty := .I }, { name := "u", ty := .I }], body := [(.assign "t" (.binop "lmul" (.load (.local "x")) (.const .J "3")) false), (.assign "r" (.conv "l2i" (.load (.local "t"))) false), (.assign "u" (.binop "iadd" (.load (.local "y")) (.load (.local "r"))) false), (.assign "r" (.binop "imul" (.load (.local "u")) (.const .I "2")) false), (.assign "t" (.binop "lsub" (.load (.local "x")) (.conv "i2l" (.load (.local "y")))) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.conv "l2i" (.load (.local "t")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsSlotReuse#reuseThree(II)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }, { name := "p", ty := .I }, { name := "q", ty := .J }], body := [(.assign "r" (.const .J "0") false), (.assign "p" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.conv "i2l" (.load (.local "p")))) false), (.assign "q" (.binop "lmul" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b")))) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.load (.local "q"))) false), (.assign "p" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.conv "i2l" (.load (.local "p")))) false), (.assign "q" (.binop "lshl" (.conv "i2l" (.load (.local "a"))) (.const .I "33")) false), (.assign "r" (.binop "lxor" (.load (.local "r")) (.load (.local "q"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "656ecf46af9650f29115c858446fd7d41bc4b91e9b030bcacf76b51f3cfa4f09"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsSlotReuse#reuse(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsSlotReuse#reuseBack(JI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsSlotReuse#reuseThree(II)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
