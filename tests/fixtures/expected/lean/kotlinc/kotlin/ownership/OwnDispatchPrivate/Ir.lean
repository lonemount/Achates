import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Cell#step(I)I", params := [{ name := "this", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "y")) (.const .I "2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Cell#twice(I)I", params := [{ name := "this", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "ownership.Cell#step(I)I" [(.load (.local "this")), (.load (.local "x"))] (some "exact"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Cell" "base")) false), (.checkNonnull (.local "this")), (.assign "t3" (.call "ownership.Cell#step(I)I" [(.load (.local "this")), (.binop "iadd" (.load (.local "x")) (.load (.local "t2")))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t3")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchPrivateKt#run(Lownership/Cell;I)I", params := [{ name := "c", ty := (.cls "ownership.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "ownership.Cell#twice(I)I" [(.load (.local "c")), (.load (.local "x"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "base", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "ae776917f54224b123e861084d936c7f2393f317cb39b95f98686883140e705e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Cell#step(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Cell#twice(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchPrivateKt#run(Lownership/Cell;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
