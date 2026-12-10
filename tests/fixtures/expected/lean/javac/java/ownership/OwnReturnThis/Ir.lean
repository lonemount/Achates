import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnThis#add(I)Lownership/OwnReturnThis;", params := [{ name := "this", ty := (.cls "ownership.OwnReturnThis"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnReturnThis"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnReturnThis" "x")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnReturnThis" "x") (.binop "iadd" (.load (.local "t1")) (.load (.local "v")))), (.ret (some (.load (.local "this"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnReturnThis#self()Lownership/OwnReturnThis;", params := [{ name := "this", ty := (.cls "ownership.OwnReturnThis"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnReturnThis"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "this"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnReturnThis", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "423bee63db9fa4eeb650899c2550a6292a46c464870bbf4d7ae6819f4c373ef6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
