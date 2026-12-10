import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDrop#dropThenBool(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDrop#dropThenBoth(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDrop#dropThenByte(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDrop#dropThenByteMsg(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDrop#modeledDropThenBool(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t1" (.call "spec.CallNarrowExnCtorDrop#takeBool(Z)I" [(.load (.local "s0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDrop#modeledDropThenByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowExnCtorDrop#takeByte(B)I" [(.conv "i2b" (.load (.local "x")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDrop#plainByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowExnCtorDrop#takeByte(B)I" [(.conv "i2b" (.load (.local "x")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDrop#takeBool(Z)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDrop#takeByte(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.load (.local "b_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0492bb4c9e96637cb9c63e3708d65955ac14e66147ec74573e7a2a92de6b7560"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallNarrowExnCtorDrop#modeledDropThenBool(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDrop#modeledDropThenByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDrop#plainByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDrop#takeBool(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDrop#takeByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
