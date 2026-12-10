import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Box#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Box" "x") (.load (.local "x"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveThenWrite#resetWrite()V", params := [{ name := "this", ty := (.cls "ownership.OwnFreshMoveThenWrite"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnFreshMoveThenWrite" "w") (.load (.local "t"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveThenWriteKt#makeThenWrite(Lownership/Cell;I)V", params := [{ name := "c", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Box") }, { name := "t", ty := (.cls "ownership.Box") }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.new "ownership.Box") false), (.call "ownership.Box#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "ownership.Cell" "b") (.load (.local "t"))), (.checkNonnull (.local "t")), (.store (.field (.local "t") "ownership.Box" "x") (.const .I "9")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveThenWriteKt#setThenWrite(Lownership/Box;I)V", params := [{ name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "b")), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "ownership.Box" "w") (.load (.local "t"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "1")), (.store (.elem (.local "t") (.const .I "1")) (.load (.local "v"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "ownership.Box"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.OwnFreshMoveThenWrite", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1c7f1919cf9c7c37e7dd44e865f3871b5aecb4402775e5c3a88d73d878e105f4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Box#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveThenWrite#resetWrite()V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveThenWriteKt#makeThenWrite(Lownership/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveThenWriteKt#setThenWrite(Lownership/Box;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
