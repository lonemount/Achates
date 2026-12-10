import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnRecordValueKt#make(II)Lownership/Pnt;", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pnt") }], body := [(.assign "t1" (.new "ownership.Pnt") false), (.call "ownership.Pnt#<init>(II)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnRecordValueKt#shift(Lownership/Pnt;I)Lownership/Pnt;", params := [{ name := "p", ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pnt") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.new "ownership.Pnt") false), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Pnt#x()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t3" (.call "ownership.Pnt#y()I" [(.load (.local "p"))] (some "exact"))), (.call "ownership.Pnt#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "d"))), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnRecordValueKt#sum(Lownership/Pnt;)I", params := [{ name := "p", ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "ownership.Pnt#x()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Pnt#y()I" [(.load (.local "p"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pnt#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pnt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pnt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pnt#x()I", params := [{ name := "this", ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Pnt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pnt#y()I", params := [{ name := "this", ty := (.cls "ownership.Pnt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Pnt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "ownership.Pnt", kind := "final", super := "java.lang.Record", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "bcba30f43554e48c6c94b7d139733c379e6076e4b6823b56cf225fbb33a94c3d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnRecordValueKt#make(II)Lownership/Pnt;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnRecordValueKt#shift(Lownership/Pnt;I)Lownership/Pnt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnRecordValueKt#sum(Lownership/Pnt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pnt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pnt#x()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pnt#y()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
