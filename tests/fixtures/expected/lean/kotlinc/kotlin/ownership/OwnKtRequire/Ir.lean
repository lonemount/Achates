import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtRequireKt#checkIt(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.ret (some (.load (.local "n"))))] []), (.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtRequireKt#fail(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Object#toString()Ljava/lang/String;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtRequireKt#guard(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "n")) (.const .I "1"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtRequireKt#need(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Object#toString()Ljava/lang/String;") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtRequireKt#needMsg(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Object#toString()Ljava/lang/String;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cf0e37509ef4788c39443cf519940e38bbe1258edd0da678d9236293e7e22a1b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtRequireKt#checkIt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtRequireKt#guard(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
