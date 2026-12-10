import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullFieldReadEarly#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnNullFieldReadEarly"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnNullFieldReadEarly" "w")) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnNullFieldReadEarly" "n") (.binop "iadd" (.alen (.local "t1")) (.load (.local "a")))), (.checkNewsize (.const .I "2")), (.assign "t2" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnNullFieldReadEarly" "w") (.load (.local "t2"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "ownership.OwnNullFieldReadEarly", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1ad2703506a1870aef01eb55e18041d15691f778c5830ed0db1caf0429da7168"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
