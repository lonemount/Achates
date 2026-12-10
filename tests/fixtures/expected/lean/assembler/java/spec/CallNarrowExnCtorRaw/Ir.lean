import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorRaw#dropThenInRange(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorRaw#dropThenRaw(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowExnCtorRaw#takeByte(B)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorRaw#modeledDropThenInRange(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowExnCtorRaw#takeByte(B)I" [(.const .I "100")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorRaw#modeledDropThenRaw(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowExnCtorRaw#takeByte(B)I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorRaw#rawThenDrop(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallNarrowExnCtorRaw#takeByte(B)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorRaw#takeByte(B)I", params := [{ name := "p0", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofByte" (.load (.local "p0"))) false), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d5892d1737773a85d027ac807b018d85657bdbfc40ace9a9acb11c3b6fcae641"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallNarrowExnCtorRaw#modeledDropThenInRange(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorRaw#takeByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
