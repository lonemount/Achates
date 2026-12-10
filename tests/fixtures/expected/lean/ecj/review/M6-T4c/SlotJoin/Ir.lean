import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoin#ifElse(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := (.cls "review.SlotJoin$V2") }, { name := "x_2", ty := (.cls "review.SlotJoin$V2") }, { name := "x_1", ty := (.cls "review.SlotJoin$N") }, { name := "t1", ty := (.cls "review.SlotJoin$V1") }, { name := "x", ty := (.cls "review.SlotJoin$V1") }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.assign "t2" (.new "review.SlotJoin$V2") false), (.call "review.SlotJoin$V2#<init>(I)V" [(.load (.local "t2")), (.load (.local "k"))] (some "exact")), (.assign "x_2" (.load (.local "t2")) false), (.assign "x_1" (.load (.local "x_2")) false)] [(.assign "t1" (.new "review.SlotJoin$V1") false), (.call "review.SlotJoin$V1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false)]), (.ite (.cmp "icmpeq" (.test "review.SlotJoin$V1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoin#loopBack(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.SlotJoin$V1") }, { name := "x", ty := (.cls "review.SlotJoin$V1") }, { name := "x_1", ty := (.cls "review.SlotJoin$N") }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t2", ty := (.cls "review.SlotJoin$V2") }, { name := "l1", ty := (.cls "review.SlotJoin$V2") }], body := [(.assign "t1" (.new "review.SlotJoin$V1") false), (.call "review.SlotJoin$V1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "k"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.test "review.SlotJoin$V1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.assign "t2" (.new "review.SlotJoin$V2") false), (.call "review.SlotJoin$V2#<init>(I)V" [(.load (.local "t2")), (.load (.local "i"))] (some "exact")), (.assign "l1" (.load (.local "t2")) false), (.assign "x_1" (.load (.local "l1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoin#loopFirst(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.SlotJoin$V1") }, { name := "x", ty := (.cls "review.SlotJoin$V1") }, { name := "x_1", ty := (.cls "review.SlotJoin$N") }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := (.cls "review.SlotJoin$N") }, { name := "t2", ty := (.cls "review.SlotJoin$V2") }], body := [(.assign "t1" (.new "review.SlotJoin$V1") false), (.call "review.SlotJoin$V1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "k"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.test "review.SlotJoin$V1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.assign "s0" (.load (.local "x_1")) false)] [(.assign "t2" (.new "review.SlotJoin$V2") false), (.call "review.SlotJoin$V2#<init>(I)V" [(.load (.local "t2")), (.load (.local "i"))] (some "exact")), (.assign "s0" (.load (.local "t2")) false)]), (.assign "x_1" (.load (.local "s0")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoin#varThenIf(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.SlotJoin$V1") }, { name := "x", ty := (.cls "review.SlotJoin$V1") }, { name := "x_1", ty := (.cls "review.SlotJoin$N") }, { name := "t2", ty := (.cls "review.SlotJoin$V2") }, { name := "l1", ty := (.cls "review.SlotJoin$V2") }, { name := "s0", ty := .I }], body := [(.assign "t1" (.new "review.SlotJoin$V1") false), (.call "review.SlotJoin$V1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "x" (.load (.local "t1")) false), (.assign "x_1" (.load (.local "x")) false), (.ite (.cmp "icmpgt" (.load (.local "k")) (.const .I "5")) [(.assign "t2" (.new "review.SlotJoin$V2") false), (.call "review.SlotJoin$V2#<init>(I)V" [(.load (.local "t2")), (.load (.local "k"))] (some "exact")), (.assign "l1" (.load (.local "t2")) false), (.assign "x_1" (.load (.local "l1")) false)] []), (.ite (.cmp "icmpeq" (.test "review.SlotJoin$V1" (.load (.local "x_1"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoin$V1#<init>(I)V", params := [{ name := "this", ty := (.cls "review.SlotJoin$V1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.SlotJoin$V1" "a") (.load (.local "a"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotJoin$V2#<init>(I)V", params := [{ name := "this", ty := (.cls "review.SlotJoin$V2"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.SlotJoin$V2" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "review.SlotJoin$N", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review.SlotJoin$V1", "review.SlotJoin$V2"]) }, { name := "review.SlotJoin$V1", kind := "final", super := "review.SlotJoin$N", fields := [{ name := "a", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.SlotJoin$V2", kind := "final", super := "review.SlotJoin$N", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "ecc12e121b2aa02f20cc2b0e4c8ab4ddb8740beeec36838e7d4e2f341c6b28da"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.SlotJoin#ifElse(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotJoin#loopBack(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotJoin#loopFirst(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotJoin#varThenIf(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotJoin$V1#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SlotJoin$V2#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
