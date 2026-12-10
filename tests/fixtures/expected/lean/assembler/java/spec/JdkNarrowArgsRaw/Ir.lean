import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillB200([B)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([BB)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillBConst([B)V", params := [{ name := "p0", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "p0")), (.const .I "100")] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillBFromShort([BS)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([BB)V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillBInt([BI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([BB)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillBMask7([BI)V", params := [{ name := "p0", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "p0")), (.binop "iand" (.load (.local "p1")) (.const .I "127"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillBMinus129([B)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([BB)V") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillBParam([BB)V", params := [{ name := "p0", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p1_1", ty := .I }], body := [(.assign "p1_1" (.conv "ofByte" (.load (.local "p1"))) false), (.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "p0")), (.load (.local "p1_1"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillCFromByte([CB)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([CC)V") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillCInt([CI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([CC)V") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillCMaskFFFF([CI)V", params := [{ name := "p0", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "p0")), (.binop "iand" (.load (.local "p1")) (.const .I "65535"))] none), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillCMinusOne([C)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([CC)V") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillCParam([CC)V", params := [{ name := "p0", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p1_1", ty := .I }], body := [(.assign "p1_1" (.conv "ofChar" (.load (.local "p1"))) false), (.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "p0")), (.load (.local "p1_1"))] none), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillSFromByte([SB)V", params := [{ name := "p0", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p1_1", ty := .I }], body := [(.assign "p1_1" (.conv "ofByte" (.load (.local "p1"))) false), (.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "p0")), (.load (.local "p1_1"))] none), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillSFromChar([SC)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([SS)V") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillSInt([SI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([SS)V") }])

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillSParam([SS)V", params := [{ name := "p0", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p1_1", ty := .I }], body := [(.assign "p1_1" (.conv "ofShort" (.load (.local "p1"))) false), (.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "p0")), (.load (.local "p1_1"))] none), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillZFromByte([ZB)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([ZZ)V") }])

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillZInt([ZI)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([ZZ)V") }])

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillZMask1([ZI)V", params := [{ name := "p0", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "p0")), (.binop "iand" (.load (.local "p1")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgsRaw#fillZParam([ZZ)V", params := [{ name := "p0", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p1_1", ty := .I }], body := [(.assign "p1_1" (.conv "ofBool" (.load (.local "p1"))) false), (.checkNonnull (.local "p0")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "p0")), (.load (.local "p1_1"))] none), (.ret none)], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkNarrowArgsRaw#fillZTwo([Z)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([ZZ)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5a530555c398307fb292727f04ac539ddd4fb9a0ce0463a0a31887a4ff2379b6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkNarrowArgsRaw#fillBConst([B)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillBMask7([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillBParam([BB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillCMaskFFFF([CI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillCParam([CC)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillSFromByte([SB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillSParam([SS)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillZMask1([ZI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgsRaw#fillZParam([ZZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
