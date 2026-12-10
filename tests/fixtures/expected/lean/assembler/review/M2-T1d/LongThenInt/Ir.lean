import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LongThenInt#f(JI)I", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [(.assign "s0_1" (.binop "iadd" (.conv "l2i" (.load (.local "s0"))) (.const .I "1")) false)] [(.assign "s0_1" (.conv "l2i" (.load (.local "s0"))) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7216c7e1974c623f038341ac73342f85be7c7fa685de89df9e2a8b398cd0ab00"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.LongThenInt#f(JI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
