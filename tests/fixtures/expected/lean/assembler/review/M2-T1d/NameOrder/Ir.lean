import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NameOrder#flushOrder(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0_1", ty := .I }, { name := "s0", ty := .J }], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "s0_1" (.const .I "1") false), (.ret (some (.binop "iadd" (.load (.local "s0_1")) (.load (.local "p0")))))] []), (.assign "s0" (.const .J "1") false), (.ret (some (.conv "l2i" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NameOrder#twoPositions(IJ)J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }, { name := "s0_1", ty := .I }, { name := "s1", ty := .J }], body := [(.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.assign "s0" (.load (.local "p1")) false), (.ret (some (.load (.local "s0"))))] []), (.assign "s0_1" (.load (.local "p0")) false), (.assign "s1" (.load (.local "p1")) false), (.ret (some (.conv "i2l" (.binop "iadd" (.load (.local "s0_1")) (.conv "l2i" (.load (.local "s1")))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1cee8db72ea0824f081cd32815a2ece2d5563f5593e03818948a40b0b2bbc8bf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NameOrder#flushOrder(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NameOrder#twoPositions(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
