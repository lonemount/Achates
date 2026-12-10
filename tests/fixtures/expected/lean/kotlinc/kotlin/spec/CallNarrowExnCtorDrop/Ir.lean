import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDropKt#dropThenBool(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDropKt#dropThenBoth(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDropKt#dropThenByte(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallNarrowExnCtorDropKt#dropThenByteMsg(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.IllegalStateException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t1" (.call "spec.CallNarrowExnCtorDropKt#takeBool(Z)I" [(.load (.local "s0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowExnCtorDropKt#takeByte(B)I" [(.conv "i2b" (.load (.local "x")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDropKt#plainByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowExnCtorDropKt#takeByte(B)I" [(.conv "i2b" (.load (.local "x")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDropKt#takeBool(Z)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowExnCtorDropKt#takeByte(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.load (.local "b_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6177c2642e432b6e7c7a86b84decf6bf336fca47a5b6aab57d1a83328c084786"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDropKt#plainByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDropKt#takeBool(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowExnCtorDropKt#takeByte(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
