import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#next()I", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Ctr" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Ctr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafExtended#setCtr(Lownership/Ctr;I)V", params := [{ name := "c", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "ownership.Ctr" "n") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafExtended#useCtr(Lownership/Ctr;)I", params := [{ name := "c", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "ownership.Ctr" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.Ctr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Named", kind := "final", super := "ownership.Ctr", fields := [{ name := "tag", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "e70ef79eaf4b32a1396d639fa6438685127a2d80eaa18cbe5350c439ad4b6bef"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
