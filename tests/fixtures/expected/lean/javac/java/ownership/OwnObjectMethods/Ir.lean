import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Fixed#hashCode()I", params := [{ name := "this", ty := (.cls "ownership.Fixed"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "7")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Keyed#hashCode()I", params := [{ name := "this", ty := (.cls "ownership.Keyed"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Keyed" "a")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Keyed" "b")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "31")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnObjectMethods#fixedHash(Lownership/Fixed;)I", params := [{ name := "f", ty := (.cls "ownership.Fixed"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.call "ownership.Fixed#hashCode()I" [(.load (.local "f"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnObjectMethods#keyHash(Lownership/Keyed;)I", params := [{ name := "k", ty := (.cls "ownership.Keyed"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "k")), (.assign "t1" (.call "ownership.Keyed#hashCode()I" [(.load (.local "k"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.Fixed", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "ownership.Keyed", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "75a0f17b86f4b95f18d6bd30f9e74ef1aded24c8f787100ae6ff80806b4351db"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
