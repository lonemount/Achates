import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullFieldUnset#<init>(IZ)V", params := [{ name := "this", ty := (.cls "ownership.OwnNullFieldUnset"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnNullFieldUnset" "w") (.load (.local "t1")))] []), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnNullFieldUnset" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.OwnNullFieldUnset", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6af33d61148c2da05c35d4d0339710c39b5660c19ff5d335daf6094cbdae1db7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
