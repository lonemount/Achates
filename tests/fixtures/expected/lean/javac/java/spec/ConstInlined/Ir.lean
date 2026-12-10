import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#addBig(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "1099511627776"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#addK(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "40000"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#andYes(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "b_1")) (.const .I "1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#big()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "1099511627776")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#both()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.const .I "0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#derived()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "79993")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#derivedL()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "1099511667776")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#k()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "40000")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#neg()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-7")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#no()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.const .I "0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#orNo(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "b_1")) (.const .I "0")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#widenK(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "x"))) (.const .J "40000"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstInlined#yes()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2b154a61d02fa8430e2b1acc24e11457c25d029cf56ffbac973dbfcb0099a86c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstInlined#addBig(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#addK(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#andYes(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#big()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#both()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#derived()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#derivedL()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#k()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#neg()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#no()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#orNo(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#widenK(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstInlined#yes()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
