import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsInterior#both()V", params := [{ name := "this", ty := (.cls "ownership.OwnArgsInterior"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnArgsInterior" "w")) false), (.call "ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V" [(.load (.local "this")), (.load (.local "t1"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsInterior#interiorBoth(Lownership/OwnArgsInterior;)V", params := [{ name := "b", ty := (.cls "ownership.OwnArgsInterior"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "ownership.OwnArgsInterior" "w")) false), (.call "ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V" [(.load (.local "b")), (.load (.local "t1"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsInterior#interiorOk(Lownership/OwnArgsInterior;)V", params := [{ name := "b", ty := (.cls "ownership.OwnArgsInterior"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "ownership.OwnArgsInterior" "w")) false), (.call "ownership.OwnArgsInterior#writeX(Lownership/OwnArgsInterior;[I)V" [(.load (.local "b")), (.load (.local "t1"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V", params := [{ name := "b", ty := (.cls "ownership.OwnArgsInterior"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "ownership.OwnArgsInterior" "x") (.const .I "1")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "2")), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsInterior#writeX(Lownership/OwnArgsInterior;[I)V", params := [{ name := "b", ty := (.cls "ownership.OwnArgsInterior"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "v", ty := .I }], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "ownership.OwnArgsInterior" "x") (.const .I "1")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "v" (.load (.local "t1")) false), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.OwnArgsInterior", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "a267614e0e1927b86b8115f2c67bd61ca7d57d04bb8fe2f138c3da7af50aa9e2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnArgsInterior#interiorOk(Lownership/OwnArgsInterior;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsInterior#writeX(Lownership/OwnArgsInterior;[I)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
