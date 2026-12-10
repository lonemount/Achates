import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcNew49#<init>()V", params := [{ name := "this", ty := (.cls "spec.VcNew49"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcNew50#<init>()V" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcNew51#<init>()V", params := [{ name := "this", ty := (.cls "spec.VcNew51"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceNew#allocCtor(I)I" [{ code := "VERIFIER_CHOICE", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.VcNew50#<init>()V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceNew#allocCtor49(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.VcNew49") }], body := [(.assign "t1" (.new "spec.VcNew49") false), (.call "spec.VcNew49#<init>()V" [(.load (.local "t1"))] (some "exact")), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceNew#allocCtor51(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.VcNew51") }], body := [(.assign "t1" (.new "spec.VcNew51") false), (.call "spec.VcNew51#<init>()V" [(.load (.local "t1"))] (some "exact")), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceNew#allocPop(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceNew#allocSub(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.VcNew49", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "spec.VcNew51", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "f9864b409463471fda0d87d6a3179fc1852ef3d4c455f311240d70776239a32c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.VcNew49#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcNew51#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceNew#allocCtor49(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VerifierChoiceNew#allocCtor51(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
