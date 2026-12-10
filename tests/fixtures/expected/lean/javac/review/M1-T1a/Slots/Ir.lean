import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Slots#same(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "y" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "a" (.load (.local "y")) false), (.assign "y" (.binop "imul" (.load (.local "a")) (.const .I "2")) false), (.assign "a" (.load (.local "y")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Slots#slots(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "z", ty := .J }], body := [(.assign "y" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "a" (.load (.local "y")) false), (.assign "z" (.conv "i2l" (.load (.local "a"))) false), (.assign "a" (.conv "l2i" (.load (.local "z"))) false), (.assign "y" (.binop "imul" (.load (.local "a")) (.const .I "2")) false), (.assign "a" (.load (.local "y")) false), (.ret (some (.conv "i2l" (.load (.local "a")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a4c2fac380e084781bde3ca1966253ec1a8d4b95e9df2a02211fbd847705c701"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Slots#same(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Slots#slots(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
