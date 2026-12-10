import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Bools#constTrue()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Bools#flip(Z)Z", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.assign "p_1" (.binop "ixor" (.load (.local "p_1")) (.const .I "1")) false), (.ret (some (.conv "toBool" (.load (.local "p_1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Bools#mix(ZZ)Z", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }, { name := "q_1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.assign "q_1" (.conv "ofBool" (.load (.local "q"))) false), (.assign "r" (.binop "ixor" (.load (.local "p_1")) (.load (.local "q_1"))) false), (.assign "r" (.binop "ior" (.load (.local "r")) (.load (.local "p_1"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "r")) (.load (.local "q_1"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Bools#unused(ZI)I", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6e6bfe46e9b96552fde72a905ee5db56eea9d176cc55d2afdedb865af8e2b1e7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Bools#constTrue()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Bools#flip(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Bools#mix(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Bools#unused(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
