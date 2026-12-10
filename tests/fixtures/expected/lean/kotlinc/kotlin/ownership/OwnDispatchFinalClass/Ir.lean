import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Counter#bump(I)I", params := [{ name := "this", ty := (.cls "ownership.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Counter" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Counter" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Counter" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchFinalClassKt#run(Lownership/Counter;I)I", params := [{ name := "c", ty := (.cls "ownership.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "ownership.Counter#bump(I)I" [(.load (.local "c")), (.load (.local "d"))] (some "exact"))), (.checkNonnull (.local "c")), (.assign "t2" (.call "ownership.Counter#bump(I)I" [(.load (.local "c")), (.load (.local "d"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.Counter", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "d507b58c78d18bdc6210f7bf58ebadecec208221f4a586f7e11ca73ae940ac13"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Counter#bump(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnDispatchFinalClassKt#run(Lownership/Counter;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
