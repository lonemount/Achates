import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Base#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Base"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Base" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Base#get()I", params := [{ name := "this", ty := (.cls "ownership.Base"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Base" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchChaKt#run(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Sub") }, { name := "b", ty := (.cls "ownership.Sub") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "ownership.Sub") false), (.call "ownership.Sub#<init>(I)V" [(.load (.local "t1")), (.load (.local "x"))] (some "exact")), (.assign "b" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.assign "t2" (.call "ownership.Base#get()I" [(.load (.local "b"))] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchChaKt#viaParam(Lownership/Base;)I", params := [{ name := "b", ty := (.cls "ownership.Base"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.call "ownership.Base#get()I" [(.load (.local "b"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Sub#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Sub"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "ownership.Base#<init>(I)V" [(.load (.local "this")), (.load (.local "v"))] (some "exact")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.Base", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Sub", kind := "final", super := "ownership.Base", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "434d7c0bd51803c021b2b21ad1062d9d36dc4203ad8030a8c0950bab572ac158"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
