import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcOkGrand51#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcOkIfc49#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcOkIfc51#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcOkMid51#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcOkSuper49#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VcOkSuper51#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcViaGrand#f(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcViaIfc#f(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcViaMid#f(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcViaSuperIfc#f(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceSupertype#viaSuper(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "39ec60d5cabf75ffceebf8c81edbab8e4baba7810326e5554dd47187cad00c2b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.VcOkGrand51#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcOkIfc49#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcOkIfc51#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcOkMid51#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcOkSuper49#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.VcOkSuper51#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
