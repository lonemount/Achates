import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSameArray#selfCopy(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnArgsSameArray"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnArgsSameArray" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.OwnArgsSameArray" "w")) false), (.call "ownership.OwnArgsSameArrayKt#copy([I[II)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "i"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSameArrayKt#copy([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSameArrayKt#copySame([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "ownership.OwnArgsSameArrayKt#copy([I[II)V" [(.load (.local "a")), (.load (.local "a")), (.load (.local "i"))] none), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.OwnArgsSameArray", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "d954221d57bfe9d41650f4be08900c083980e0b880c487d2c590b22d60d43cae"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnArgsSameArrayKt#copy([I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
