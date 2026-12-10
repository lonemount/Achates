import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#bz(ZI)Z", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p_1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "p_2", ty := .I }], body := [(.assign "p_2" (.conv "ofBool" (.load (.local "p"))) false), (.ret (some (.conv "toBool" (.load (.local "p_2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#clash(II)I", params := [{ name := "t1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p_1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1_1", ty := .I }], body := [(.assign "t1_1" (.load (.local "t1")) false), (.assign "t1" (.binop "iadd" (.load (.local "t1")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1_1")) (.load (.local "p_1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#sup(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_", ty := .I }, { name := "__1", ty := .I }], body := [(.assign "_" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "__1" (.binop "imul" (.load (.local "_")) (.const .I "2")) false), (.ret (some (.load (.local "__1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "be3f5b57fc4f6a3ac79fc3fdec79f8ede8708d7b26189838691e985dd91670ba"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Names#bz(ZI)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Names#clash(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Names#sup(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
