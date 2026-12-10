import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#<init>([I)V", params := [{ name := "this", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtDataCopyArray" "w") (.load (.local "w"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#copy$default(Lownership/OwnKtDataCopyArray;[IILjava/lang/Object;)Lownership/OwnKtDataCopyArray;", params := [{ name := "p0", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "ownership.OwnKtDataCopyArray" "w")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.checkNonnull (.local "p0")), (.assign "t2" (.call "ownership.OwnKtDataCopyArray#copy([I)Lownership/OwnKtDataCopyArray;" [(.load (.local "p0")), (.load (.local "p1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArray#copy([I)Lownership/OwnKtDataCopyArray;", params := [{ name := "this", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.checkNonnull (.local "w")), (.assign "t1" (.new "ownership.OwnKtDataCopyArray") false), (.call "ownership.OwnKtDataCopyArray#<init>([I)V" [(.load (.local "t1")), (.load (.local "w"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArrayKt#dup(Lownership/OwnKtDataCopyArray;)Lownership/OwnKtDataCopyArray;", params := [{ name := "b", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.call "ownership.OwnKtDataCopyArray#copy$default(Lownership/OwnKtDataCopyArray;[IILjava/lang/Object;)Lownership/OwnKtDataCopyArray;" [(.load (.local "b")), (.const (.arr .I) "null"), (.const .I "1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataCopyArrayKt#withArray(Lownership/OwnKtDataCopyArray;[I)Lownership/OwnKtDataCopyArray;", params := [{ name := "b", ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtDataCopyArray"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtDataCopyArray") }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t1" (.call "ownership.OwnKtDataCopyArray#copy([I)Lownership/OwnKtDataCopyArray;" [(.load (.local "b")), (.load (.local "a"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.OwnKtDataCopyArray", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "287a61975f375e04d0d2cbfaed1f9fc11bd7ad0ea9c5b693e0c6752c932e626b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
