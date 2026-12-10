import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#and(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#andFalse(Z)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "a_1")) (.const .I "0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#andTrue(Z)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "a_1")) (.const .I "1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#compound(ZZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "r" (.load (.local "a_1")) false), (.assign "r" (.binop "iand" (.load (.local "r")) (.load (.local "b_1"))) false), (.assign "r" (.binop "ior" (.load (.local "r")) (.load (.local "c_1"))) false), (.assign "r" (.binop "ixor" (.load (.local "r")) (.load (.local "a_1"))) false), (.ret (some (.conv "toBool" (.load (.local "r")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#majority(ZZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.binop "ior" (.binop "iand" (.load (.local "a_1")) (.load (.local "b_1"))) (.binop "iand" (.load (.local "a_1")) (.load (.local "c_1")))) (.binop "iand" (.load (.local "b_1")) (.load (.local "c_1")))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#nand(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.binop "iand" (.load (.local "a_1")) (.load (.local "b_1"))) (.const .I "1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#nor(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.binop "ior" (.load (.local "a_1")) (.load (.local "b_1"))) (.const .I "1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#not(Z)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.load (.local "a_1")) (.const .I "1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#or(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#orFalse(Z)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "a_1")) (.const .I "0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#orTrue(Z)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "a_1")) (.const .I "1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#three(ZZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.binop "ior" (.load (.local "a_1")) (.load (.local "b_1"))) (.binop "ixor" (.load (.local "c_1")) (.const .I "1"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#xnor(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.binop "ixor" (.load (.local "a_1")) (.load (.local "b_1"))) (.const .I "1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolLogicKt#xor(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3a8608febb003ed8ec67c056b81e403104923cfbe434799b1f9b976a925ae93c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.BoolLogicKt#and(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#andFalse(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#andTrue(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#compound(ZZZ)Z", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#majority(ZZZ)Z", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#nand(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#nor(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#not(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#or(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#orFalse(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#orTrue(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#three(ZZZ)Z", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#xnor(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolLogicKt#xor(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
