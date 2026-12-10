import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IincBeforeStore#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.load (.local "p0")) false), (.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IincBeforeStore#reusedSlot(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .J }, { name := "l1_1", ty := .I }], body := [(.assign "l1" (.const .J "0") false), (.assign "l1_1" (.load (.local "p0")) false), (.ret (some (.load (.local "l1_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e118c1d80daca76f508884544bb15d19b3a10bcfe4882aff8237e8912beac11a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.IincBeforeStore#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IincBeforeStore#reusedSlot(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
