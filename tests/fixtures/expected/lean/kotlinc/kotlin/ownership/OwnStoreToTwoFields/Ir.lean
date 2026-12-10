import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStoreToTwoFields#<init>([I)V", params := [{ name := "this", ty := (.cls "ownership.OwnStoreToTwoFields"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnStoreToTwoFields" "p") (.load (.local "a"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnStoreToTwoFields" "q") (.load (.local "a"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStoreToTwoFieldsKt#setBoth(Lownership/Pair;[I)V", params := [{ name := "t", ty := (.cls "ownership.Pair"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "t")), (.checkNonnull (.local "a")), (.checkNonnull (.local "t")), (.store (.field (.local "t") "ownership.Pair" "p") (.load (.local "a"))), (.checkNonnull (.local "t")), (.store (.field (.local "t") "ownership.Pair" "q") (.load (.local "a"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnStoreToTwoFields", kind := "final", super := "java.lang.Object", fields := [{ name := "p", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "q", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Pair", kind := "final", super := "java.lang.Object", fields := [{ name := "p", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "q", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "e2589a6a521684c574580b4f3e732d9b7daf1bcb08d6a76f501d1e561fbd435b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
