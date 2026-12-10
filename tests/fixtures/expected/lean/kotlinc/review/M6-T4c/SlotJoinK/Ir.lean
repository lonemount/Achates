import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SjkV1#<init>(I)V", params := [{ name := "this", ty := (.cls "review.SjkV1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.SjkV1" "a") (.load (.local "a"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SjkV2#<init>(I)V", params := [{ name := "this", ty := (.cls "review.SjkV2"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.SjkV2" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoinKKt#loopBack(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.SjkV1") }, { name := "x", ty := (.cls "review.SjkV1") }, { name := "x_1", ty := (.cls "review.SjkN") }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t2", ty := (.cls "review.SjkV2") }, { name := "l1", ty := (.cls "review.SjkV2") }], body := [(.assign "t1" (.new "review.SjkV1") false), (.call "review.SjkV1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "k"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.test "review.SjkV1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.assign "t2" (.new "review.SjkV2") false), (.call "review.SjkV2#<init>(I)V" [(.load (.local "t2")), (.load (.local "i"))] (some "exact")), (.assign "l1" (.load (.local "t2")) false), (.assign "x_1" (.load (.local "l1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoinKKt#loopFirst(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.SjkV1") }, { name := "x", ty := (.cls "review.SjkV1") }, { name := "x_1", ty := (.cls "review.SjkN") }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := (.cls "review.SjkN") }, { name := "t2", ty := (.cls "review.SjkV2") }], body := [(.assign "t1" (.new "review.SjkV1") false), (.call "review.SjkV1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "k"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.test "review.SjkV1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.assign "s0" (.load (.local "x_1")) false)] [(.assign "t2" (.new "review.SjkV2") false), (.call "review.SjkV2#<init>(I)V" [(.load (.local "t2")), (.load (.local "i"))] (some "exact")), (.assign "s0" (.load (.local "t2")) false)]), (.assign "x_1" (.load (.local "s0")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoinKKt#varThenIf(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.SjkV1") }, { name := "x", ty := (.cls "review.SjkV1") }, { name := "x_1", ty := (.cls "review.SjkN") }, { name := "t2", ty := (.cls "review.SjkV2") }, { name := "l1", ty := (.cls "review.SjkV2") }, { name := "s0", ty := .I }], body := [(.assign "t1" (.new "review.SjkV1") false), (.call "review.SjkV1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.load (.local "k")) (.const .I "5")) [(.assign "t2" (.new "review.SjkV2") false), (.call "review.SjkV2#<init>(I)V" [(.load (.local "t2")), (.load (.local "k"))] (some "exact")), (.assign "l1" (.load (.local "t2")) false), (.assign "x_1" (.load (.local "l1")) false)] []), (.ite (.cmp "icmpeq" (.test "review.SjkV1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "review.SjkN", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review.SjkV1", "review.SjkV2"]) }, { name := "review.SjkV1", kind := "final", super := "review.SjkN", fields := [{ name := "a", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.SjkV2", kind := "final", super := "review.SjkN", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1dd14f9d35dff60e169e4af98df06f6507fe06438c602df685b7c12448487ece"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.SjkV1#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SjkV2#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SlotJoinKKt#loopBack(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotJoinKKt#loopFirst(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotJoinKKt#varThenIf(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
