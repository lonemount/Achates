import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtInner#make(I)Lownership/OwnKtInner$In;", params := [{ name := "this", ty := (.cls "ownership.OwnKtInner"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.OwnKtInner$In"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtInner$In") }], body := [(.assign "t1" (.new "ownership.OwnKtInner$In") false), (.call "ownership.OwnKtInner$In#<init>(Lownership/OwnKtInner;I)V" [(.load (.local "t1")), (.load (.local "this")), (.load (.local "k"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtInner#viaInner(I)I", params := [{ name := "this", ty := (.cls "ownership.OwnKtInner"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtInner$In") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "ownership.OwnKtInner$In") false), (.call "ownership.OwnKtInner$In#<init>(Lownership/OwnKtInner;I)V" [(.load (.local "t1")), (.load (.local "this")), (.load (.local "k"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.call "ownership.OwnKtInner$In#get()I" [(.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtInner$In#<init>(Lownership/OwnKtInner;I)V", params := [{ name := "this", ty := (.cls "ownership.OwnKtInner$In"), nullable := false, unsigned := false, kind := .ordinary }, { name := "this_0", ty := (.cls "ownership.OwnKtInner"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtInner$In" "this$0") (.load (.local "this_0"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtInner$In" "k") (.load (.local "k"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtInner$In#get()I", params := [{ name := "this", ty := (.cls "ownership.OwnKtInner$In"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.OwnKtInner") }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnKtInner$In" "this$0")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "ownership.OwnKtInner" "w")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "ownership.OwnKtInner$In" "k")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "t3"))), (.assign "t4" (.load (.elem (.local "t2") (.load (.local "t3")))) false), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt#make(I)Lownership/Pt$In;", params := [{ name := "this", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pt$In"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pt$In") }], body := [(.assign "t1" (.new "ownership.Pt$In") false), (.call "ownership.Pt$In#<init>(Lownership/Pt;I)V" [(.load (.local "t1")), (.load (.local "this")), (.load (.local "k"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt#viaInner(I)I", params := [{ name := "this", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pt$In") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "ownership.Pt$In") false), (.call "ownership.Pt$In#<init>(Lownership/Pt;I)V" [(.load (.local "t1")), (.load (.local "this")), (.load (.local "k"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.call "ownership.Pt$In#get()I" [(.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt$In#<init>(Lownership/Pt;I)V", params := [{ name := "this", ty := (.cls "ownership.Pt$In"), nullable := false, unsigned := false, kind := .ordinary }, { name := "this_0", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt$In" "this$0") (.load (.local "this_0"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt$In" "k") (.load (.local "k"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt$In#get()I", params := [{ name := "this", ty := (.cls "ownership.Pt$In"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pt") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Pt$In" "this$0")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "ownership.Pt" "x")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "ownership.Pt$In" "k")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "ownership.OwnKtInner", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.OwnKtInner$In", kind := "final", super := "java.lang.Object", fields := [{ name := "k", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "this$0", ty := (.cls "ownership.OwnKtInner"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Pt$In", kind := "final", super := "java.lang.Object", fields := [{ name := "k", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "this$0", ty := (.cls "ownership.Pt"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "375f5ea8797fe23bb410fe7bbf49d2192259a1ecd6a7cdedfd4b0d61cfd597ac"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtInner$In#get()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt#make(I)Lownership/Pt$In;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt#viaInner(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt$In#<init>(Lownership/Pt;I)V", [], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt$In#get()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
