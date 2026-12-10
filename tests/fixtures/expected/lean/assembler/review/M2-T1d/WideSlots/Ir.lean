import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.WideSlots#f(IJ)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l300", ty := .I }, { name := "l301", ty := .J }], body := [(.assign "l300" (.load (.local "p0")) false), (.assign "l301" (.load (.local "p1")) false), (.assign "l300" (.binop "iadd" (.load (.local "l300")) (.const .I "-30000")) false), (.ite (.cmp "icmple" (.load (.local "l300")) (.const .I "0")) [(.ret (some (.binop "iadd" (.unop "ineg" (.load (.local "l300"))) (.conv "l2i" (.load (.local "l301"))))))] []), (.ret (some (.load (.local "l300"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1ee960674fb9611cdcabd3f8e87b2524068e227ded8c833e8e448262aed34c44"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.WideSlots#f(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
