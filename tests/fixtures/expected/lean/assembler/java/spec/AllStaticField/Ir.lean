import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.AllStaticField#read(Lspec/AllStaticFieldT;)I", params := [{ name := "p0", ty := (.cls "spec.AllStaticFieldT"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.AllStaticFieldT" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.AllStaticFieldT#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.AllStaticFieldT"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.AllStaticFieldT" "v") (.load (.local "p0"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "spec.AllStaticFieldT", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "f2cc1e7f996a2084615c96b6011ab460af7d14fd700be84b7251c2a4dea97db0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.AllStaticField#read(Lspec/AllStaticFieldT;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.AllStaticFieldT#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
