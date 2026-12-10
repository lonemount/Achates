import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceField#read49(Lspec/VcFld49;)I", params := [{ name := "p0", ty := (.cls "spec.VcFld49"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.VcFld49" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceField#read50(Lspec/VcFld50;)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceField#read51(Lspec/VcFld51;)I", params := [{ name := "p0", ty := (.cls "spec.VcFld51"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.VcFld51" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceField#readSub(Lspec/VcFldSub;)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceField#write49(Lspec/VcFld49;I)V", params := [{ name := "p0", ty := (.cls "spec.VcFld49"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.VcFld49" "x") (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceField#write50(Lspec/VcFld50;I)V" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceField#write51(Lspec/VcFld51;I)V", params := [{ name := "p0", ty := (.cls "spec.VcFld51"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.VcFld51" "x") (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceField#writeSub(Lspec/VcFldSub;I)V" [{ code := "VERIFIER_CHOICE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.VcFld49", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.VcFld51", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1ef2fd31d2db67df7f8751ba6807d3e67e19dcaa17e9ef5677c3465e8918a235"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.VerifierChoiceField#read49(Lspec/VcFld49;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceField#read51(Lspec/VcFld51;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceField#write49(Lspec/VcFld49;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceField#write51(Lspec/VcFld51;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
