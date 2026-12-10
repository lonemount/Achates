import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;", params := [{ name := "p", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "ownership.Seg") }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "ownership.Seg#component1()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Seg#component2()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t3" (.call "ownership.Seg#copy(II)Lownership/Seg;" [(.load (.local "p")), (.binop "iadd" (.load (.local "t1")) (.load (.local "d"))), (.load (.local "t2"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I", params := [{ name := "p", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "ownership.Seg#component1()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Seg#component2()I" [(.load (.local "p"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;", params := [{ name := "p", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "a", ty := .I }, { name := "t2", ty := .I }, { name := "b", ty := .I }, { name := "t3", ty := (.cls "ownership.Seg") }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "ownership.Seg#component1()I" [(.load (.local "p"))] (some "exact"))), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.call "ownership.Seg#component2()I" [(.load (.local "p"))] (some "exact"))), (.assign "b" (.load (.local "t2")) false), (.assign "t3" (.new "ownership.Seg") false), (.call "ownership.Seg#<init>(II)V" [(.load (.local "t3")), (.load (.local "b")), (.load (.local "a"))] (some "exact")), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Seg#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Seg" "lo") (.load (.local "lo"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Seg" "hi") (.load (.local "hi"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Seg#component1()I", params := [{ name := "this", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Seg" "lo")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Seg#component2()I", params := [{ name := "this", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Seg" "hi")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Seg#copy(II)Lownership/Seg;", params := [{ name := "this", ty := (.cls "ownership.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Seg") }], body := [(.assign "t1" (.new "ownership.Seg") false), (.call "ownership.Seg#<init>(II)V" [(.load (.local "t1")), (.load (.local "lo")), (.load (.local "hi"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "ownership.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "lo", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "hi", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5d376e7d5f911ce12269fbfd9049dc75c327d4c70f850b3b126b3396e7fdbf0a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Seg#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Seg#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Seg#component2()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Seg#copy(II)Lownership/Seg;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
