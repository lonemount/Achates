import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.load (.local "n"))), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#bumpTwice()I", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.call "ownership.Ctr#next()I" [(.load (.local "this"))] (some "cha")), (.checkNonnull (.local "this")), (.assign "t1" (.call "ownership.Ctr#next()I" [(.load (.local "this"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#next()I", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Ctr" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Ctr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchLeafKt#run(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Ctr") }, { name := "c", ty := (.cls "ownership.Ctr") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "ownership.Ctr") false), (.call "ownership.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.call "ownership.Ctr#next()I" [(.load (.local "c"))] (some "cha"))), (.ret (some (.binop "imul" (.load (.local "t2")) (.const .I "2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I", params := [{ name := "c", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "ownership.Ctr#next()I" [(.load (.local "c"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I", params := [{ name := "c", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "ownership.Ctr#next()I" [(.load (.local "c"))] (some "cha"))), (.checkNonnull (.local "c")), (.assign "t2" (.call "ownership.Ctr#next()I" [(.load (.local "c"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Ctr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "baf39ca089d06195d9d83b3d98fc944e474586e1e439f146beeb57e93c4642ed"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Ctr#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Ctr#bumpTwice()I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Ctr#next()I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchLeafKt#run(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
