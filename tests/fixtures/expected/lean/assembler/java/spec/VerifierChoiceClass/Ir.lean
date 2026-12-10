import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcClass49#clamp(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcClass49#sum(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcClass51#clamp(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcClass51#sum(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcObj49#<init>()V", params := [{ name := "this", ty := (.cls "spec.VcObj49"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcObj50#<init>()V" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcObj51#<init>()V", params := [{ name := "this", ty := (.cls "spec.VcObj51"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceClass#clamp(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceClass#sum(II)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "spec.VcObj49", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "spec.VcObj51", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "dd457722bdc6e5d1aa7a80ad5a5b712146c3d8ea1ec1bba7eb33870ea02b6580"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.VcClass49#clamp(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcClass49#sum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcClass51#clamp(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcClass51#sum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcObj49#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcObj51#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
