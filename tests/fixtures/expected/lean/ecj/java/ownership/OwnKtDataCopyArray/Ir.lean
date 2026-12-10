import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#<init>([I)V", params := [{ name := "this", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtDataCopyArray" "w") (.load (.local "w"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#copy([I)Lownership/OwnKtDataCopyArray;", params := [{ name := "this", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.assign "t1" (.new "ownership.OwnKtDataCopyArray") false), (.call "ownership.OwnKtDataCopyArray#<init>([I)V" [(.load (.local "t1")), (.load (.local "w"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#dup(Lownership/OwnKtDataCopyArray;)Lownership/OwnKtDataCopyArray;", params := [{ name := "b", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "ownership.OwnKtDataCopyArray" "w")) false), (.checkNonnull (.local "b")), (.assign "t2" (.call "ownership.OwnKtDataCopyArray#copy([I)Lownership/OwnKtDataCopyArray;" [(.load (.local "b")), (.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#withArray(Lownership/OwnKtDataCopyArray;[I)Lownership/OwnKtDataCopyArray;", params := [{ name := "b", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.call "ownership.OwnKtDataCopyArray#copy([I)Lownership/OwnKtDataCopyArray;" [(.load (.local "b")), (.load (.local "a"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.OwnKtDataCopyArray", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8284fd54bac4dac10b9ac0cb71ec89e05b941ef858ed9f0168f1a62333966ca6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
