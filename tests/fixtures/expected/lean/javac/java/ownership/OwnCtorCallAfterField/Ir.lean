import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorCallAfterField#<init>()V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorCallAfterField"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorCallAfterField" "w") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.assign "t2" (.call "ownership.OwnCtorCallAfterField#size()I" [(.load (.local "this"))] (some "exact"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorCallAfterField" "n") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorCallAfterField#size()I", params := [{ name := "this", ty := (.cls "ownership.OwnCtorCallAfterField"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "4")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnCtorCallAfterField", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "ceb3df0c935915328c8128fe660bfc011fa5f474d03087c3cd41f6002a79009e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCtorCallAfterField#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCtorCallAfterField#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
