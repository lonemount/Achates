import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotStale#stale(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := (.cls "review.SlotStale$V2") }, { name := "s0", ty := (.cls "review.SlotStale$N") }, { name := "t1", ty := (.cls "review.SlotStale$V1") }, { name := "x", ty := (.cls "review.SlotStale$N") }, { name := "t3", ty := (.cls "review.SlotStale$V2") }, { name := "l1", ty := (.cls "review.SlotStale$V2") }, { name := "s0_1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.assign "t2" (.new "review.SlotStale$V2") false), (.call "review.SlotStale$V2#<init>(I)V" [(.load (.local "t2")), (.load (.local "k"))] (some "exact")), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.new "review.SlotStale$V1") false), (.call "review.SlotStale$V1#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.assign "s0" (.load (.local "t1")) false)]), (.assign "x" (.load (.local "s0")) false), (.ite (.cmp "icmpgt" (.load (.local "k")) (.const .I "5")) [(.assign "t3" (.new "review.SlotStale$V2") false), (.call "review.SlotStale$V2#<init>(I)V" [(.load (.local "t3")), (.load (.local "k"))] (some "exact")), (.assign "l1" (.load (.local "t3")) false), (.assign "x" (.load (.local "l1")) false)] []), (.ite (.cmp "icmpeq" (.test "review.SlotStale$V1" (.load (.local "x"))) (.const .I "0")) [(.assign "s0_1" (.const .I "0") false)] [(.assign "s0_1" (.const .I "1") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.SlotStale#staleCast(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.SlotStale#staleCastMixed(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotStale$V1#<init>(I)V", params := [{ name := "this", ty := (.cls "review.SlotStale$V1"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.SlotStale$V1" "a") (.load (.local "a"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SlotStale$V2#<init>(I)V", params := [{ name := "this", ty := (.cls "review.SlotStale$V2"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.SlotStale$V2" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "review.SlotStale$N", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review.SlotStale$V1", "review.SlotStale$V2"]) }, { name := "review.SlotStale$V1", kind := "final", super := "review.SlotStale$N", fields := [{ name := "a", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.SlotStale$V2", kind := "final", super := "review.SlotStale$N", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6f1e8a5ade227d77105423e68ac4e70670549d0fb4ba555fd3baf33129690a38"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.SlotStale#stale(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.SlotStale$V1#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SlotStale$V2#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
