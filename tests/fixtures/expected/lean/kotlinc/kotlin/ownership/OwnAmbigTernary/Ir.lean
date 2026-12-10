import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnAmbigTernary#pickThis(Lownership/Box;Z)V", params := [{ name := "this", ty := (.cls "ownership.OwnAmbigTernary"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.checkNonnull (.local "o")), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.checkNonnull (.local "o")), (.assign "t2" (.load (.field (.local "o") "ownership.Box" "w")) false), (.assign "s0" (.load (.local "t2")) false)] [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnAmbigTernary" "w")) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnAmbigTernaryKt#pick(Lownership/Box;Lownership/Box;Z)V", params := [{ name := "a", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "ownership.Box" "w")) false), (.assign "s0" (.load (.local "t2")) false)] [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "ownership.Box" "w")) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnAmbigTernaryKt#pickBox(Lownership/Box;Lownership/Box;Z)V", params := [{ name := "a", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.cls "ownership.Box") }, { name := "t", ty := (.cls "ownership.Box") }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.store (.field (.local "t") "ownership.Box" "x") (.const .I "1")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.OwnAmbigTernary", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8b7fdae026bb51f9d6ddf826b117fb744080cf635eedacd6fba17b0ca6d64bb1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
