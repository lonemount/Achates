import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryResources#useResource(I)I" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Throwable#addSuppressed(Ljava/lang/Throwable;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupTryResources#useResourceLocal(I)I" [{ code := "EXCEPTION_HANDLER", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Throwable#addSuppressed(Ljava/lang/Throwable;)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupTryResources$Res#<init>()V", params := [{ name := "this", ty := (.cls "spec.UnsupTryResources$Res"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupTryResources$Res#close()V", params := [{ name := "this", ty := (.cls "spec.UnsupTryResources$Res"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "spec.UnsupTryResources$Res", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "673f564ea0f8f1c67b4c049dbd05c73e54d218dd0ca425779968ad3b393a40bb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.UnsupTryResources$Res#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UnsupTryResources$Res#close()V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
