import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "pitfall.PitObjEqualsLikeKt#sameObject(Lpitfall/Pt;Lpitfall/Pt;)Z" [{ code := "IDENTITY", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z", params := [{ name := "s", ty := (.cls "pitfall.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "t", ty := (.cls "pitfall.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "pitfall.Pt") }, { name := "t2", ty := (.cls "pitfall.Pt") }, { name := "t3", ty := .I }, { name := "t4", ty := (.cls "pitfall.Pt") }, { name := "t5", ty := (.cls "pitfall.Pt") }, { name := "t6", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "s")), (.checkNonnull (.local "t")), (.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "pitfall.Seg" "from")) false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "pitfall.Seg" "from")) false), (.assign "t3" (.call "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ite (.cmp "icmpne" (.load (.local "t3")) (.const .I "0")) [(.checkNonnull (.local "s")), (.assign "t4" (.load (.field (.local "s") "pitfall.Seg" "to")) false), (.checkNonnull (.local "t")), (.assign "t5" (.load (.field (.local "t") "pitfall.Seg" "to")) false), (.assign "t6" (.call "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" [(.load (.local "t4")), (.load (.local "t5"))] none)), (.ite (.cmp "icmpne" (.load (.local "t6")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z", params := [{ name := "a", ty := (.cls "pitfall.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "pitfall.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "pitfall.Pt" "x")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "pitfall.Pt" "x")) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.load (.local "t2"))) [(.checkNonnull (.local "a")), (.assign "t3" (.load (.field (.local "a") "pitfall.Pt" "y")) false), (.checkNonnull (.local "b")), (.assign "t4" (.load (.field (.local "b") "pitfall.Pt" "y")) false), (.ite (.cmp "icmpeq" (.load (.local "t3")) (.load (.local "t4"))) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z", params := [{ name := "a", ty := (.cls "pitfall.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "pitfall.Pt"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "a")), (.ite (.nullcmp "isnull" (.load (.local "b"))) [(.ret (some (.conv "toBool" (.const .I "0"))))] []), (.block 0 [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "pitfall.Pt" "x")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "pitfall.Pt" "x")) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.load (.local "t2"))) [(.checkNonnull (.local "a")), (.assign "t3" (.load (.field (.local "a") "pitfall.Pt" "y")) false), (.checkNonnull (.local "b")), (.assign "t4" (.load (.field (.local "b") "pitfall.Pt" "y")) false), (.ite (.cmp "icmpeq" (.load (.local "t3")) (.load (.local "t4"))) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "pitfall.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "pitfall.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "from", ty := (.cls "pitfall.Pt"), isFinal := true, nullable := false, unsigned := false }, { name := "to", ty := (.cls "pitfall.Pt"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "cb4e3ed1afbcab2a8d268d2b4a16688860aae10021001252500fa0425598002c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
