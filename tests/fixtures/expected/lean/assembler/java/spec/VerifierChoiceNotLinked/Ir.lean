import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VcCallee50#sum(II)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.VerifierChoiceNotLinked#callsInto(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.VcCallee50#sum(II)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceNotLinked#named(Lspec/VcNamed50;)I", params := [{ name := "p0", ty := (.cls "spec.VcNamed50"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.VerifierChoiceNotLinked#take(Lspec/VcIfc50b;)I", params := [{ name := "p0", ty := (.cls "spec.VcIfc50b"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "spec.VcIfc50b", kind := "interface", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "spec.VcNamed50", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5d6cfd80faa4ad525bfe6b92188a31fb6bfb18ed14261cd94004b0b767dc2978"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.VerifierChoiceNotLinked#named(Lspec/VcNamed50;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
