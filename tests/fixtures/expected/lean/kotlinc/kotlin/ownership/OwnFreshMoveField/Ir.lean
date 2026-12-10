import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Box#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Box" "x") (.load (.local "x"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveField#reset(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnFreshMoveField"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnFreshMoveField" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Box"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Box") }], body := [(.assign "t1" (.new "ownership.Box") false), (.call "ownership.Box#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V", params := [{ name := "c", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Box") }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.new "ownership.Box") false), (.call "ownership.Box#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.checkNonnull (.local "c")), (.store (.field (.local "c") "ownership.Cell" "b") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V", params := [{ name := "b", ty := (.cls "ownership.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "b")), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "ownership.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "ownership.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "ownership.Box"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.OwnFreshMoveField", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "e7c0c024d65dc20ea6d9d8e02a3497bca1134c8029116ad32abb97a7a9275bac"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Box#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveField#reset(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
