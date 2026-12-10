import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#constFalse()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.const .I "0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#constTrue()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#id(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.load (.local "b_1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#ignoreBool(ZI)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#ignoreBoolL(JZ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#overwrite(ZZ)Z", params := [{ name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }, { name := "q_1", ty := .I }, { name := "a", ty := .I }, { name := "b", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.assign "q_1" (.conv "ofBool" (.load (.local "q"))) false), (.assign "a" (.load (.local "p_1")) false), (.assign "b" (.load (.local "q_1")) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.const .I "1") false), (.ret (some (.conv "toBool" (.load (.local "a")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#pick(IZJ)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.load (.local "b_1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#second(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.load (.local "b_1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolParamReturnKt#viaLocal(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "c", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c" (.load (.local "b_1")) false), (.ret (some (.conv "toBool" (.load (.local "c")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "dfcb59cf68eca26097ab52fd613f341a3197074d83d546147d3acc078a1db9de"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.BoolParamReturnKt#constFalse()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#constTrue()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#id(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#ignoreBool(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#ignoreBoolL(JZ)J", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#overwrite(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#pick(IZJ)Z", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#second(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolParamReturnKt#viaLocal(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
