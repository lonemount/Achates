import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStoreFieldFromField#takeW(Lownership/OwnStoreFieldFromField;)V", params := [{ name := "this", ty := (.cls "ownership.OwnStoreFieldFromField"), nullable := false, unsigned := false, kind := .ordinary }, { name := "other", ty := (.cls "ownership.OwnStoreFieldFromField"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "other")), (.checkNonnull (.local "other")), (.assign "t1" (.load (.field (.local "other") "ownership.OwnStoreFieldFromField" "w")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnStoreFieldFromField" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStoreFieldFromFieldKt#copyW(Lownership/Box;Lownership/Box;)V", params := [{ name := "a", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "ownership.Box" "w")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "ownership.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.OwnStoreFieldFromField", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "f019289df1f06b330a78c45a1c4e0b9f81c49be7518e4a9dbe463c6d3c68fc0d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
