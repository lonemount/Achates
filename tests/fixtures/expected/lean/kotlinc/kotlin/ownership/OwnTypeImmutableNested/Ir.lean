import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;", params := [{ name := "s", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Seg") }, { name := "t2", ty := (.cls "ownership.Pt") }, { name := "t3", ty := (.cls "ownership.Pt") }, { name := "t4", ty := (.cls "ownership.Pt") }, { name := "t5", ty := .I }, { name := "t6", ty := (.cls "ownership.Pt") }, { name := "t7", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.new "ownership.Seg") false), (.checkNonnull (.local "s")), (.assign "t2" (.load (.field (.local "s") "ownership.Seg" "a")) false), (.assign "t3" (.new "ownership.Pt") false), (.checkNonnull (.local "s")), (.assign "t4" (.load (.field (.local "s") "ownership.Seg" "b")) false), (.checkNonnull (.local "t4")), (.assign "t5" (.load (.field (.local "t4") "ownership.Pt" "x")) false), (.checkNonnull (.local "s")), (.assign "t6" (.load (.field (.local "s") "ownership.Seg" "b")) false), (.checkNonnull (.local "t6")), (.assign "t7" (.load (.field (.local "t6") "ownership.Pt" "y")) false), (.call "ownership.Pt#<init>(II)V" [(.load (.local "t3")), (.binop "iadd" (.load (.local "t5")) (.load (.local "d"))), (.binop "iadd" (.load (.local "t7")) (.load (.local "d")))] (some "exact")), (.call "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;", params := [{ name := "s", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pt") }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "ownership.Seg" "a")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I", params := [{ name := "s", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pt") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "ownership.Pt") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "ownership.Seg" "b")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "ownership.Pt" "x")) false), (.checkNonnull (.local "s")), (.assign "t3" (.load (.field (.local "s") "ownership.Seg" "a")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "ownership.Pt" "x")) false), (.ret (some (.binop "isub" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V", params := [{ name := "this", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Seg" "a") (.load (.local "a"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Seg" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := (.cls "ownership.Pt"), isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := (.cls "ownership.Pt"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "38c9fc37be8afdbcf748753ae6dcc01014bdf53a1fa7d08fb072aa8ed9d1a745"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V", [], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
