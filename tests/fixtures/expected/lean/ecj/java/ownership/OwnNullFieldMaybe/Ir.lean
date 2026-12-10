import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullFieldMaybe#<init>(Z)V", params := [{ name := "this", ty := (.cls "ownership.OwnNullFieldMaybe"), nullable := false, unsigned := false, kind := .ordinary }, { name := "flag", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "flag_1", ty := .I }, { name := "s0", ty := (.cls "ownership.OwnNullFieldMaybe") }, { name := "s1", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "flag_1" (.conv "ofBool" (.load (.local "flag"))) false), (.assign "s0" (.load (.local "this")) false), (.ite (.cmp "icmpeq" (.load (.local "flag_1")) (.const .I "0")) [(.assign "s1" (.const (.arr .I) "null") false)] [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "s1" (.load (.local "t1")) false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "ownership.OwnNullFieldMaybe" "w") (.load (.local "s1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.OwnNullFieldMaybe", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "defee1ed9932346d5416f27c1d5c0684e00ddf4bbf54153b183181054b79ed0e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
