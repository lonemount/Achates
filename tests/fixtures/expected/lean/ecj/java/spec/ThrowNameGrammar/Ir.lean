import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammar#conditional(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "spec.$Dollar_Err")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammar#dollar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.$Dollar_Err")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammar#nested(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.ThrowNameGrammar$In")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammar#underscore(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec._Under")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammar#unicode(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Überlauf;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Überlauf#<init>()V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammar#unicodeGuard(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Fehlér;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Fehlér#<init>()V") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammar#unicodeMessage(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Überlauf;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Überlauf#<init>(Ljava/lang/String;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "spec.$Dollar_Err", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "spec.ThrowNameGrammar$In", kind := "final", super := "java.lang.IllegalStateException", fields := [], «sealed» := none }, { name := "spec._Under", kind := "final", super := "java.lang.IllegalArgumentException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8cfb266de933da533cbff11095638cf353e2b2a2f7c74d2180f9209ed388c829"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowNameGrammar#conditional(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammar#dollar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammar#nested(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammar#underscore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
