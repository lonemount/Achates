import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarKt#conditional(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "spec.$Dollar_Err")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarKt#dollar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.$Dollar_Err")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarKt#nested(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.Holder$In")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarKt#underscore(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec._Under")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarKt#unicode(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Überlauf;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Überlauf#<init>()V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarKt#unicodeGuard(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Fehlér;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Fehlér#<init>()V") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarKt#unicodeMessage(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Überlauf;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Überlauf#<init>(Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "spec.$Dollar_Err", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "spec.Holder$In", kind := "final", super := "java.lang.IllegalStateException", fields := [], «sealed» := none }, { name := "spec._Under", kind := "final", super := "java.lang.IllegalArgumentException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3165002efbb463db7748ce2d7165ac907cb1bad386fe3425af7ce68b8be71117"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowNameGrammarKt#conditional(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammarKt#dollar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammarKt#nested(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammarKt#underscore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
