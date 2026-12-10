import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#<init>()V", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Box" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#<init>(Lspec/Box;)V", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "spec.Box" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Box" "n") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#<init>(Lspec/Cell;)V", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "a")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Box" "n") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#add(I)I", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Box" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Box" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Box" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#add(J)J", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Box" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Box" "n") (.binop "iadd" (.load (.local "t1")) (.conv "l2i" (.load (.local "d"))))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Box" "n")) false), (.ret (some (.conv "i2l" (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Box#add(Lspec/Cell;)I", params := [{ name := "this", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Box" "n")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "a")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Box" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Box" "n")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "a") (.load (.local "a"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I", params := [{ name := "b", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "c")), (.call "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" [(.load (.local "b"))] none), (.call "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" [(.load (.local "c"))] none), (.assign "t1" (.call "spec.NamesOverloadClassKt#size(Lspec/Box;)I" [(.load (.local "b"))] none)), (.assign "t2" (.call "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" [(.load (.local "c"))] none)), (.assign "t3" (.call "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" [(.load (.local "b")), (.load (.local "c"))] none)), (.assign "t4" (.call "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" [(.load (.local "c")), (.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) (.load (.local "t4")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#make(I)Lspec/Box;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Box"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Box") }], body := [(.assign "t1" (.new "spec.Box") false), (.call "spec.Box#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#make(II)Lspec/Cell;", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Cell"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Cell") }], body := [(.assign "t1" (.new "spec.Cell") false), (.call "spec.Cell#<init>(II)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#size(Lspec/Box;)I", params := [{ name := "b", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.Box" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I", params := [{ name := "b", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "c")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.Box" "n")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "a")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Cell" "b")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#size(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "a")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "b")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.Box" "n")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "a")) false), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#touch(Lspec/Box;)V", params := [{ name := "b", ty := (.cls "spec.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.Box" "n")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.Box" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "a")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "a") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16»]
  classes := [{ name := "spec.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3d59f2ccfe31467fd86deae48dc52f320b3022517efe9110a6d430a63e67e1fb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Box#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Box#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Box#<init>(Lspec/Box;)V", [], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Box#<init>(Lspec/Cell;)V", [], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Box#add(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Box#add(J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Box#add(Lspec/Cell;)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#make(I)Lspec/Box;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#make(II)Lspec/Cell;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#size(Lspec/Box;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#size(Lspec/Cell;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#touch(Lspec/Box;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadClassKt#touch(Lspec/Cell;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
