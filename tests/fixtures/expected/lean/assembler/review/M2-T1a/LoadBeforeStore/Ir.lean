import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoadBeforeStore#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.binop "imul" (.load (.local "p0")) (.const .I "2")) false), (.ret (some (.binop "iadd" (.load (.local "l1")) (.load (.local "p0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f7c438cf585193a22a2cfa7f56b3f343d4f8eb100fb37cc2041435098abde72a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.LoadBeforeStore#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
