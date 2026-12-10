import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeImmutableValueKt#dot(Lownership/Pt;Lownership/Pt;)I", params := [{ name := "a", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "ownership.Pt" "x")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "ownership.Pt" "x")) false), (.checkNonnull (.local "a")), (.assign "t3" (.load (.field (.local "a") "ownership.Pt" "y")) false), (.checkNonnull (.local "b")), (.assign "t4" (.load (.field (.local "b") "ownership.Pt" "y")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.load (.local "t2"))) (.binop "imul" (.load (.local "t3")) (.load (.local "t4"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeImmutableValueKt#shift(Lownership/Pt;I)Lownership/Pt;", params := [{ name := "p", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Pt") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.new "ownership.Pt") false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "ownership.Pt" "x")) false), (.checkNonnull (.local "p")), (.assign "t3" (.load (.field (.local "p") "ownership.Pt" "y")) false), (.call "ownership.Pt#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "d"))), (.binop "isub" (.load (.local "t3")) (.load (.local "d")))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Pt#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Pt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c46694200b85fc33c1040339fadcb57e3fff2190ec1dbb7bcd7ebdf6b633c622"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnTypeImmutableValueKt#dot(Lownership/Pt;Lownership/Pt;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeImmutableValueKt#shift(Lownership/Pt;I)Lownership/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Pt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
