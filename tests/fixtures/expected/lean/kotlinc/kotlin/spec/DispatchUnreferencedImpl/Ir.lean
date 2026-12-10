import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Sq2") }, { name := "s", ty := (.cls "spec.Sq2") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Sq2") false), (.call "spec.Sq2#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "s" (.load (.local "t1")) false), (.checkNonnull (.local "s")), (.assign "t2" (.call "spec.Sq2#area()I" [(.load (.local "s"))] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.DispatchUnreferencedImplKt#viaClass(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Sq") }, { name := "s", ty := (.cls "spec.Sq") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Sq") false), (.call "spec.Sq#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "s" (.load (.local "t1")) false), (.checkNonnull (.local "s")), (.assign "t2" (.call "spec.Sq#area()I" [(.load (.local "s"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.DispatchUnreferencedImplKt#viaIface(I)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "side", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sq" "side") (.load (.local "side"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq#area()I", params := [{ name := "this", ty := (.cls "spec.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Sq" "side")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Sq" "side")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq2#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Sq2"), nullable := false, unsigned := false, kind := .ordinary }, { name := "side", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sq2" "side") (.load (.local "side"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sq2#area()I", params := [{ name := "this", ty := (.cls "spec.Sq2"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Sq2" "side")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Sq2" "side")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "spec.Sq", kind := "final", super := "java.lang.Object", fields := [{ name := "side", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Sq2", kind := "final", super := "java.lang.Object", fields := [{ name := "side", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1bcc72685fe515cf16970e1f9a1e2a864d5cebc6efa6ae702fe4a2fd7c166327"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.DispatchUnreferencedImplKt#viaClass(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sq#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sq#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sq2#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sq2#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
