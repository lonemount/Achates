import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I", params := [{ name := "b", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := (.cls "spec.Impl") }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "s" (.load (.local "b")) false), (.checkNonnull (.local "s")), (.call "spec.Impl#bump(I)V" [(.load (.local "s")), (.load (.local "d"))] (some "cha")), (.checkNonnull (.local "b")), (.assign "t1" (.call "spec.Impl#size()I" [(.load (.local "b"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInterfaceSingleKt#ignoreIface(Lspec/Sized;I)I", params := [{ name := "s", ty := (.cls "spec.Sized"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I", params := [{ name := "b", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := (.cls "spec.Impl") }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "s" (.load (.local "b")) false), (.checkNonnull (.local "s")), (.assign "t1" (.call "spec.Impl#size()I" [(.load (.local "s"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I", params := [{ name := "a", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := (.cls "spec.Impl") }, { name := "y", ty := (.cls "spec.Impl") }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.checkNonnull (.local "x")), (.assign "t1" (.call "spec.Impl#size()I" [(.load (.local "x"))] (some "cha"))), (.checkNonnull (.local "y")), (.assign "t2" (.call "spec.Impl#size()I" [(.load (.local "y"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInterfaceSingleKt#viaNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Impl") }, { name := "s", ty := (.cls "spec.Impl") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Impl") false), (.call "spec.Impl#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "s" (.load (.local "t1")) false), (.checkNonnull (.local "s")), (.assign "t2" (.call "spec.Impl#size()I" [(.load (.local "s"))] (some "cha"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Impl#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Impl" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Impl#bump(I)V", params := [{ name := "this", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Impl" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Impl" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Impl#size()I", params := [{ name := "this", ty := (.cls "spec.Impl"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Impl" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.Impl", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Sized", kind := "interface", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "86c62be9dfa5bee79da2f912094aaa3cdfbdbdd99fa86ec8cfa84fa0d2e9b419"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.CallInterfaceSingleKt#viaNew(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Impl#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Impl#bump(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Impl#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
