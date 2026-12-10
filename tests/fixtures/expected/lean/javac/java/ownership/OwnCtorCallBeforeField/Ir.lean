import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorCallBeforeField#<init>()V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorCallBeforeField"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "ownership.OwnCtorCallBeforeField#size()I" [(.load (.local "this"))] (some "exact"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorCallBeforeField" "n") (.load (.local "t1"))), (.checkNewsize (.const .I "4")), (.assign "t2" (.newarray (.arr .I) (.const .I "4")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorCallBeforeField" "w") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorCallBeforeField#size()I", params := [{ name := "this", ty := (.cls "ownership.OwnCtorCallBeforeField"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "4")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnCtorCallBeforeField", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "600f5e06684f4101e9bb2448f76b9d23d47f928fdd494f65ca0be64ca54b4e4c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCtorCallBeforeField#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
