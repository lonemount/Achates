import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V", params := [{ name := "this", ty := (.cls "ownership.OwnArgsDisjoint"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "ownership.OwnArgsDisjoint"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnArgsDisjoint" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.OwnArgsDisjoint" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.checkNonnull (.local "o")), (.assign "t4" (.load (.field (.local "o") "ownership.OwnArgsDisjoint" "w")) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.binop "iadd" (.load (.local "t3")) (.load (.local "t5")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsDisjointKt#addRow(Lownership/OwnArgsDisjoint;I)V", params := [{ name := "x", ty := (.cls "ownership.OwnArgsDisjoint"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.assign "t1" (.load (.field (.local "x") "ownership.OwnArgsDisjoint" "w")) false), (.checkNonnull (.local "x")), (.assign "t2" (.load (.field (.local "x") "ownership.OwnArgsDisjoint" "v")) false), (.call "ownership.OwnArgsDisjointKt#copy([I[II)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "i"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsDisjointKt#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V", params := [{ name := "x", ty := (.cls "ownership.OwnArgsDisjoint"), nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := (.cls "ownership.OwnArgsDisjoint"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "y")), (.checkNonnull (.local "x")), (.call "ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V" [(.load (.local "x")), (.load (.local "y")), (.load (.local "i"))] (some "exact")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsDisjointKt#copy([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.OwnArgsDisjoint", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "v", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1c527fae4f08be9f1aade10e051d432a77f4fbb3d4e16b7edbb0be6a5f9c3d17"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsDisjointKt#addRow(Lownership/OwnArgsDisjoint;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsDisjointKt#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsDisjointKt#copy([I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
