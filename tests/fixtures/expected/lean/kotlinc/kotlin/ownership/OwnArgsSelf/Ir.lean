import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSelf#add(Lownership/OwnArgsSelf;I)V", params := [{ name := "this", ty := (.cls "ownership.OwnArgsSelf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "ownership.OwnArgsSelf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnArgsSelf" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.OwnArgsSelf" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.checkNonnull (.local "o")), (.assign "t4" (.load (.field (.local "o") "ownership.OwnArgsSelf" "w")) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.binop "iadd" (.load (.local "t3")) (.load (.local "t5")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSelf#twice(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnArgsSelf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.call "ownership.OwnArgsSelf#add(Lownership/OwnArgsSelf;I)V" [(.load (.local "this")), (.load (.local "this")), (.load (.local "i"))] (some "exact")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSelfKt#doubleIt(Lownership/OwnArgsSelf;I)V", params := [{ name := "x", ty := (.cls "ownership.OwnArgsSelf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.call "ownership.OwnArgsSelf#add(Lownership/OwnArgsSelf;I)V" [(.load (.local "x")), (.load (.local "x")), (.load (.local "i"))] (some "exact")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.OwnArgsSelf", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a11f011c525d86213c75162f89da03b8f5a1f3638e1fb319862a736103c9c61c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnArgsSelf#add(Lownership/OwnArgsSelf;I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
