import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J", params := [{ name := "a", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := .I }, { name := "t4", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "ownership.Tag" "kind")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "ownership.Tag" "id")) false), (.checkNonnull (.local "b")), (.assign "t3" (.load (.field (.local "b") "ownership.Tag" "kind")) false), (.checkNonnull (.local "a")), (.assign "t4" (.load (.field (.local "a") "ownership.Tag" "id")) false), (.ret (some (.binop "lsub" (.binop "ladd" (.binop "lmul" (.conv "i2l" (.load (.local "t1"))) (.load (.local "t2"))) (.conv "i2l" (.load (.local "t3")))) (.load (.local "t4")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;", params := [{ name := "t", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Tag"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Tag") }, { name := "t2", ty := .I }, { name := "t3", ty := .J }], body := [(.checkNonnull (.local "t")), (.assign "t1" (.new "ownership.Tag") false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "ownership.Tag" "kind")) false), (.checkNonnull (.local "t")), (.assign "t3" (.load (.field (.local "t") "ownership.Tag" "id")) false), (.call "ownership.Tag#<init>(IJ)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.const .I "1")), (.binop "lmul" (.load (.local "t3")) (.const .J "2"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V", params := [{ name := "w", ty := (.cls "ownership.Slot"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := (.cls "ownership.Slot"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.checkNonnull (.local "v")), (.checkNonnull (.local "p")), (.checkNonnull (.local "w")), (.store (.field (.local "w") "ownership.Slot" "tag") (.load (.local "p"))), (.checkNonnull (.local "v")), (.store (.field (.local "v") "ownership.Slot" "tag") (.load (.local "p"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;", params := [{ name := "t", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Tag"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "t")), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Tag#<init>(IJ)V", params := [{ name := "this", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "kind", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "id", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Tag" "kind") (.load (.local "kind"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Tag" "id") (.load (.local "id"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Tag#shifted(I)Lownership/Tag;", params := [{ name := "this", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Tag"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Tag") }, { name := "t2", ty := .I }, { name := "t3", ty := .J }], body := [(.assign "t1" (.new "ownership.Tag") false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Tag" "kind")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "ownership.Tag" "id")) false), (.call "ownership.Tag#<init>(IJ)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "d"))), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Tag#weight()J", params := [{ name := "this", ty := (.cls "ownership.Tag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Tag" "kind")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Tag" "id")) false), (.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "t1"))) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "ownership.Slot", kind := "final", super := "java.lang.Object", fields := [{ name := "tag", ty := (.cls "ownership.Tag"), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Tag", kind := "class", super := "java.lang.Object", fields := [{ name := "kind", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "id", ty := .J, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "f337d4797def5fb5a04aa5a9205e38bd7138b676fec5d543592b4e0834b8aa03"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Tag#<init>(IJ)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Tag#shifted(I)Lownership/Tag;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Tag#weight()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
