import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.JOneA#f()I", params := [{ name := "this", ty := (.cls "review4erj.JOneA"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review4erj.JOneA" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.JS#<init>()V", params := [{ name := "this", ty := (.cls "review4erj.JS"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.JS#k(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.JW#a()I", params := [{ name := "this", ty := (.cls "review4erj.JW"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "review4erj.JW#b()I" [(.load (.local "this"))] (some "cha"))), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.JW#b()I", params := [{ name := "this", ty := (.cls "review4erj.JW"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := (.cls "review4erj.JW") }, { name := "s0", ty := .I }, { name := "t1", ty := (.cls "review4erj.JWB") }, { name := "x", ty := (.cls "review4erj.JWB") }, { name := "t2", ty := .I }], body := [(.assign "l2" (.load (.local "this")) false), (.ite (.cmp "icmpeq" (.test "review4erj.JWB" (.load (.local "this"))) (.const .I "0")) [(.assign "s0" (.const .I "7") false)] [(.assign "t1" (.load (.local "l2")) true), (.assign "x" (.load (.local "t1")) false), (.checkNonnull (.local "x")), (.assign "t2" (.load (.field (.local "x") "review4erj.JWB" "q")) false), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I", params := [{ name := "w", ty := (.cls "review4erj.JW"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "w")), (.assign "t1" (.call "review4erj.JW#b()I" [(.load (.local "w"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.Round4eJ#callOne(Lreview4erj/JOne;)I", params := [{ name := "o", ty := (.cls "review4erj.JOne"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.call "review4erj.JOneA#f()I" [(.load (.local "o"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I", params := [{ name := "w", ty := (.cls "review4erj.JW"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "w")), (.assign "t1" (.call "review4erj.JW#a()I" [(.load (.local "w"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I", params := [{ name := "h", ty := (.cls "review4erj.JHM"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4erj.JM") }, { name := "m", ty := (.cls "review4erj.JM") }, { name := "t2", ty := (.cls "review4erj.JC") }, { name := "c", ty := (.cls "review4erj.JC") }, { name := "t3", ty := (.cls "review4erj.JT") }, { name := "t", ty := (.cls "review4erj.JT") }, { name := "t4", ty := (.cls "review4erj.JTC") }, { name := "tc", ty := (.cls "review4erj.JTC") }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "review4erj.JHM" "m")) false), (.assign "m" (.load (.local "t1")) false), (.ite (.cmp "icmpne" (.test "review4erj.JC" (.load (.local "m"))) (.const .I "0")) [(.assign "t2" (.load (.local "m")) true), (.assign "c" (.load (.local "t2")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "review4erj.JC" "t")) false), (.assign "t" (.load (.local "t3")) false), (.ite (.cmp "icmpne" (.test "review4erj.JTC" (.load (.local "t"))) (.const .I "0")) [(.assign "t4" (.load (.local "t")) true), (.assign "tc" (.load (.local "t4")) false), (.checkNonnull (.local "tc")), (.assign "t5" (.load (.field (.local "tc") "review4erj.JTC" "n")) false), (.checkNonnull (.local "tc")), (.store (.field (.local "tc") "review4erj.JTC" "n") (.binop "isub" (.load (.local "t5")) (.const .I "1"))), (.checkNonnull (.local "tc")), (.assign "t6" (.load (.field (.local "tc") "review4erj.JTC" "n")) false), (.ret (some (.load (.local "t6"))))] [])] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I", params := [{ name := "h", ty := (.cls "review4erj.JH"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4erj.JS") }, { name := "s", ty := (.cls "review4erj.JS") }, { name := "t2", ty := (.cls "review4erj.JA") }, { name := "a", ty := (.cls "review4erj.JA") }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "review4erj.JH" "s")) false), (.assign "s" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "review4erj.JA" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t2" (.load (.local "s")) true), (.assign "a" (.load (.local "t2")) false), (.checkNonnull (.local "a")), (.assign "t3" (.load (.field (.local "a") "review4erj.JA" "w")) false), (.call "review4erj.Round4eJ#wr([I)V" [(.load (.local "t3"))] none), (.checkNonnull (.local "a")), (.assign "t4" (.load (.field (.local "a") "review4erj.JA" "w")) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.const .I "0")), (.assign "t5" (.load (.elem (.local "t4") (.const .I "0"))) false), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4erj.Round4eJ#wr([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := [{ name := "review4erj.JA", kind := "final", super := "review4erj.JS", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4erj.JB", kind := "final", super := "review4erj.JS", fields := [], «sealed» := none }, { name := "review4erj.JC", kind := "final", super := "review4erj.JM", fields := [{ name := "t", ty := (.cls "review4erj.JT"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4erj.JD", kind := "final", super := "review4erj.JM", fields := [], «sealed» := none }, { name := "review4erj.JH", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := (.cls "review4erj.JS"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4erj.JHM", kind := "final", super := "java.lang.Object", fields := [{ name := "m", ty := (.cls "review4erj.JM"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4erj.JM", kind := "abstract", super := "review4erj.JS", fields := [], «sealed» := (some ["review4erj.JC", "review4erj.JD"]) }, { name := "review4erj.JOne", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4erj.JOneA"]) }, { name := "review4erj.JOneA", kind := "final", super := "review4erj.JOne", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4erj.JS", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4erj.JA", "review4erj.JB", "review4erj.JM"]) }, { name := "review4erj.JT", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4erj.JTC", "review4erj.JTE"]) }, { name := "review4erj.JTC", kind := "final", super := "review4erj.JT", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4erj.JTE", kind := "final", super := "review4erj.JT", fields := [], «sealed» := none }, { name := "review4erj.JW", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4erj.JWA", "review4erj.JWB"]) }, { name := "review4erj.JWA", kind := "final", super := "review4erj.JW", fields := [], «sealed» := none }, { name := "review4erj.JWB", kind := "final", super := "review4erj.JW", fields := [{ name := "q", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "895b388a37880fc3cb6ae7927911a2a76c2bbe3f868d3179f5d46f31e0b340ba"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review4erj.JOneA#f()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review4erj.JS#k(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review4erj.JW#a()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4erj.JW#b()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4erj.Round4eJ#callChain(Lreview4erj/JW;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4erj.Round4eJ#wr([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
