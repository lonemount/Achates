import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalModeledKt#absBits(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalModeledKt#absOf(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalModeledKt#bits(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalModeledKt#copy([I[II)V", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalModeledKt#copyThenRead([I[II)I", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.load (.local "n"))] none), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.const .I "0")), (.assign "t1" (.load (.elem (.local "dst") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c76e198cf73cb8bb69380e5214195842de8021e0d23a305ca50cbd0e9b45d816"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnExternalModeledKt#absBits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalModeledKt#absOf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalModeledKt#bits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalModeledKt#copy([I[II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExternalModeledKt#copyThenRead([I[II)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
