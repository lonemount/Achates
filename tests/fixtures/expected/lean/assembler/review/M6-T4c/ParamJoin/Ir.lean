import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.PJV1#thisStore(I)I", params := [{ name := "this", ty := (.cls "review.PJV1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "this_1", ty := (.cls "review.PJN") }, { name := "t1", ty := (.cls "review.PJV2") }, { name := "l0", ty := (.cls "review.PJV2") }], body := [(.assign "this_1" (.load (.local "this")) false), (.ite (.cmp "icmpgt" (.load (.local "p0")) (.const .I "0")) [(.assign "t1" (.new "review.PJV2") false), (.call "review.PJV2#<init>(I)V" [(.load (.local "t1")), (.load (.local "p0"))] (some "exact")), (.assign "l0" (.load (.local "t1")) false), (.assign "this_1" (.load (.local "l0")) false)] []), (.ret (some (.test "review.PJV1" (.load (.local "this_1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.PJV2#<init>(I)V", params := [{ name := "this", ty := (.cls "review.PJV2"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.PJV2" "b") (.load (.local "p0"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ParamJoin#ifStore(Lreview/PJV1;I)I", params := [{ name := "p0", ty := (.cls "review.PJV1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := (.cls "review.PJN") }, { name := "t1", ty := (.cls "review.PJV2") }, { name := "l0", ty := (.cls "review.PJV2") }], body := [(.assign "p0_1" (.load (.local "p0")) false), (.ite (.cmp "icmpgt" (.load (.local "p1")) (.const .I "0")) [(.assign "t1" (.new "review.PJV2") false), (.call "review.PJV2#<init>(I)V" [(.load (.local "t1")), (.load (.local "p1"))] (some "exact")), (.assign "l0" (.load (.local "t1")) false), (.assign "p0_1" (.load (.local "l0")) false)] []), (.ret (some (.test "review.PJV1" (.load (.local "p0_1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I", params := [{ name := "p0", ty := (.cls "review.PJV1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := (.cls "review.PJV1") }, { name := "l2_1", ty := (.cls "review.PJN") }, { name := "t1", ty := (.cls "review.PJV2") }, { name := "l2_2", ty := (.cls "review.PJV2") }], body := [(.assign "l2" (.load (.local "p0")) false), (.assign "l2_1" (.load (.local "l2")) false), (.ite (.cmp "icmpgt" (.load (.local "p1")) (.const .I "0")) [(.assign "t1" (.new "review.PJV2") false), (.call "review.PJV2#<init>(I)V" [(.load (.local "t1")), (.load (.local "p1"))] (some "exact")), (.assign "l2_2" (.load (.local "t1")) false), (.assign "l2_1" (.load (.local "l2_2")) false)] []), (.ret (some (.test "review.PJV1" (.load (.local "l2_1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ParamJoin#loopStore(Lreview/PJV1;I)I", params := [{ name := "p0", ty := (.cls "review.PJV1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := (.cls "review.PJN") }, { name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := (.cls "review.PJV2") }, { name := "l0", ty := (.cls "review.PJV2") }], body := [(.assign "p0_1" (.load (.local "p0")) false), (.assign "l2" (.const .I "0") false), (.assign "l3" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "p1"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.test "review.PJV1" (.load (.local "p0_1"))) (.const .I "0")) [(.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)] []), (.assign "t1" (.new "review.PJV2") false), (.call "review.PJV2#<init>(I)V" [(.load (.local "t1")), (.load (.local "l3"))] (some "exact")), (.assign "l0" (.load (.local "t1")) false), (.assign "p0_1" (.load (.local "l0")) false), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.ret (some (.load (.local "l2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "review.PJN", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review.PJV1", "review.PJV2"]) }, { name := "review.PJV1", kind := "final", super := "review.PJN", fields := [{ name := "a", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.PJV2", kind := "final", super := "review.PJN", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b62d0b80d53e29fef23030e39441a5edf2cb4ebad0c16a7ab2d53b87470846c9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.PJV1#thisStore(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.PJV2#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.ParamJoin#ifStore(Lreview/PJV1;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.ParamJoin#loopStore(Lreview/PJV1;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
