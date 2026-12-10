import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.load (.local "n"))), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.load (.local "n"))), (.checkNewsize (.binop "iand" (.load (.local "m")) (.const .I "3"))), (.assign "t1" (.newarray (.arr .I) (.binop "iand" (.load (.local "m")) (.const .I "3"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#<init>(IZ)V", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "flag", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "flag_1", ty := .I }], body := [(.assign "flag_1" (.conv "ofBool" (.load (.local "flag"))) false), (.call "ownership.Ctr#<init>(I)V" [(.load (.local "this")), (.load (.local "n"))] (some "exact")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafCtorKt#callsInside(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnTypeLeafCtorKt#ctrSumNew(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafCtorKt#ctrSumNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Ctr") }, { name := "t", ty := (.cls "ownership.Ctr") }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }], body := [(.assign "t1" (.new "ownership.Ctr") false), (.call "ownership.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "ownership.Ctr" "n")) false), (.checkNonnull (.local "t")), (.assign "t3" (.load (.field (.local "t") "ownership.Ctr" "w")) false), (.checkNonnull (.local "t3")), (.ret (some (.binop "iadd" (.load (.local "t2")) (.alen (.local "t3")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafCtorKt#makeCtr(I)Lownership/Ctr;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Ctr") }], body := [(.assign "t1" (.new "ownership.Ctr") false), (.call "ownership.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Ctr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "08449437ee689a32a12a7d16b88b630e802b14a056b2ac3689024cd0ed38e37b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Ctr#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Ctr#<init>(II)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Ctr#<init>(IZ)V", [], [(.inRange 2), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafCtorKt#callsInside(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafCtorKt#ctrSumNew(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafCtorKt#makeCtr(I)Lownership/Ctr;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
