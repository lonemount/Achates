import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Ctr#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "n") (.load (.local "n"))), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Ctr" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafFieldKt#frameK(Lownership/Frame;)I", params := [{ name := "f", ty := (.cls "ownership.Frame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "ownership.Frame" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafFieldKt#outerZ(Lownership/Outer;)I", params := [{ name := "o", ty := (.cls "ownership.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "ownership.Outer" "z")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafFieldKt#setFieldCtr(Lownership/Frame;I)V", params := [{ name := "f", ty := (.cls "ownership.Frame"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Ctr") }], body := [(.checkNonnull (.local "f")), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "ownership.Frame" "c")) false), (.checkNonnull (.local "t1")), (.store (.field (.local "t1") "ownership.Ctr" "n") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafFieldKt#storeCtr(Lownership/Frame;I)V", params := [{ name := "f", ty := (.cls "ownership.Frame"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Ctr") }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.new "ownership.Ctr") false), (.call "ownership.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.checkNonnull (.local "f")), (.store (.field (.local "f") "ownership.Frame" "c") (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.Ctr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Frame", kind := "final", super := "java.lang.Object", fields := [{ name := "c", ty := (.cls "ownership.Ctr"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Outer", kind := "final", super := "java.lang.Object", fields := [{ name := "f", ty := (.cls "ownership.Frame"), isFinal := false, nullable := false, unsigned := false }, { name := "z", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "67acb1e617c1ca4dd05225fef073f1b1f4622dc7ea50f3c1f65a769fae94189b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Ctr#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafFieldKt#frameK(Lownership/Frame;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafFieldKt#outerZ(Lownership/Outer;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafFieldKt#setFieldCtr(Lownership/Frame;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafFieldKt#storeCtr(Lownership/Frame;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
