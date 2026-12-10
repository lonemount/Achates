import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnwritableOverrider#viaClass(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.UoSq") }, { name := "l1", ty := (.cls "spec.UoSq") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.UoSq") false), (.call "spec.UoSq#<init>(I)V" [(.load (.local "t1")), (.load (.local "p0"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.call "spec.UoSq#area()I" [(.load (.local "l1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableOverrider#viaIface(I)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnwritableOverrider#viaOther(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.UoSq2") }, { name := "l1", ty := (.cls "spec.UoSq2") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.UoSq2") false), (.call "spec.UoSq2#<init>(I)V" [(.load (.local "t1")), (.load (.local "p0"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.call "spec.UoSq2#area()I" [(.load (.local "l1"))] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableOverrider#viaSuperIface(I)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UoSq#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.UoSq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UoSq" "s") (.load (.local "p0"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UoSq#area()I", params := [{ name := "this", ty := (.cls "spec.UoSq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.UoSq" "s")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UoSq2#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.UoSq2"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UoSq2" "s") (.load (.local "p0"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UoSq2#area()I", params := [{ name := "this", ty := (.cls "spec.UoSq2"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.UoSq2" "s")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UoSq3#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.UoSq3"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UoSq3" "s") (.load (.local "p0"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "spec.UoSq", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.UoSq2", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.UoSq3", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "bf971a79abe03b92ed53efe6c3b8ec9a4bfbc37364f6965c39072bbb1cb10b4f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesUnwritableOverrider#viaClass(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesUnwritableOverrider#viaOther(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.UoSq#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UoSq#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UoSq2#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UoSq2#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UoSq3#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
