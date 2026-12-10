import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passAdd(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeByte(B)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passBoolMask(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgRange#takeBool(Z)I" [(.binop "iand" (.load (.local "p0")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passBoolParam(Z)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.assign "t1" (.call "spec.CallNarrowArgRange#takeBool(Z)I" [(.load (.local "p0_1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passByteToChar(B)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeChar(C)I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passByteToShort(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.assign "t1" (.call "spec.CallNarrowArgRange#takeShort(S)I" [(.load (.local "p0_1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passChar(C)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeShort(S)I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passConstByte()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgRange#takeByte(B)I" [(.const .I "100")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passInt(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeByte(B)I") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passIntBool(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeBool(Z)I") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passMask255(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeByte(B)I") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passMask7(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgRange#takeByte(B)I" [(.binop "iand" (.load (.local "p0")) (.const .I "127"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passMaskChar(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgRange#takeChar(C)I" [(.binop "iand" (.load (.local "p0")) (.const .I "65535"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passMaskFFFF(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeShort(S)I") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passOr(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgRange#takeByte(B)I" [(.binop "ior" (.binop "iand" (.load (.local "p0")) (.const .I "127")) (.binop "iand" (.load (.local "p1")) (.const .I "63")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#passParamByte(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.assign "t1" (.call "spec.CallNarrowArgRange#takeByte(B)I" [(.load (.local "p0_1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowArgRange#passShort(S)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowArgRange#takeByte(B)I") }])

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#takeBool(Z)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#takeByte(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#takeChar(C)I", params := [{ name := "p0", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofChar" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgRange#takeShort(S)I", params := [{ name := "p0", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofShort" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1f422b0b221210b44a71ec0181456fbd36a6a4e9014a809e947c84287a5ac484"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallNarrowArgRange#passBoolMask(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passBoolParam(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passByteToShort(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passConstByte()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passMask7(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passMaskChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passOr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#passParamByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#takeBool(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#takeByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#takeChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgRange#takeShort(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
