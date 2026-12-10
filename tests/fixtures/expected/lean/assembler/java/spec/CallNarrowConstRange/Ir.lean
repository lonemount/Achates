import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passBool2()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeBool(Z)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passBoolMinInt()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeBool(Z)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passBoolMinus1()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeBool(Z)I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passBoolOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeBool(Z)I" [(.const .I "1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passBoolZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeBool(Z)I" [(.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passByte128()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeByte(B)I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passByte255()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeByte(B)I") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passByteMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeByte(B)I" [(.const .I "127")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passByteMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeByte(B)I" [(.const .I "-128")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passByteMinus129()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeByte(B)I") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passChar65536()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeChar(C)I") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passCharMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeChar(C)I" [(.const .I "65535")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passCharMinus1()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeChar(C)I") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passCharZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeChar(C)I" [(.const .I "0")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passShort32768()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeShort(S)I") }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passShort65535()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeShort(S)I") }])

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passShortMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeShort(S)I" [(.const .I "32767")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#passShortMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowConstRange#takeShort(S)I" [(.const .I "-32768")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowConstRange#passShortMinus32769()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowConstRange#takeShort(S)I") }])

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#takeBool(Z)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#takeByte(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#takeChar(C)I", params := [{ name := "p0", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofChar" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowConstRange#takeShort(S)I", params := [{ name := "p0", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofShort" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7da37d37d42ea61a88074a7a2134ae52b2e63f3e4ce7ac2ee66b2e49631486a8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallNarrowConstRange#passBoolOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passBoolZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passByteMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passByteMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passCharMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passCharZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passShortMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#passShortMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#takeBool(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#takeByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#takeChar(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowConstRange#takeShort(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
