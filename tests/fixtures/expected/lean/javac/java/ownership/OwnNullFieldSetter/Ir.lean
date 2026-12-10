import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullFieldSetter#set([IZ)V", params := [{ name := "this", ty := (.cls "ownership.OwnNullFieldSetter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "keep", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "keep_1", ty := .I }, { name := "s0", ty := (.cls "ownership.OwnNullFieldSetter") }, { name := "s1", ty := (.arr .I) }], body := [(.assign "keep_1" (.conv "ofBool" (.load (.local "keep"))) false), (.assign "s0" (.load (.local "this")) false), (.ite (.cmp "icmpeq" (.load (.local "keep_1")) (.const .I "0")) [(.assign "s1" (.const (.arr .I) "null") false)] [(.assign "s1" (.load (.local "a")) false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "ownership.OwnNullFieldSetter" "w") (.load (.local "s1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.OwnNullFieldSetter", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "dc4c9d2ee390917993bd83c3a074f5514588611cc91490e3788acf8b860d53cf"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
