import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.A#<init>(I)V", params := [{ name := "this", ty := (.cls "review4e.A"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review4e.A" "x") (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.A#getX()I", params := [{ name := "this", ty := (.cls "review4e.A"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review4e.A" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.B#<init>()V", params := [{ name := "this", ty := (.cls "review4e.B"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#bump(Lreview4e/Q;)I", params := [{ name := "q", ty := (.cls "review4e.Q"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.Cnt") }, { name := "t2", ty := (.cls "review4e.Cnt") }, { name := "t3", ty := .I }, { name := "t4", ty := (.cls "review4e.Cnt") }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "q")), (.ite (.cmp "icmpeq" (.test "review4e.Cnt" (.load (.local "q"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.load (.local "q")) true), (.assign "t2" (.load (.local "q")) true), (.checkNonnull (.local "t2")), (.assign "t3" (.call "review4e.Cnt#getN()I" [(.load (.local "t2"))] (some "exact"))), (.checkNonnull (.local "t1")), (.call "review4e.Cnt#setN(I)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t3")) (.const .I "1"))] (some "exact")), (.assign "t4" (.load (.local "q")) true), (.checkNonnull (.local "t4")), (.assign "t5" (.call "review4e.Cnt#getN()I" [(.load (.local "t4"))] (some "exact"))), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#empty(Lreview4e/S;)I", params := [{ name := "s", ty := (.cls "review4e.S"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "r" (.const .I "0") false), (.ite (.cmp "icmpne" (.test "review4e.B" (.load (.local "s"))) (.const .I "0")) [(.assign "r" (.const .I "1") false)] []), (.ite (.cmp "icmpne" (.test "review4e.D" (.load (.local "s"))) (.const .I "0")) [(.assign "r" (.const .I "2") false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review4e.Boundary4eKt#fieldIs(Lreview4e/H;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#mid(Lreview4e/S;)I", params := [{ name := "s", ty := (.cls "review4e.S"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "review4e.M" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpeq" (.test "review4e.D" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "2") false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#retNode(Z)Lreview4e/S;", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.S"), nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t2", ty := (.cls "review4e.B") }, { name := "s0", ty := (.cls "review4e.S") }, { name := "t1", ty := (.cls "review4e.A") }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "t2" (.new "review4e.B") false), (.call "review4e.B#<init>()V" [(.load (.local "t2"))] (some "exact")), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.new "review4e.A") false), (.call "review4e.A#<init>(I)V" [(.load (.local "t1")), (.const .I "1")] (some "exact")), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#same(Lreview4e/S;)Lreview4e/S;", params := [{ name := "s", ty := (.cls "review4e.S"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.S"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#tag(Lreview4e/S;)I", params := [{ name := "s", ty := (.cls "review4e.S"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.A") }, { name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "t3", ty := (.cls "review4e.C") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpne" (.test "review4e.A" (.load (.local "s"))) (.const .I "0")) [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.call "review4e.A#getX()I" [(.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))] []), (.ite (.cmp "icmpeq" (.test "review4e.C" (.load (.local "s"))) (.const .I "0")) [(.ite (.cmp "icmpeq" (.test "review4e.B" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "-2") false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))] []), (.assign "t3" (.load (.local "s")) true), (.checkNonnull (.local "t3")), (.assign "t4" (.call "review4e.C#getY()I" [(.load (.local "t3"))] (some "exact"))), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#unbox(Lreview4e/H;)I", params := [{ name := "h", ty := (.cls "review4e.H"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.S") }, { name := "t", ty := (.cls "review4e.S") }, { name := "s0", ty := .I }, { name := "t2", ty := (.cls "review4e.A") }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.call "review4e.H#getS()Lreview4e/S;" [(.load (.local "h"))] (some "exact"))), (.assign "t" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "review4e.A" (.load (.local "t"))) (.const .I "0")) [(.ite (.cmp "icmpeq" (.test "review4e.D" (.load (.local "t"))) (.const .I "0")) [(.assign "s0" (.const .I "-3") false)] [(.assign "s0" (.const .I "-4") false)]), (.ret (some (.load (.local "s0"))))] []), (.assign "t2" (.load (.local "t")) true), (.checkNonnull (.local "t2")), (.assign "t3" (.call "review4e.A#getX()I" [(.load (.local "t2"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eKt#up(Lreview4e/A;)Lreview4e/S;", params := [{ name := "a", ty := (.cls "review4e.A"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.S"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.C#getY()I", params := [{ name := "this", ty := (.cls "review4e.C"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review4e.C" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Cnt#getN()I", params := [{ name := "this", ty := (.cls "review4e.Cnt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review4e.Cnt" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Cnt#setN(I)V", params := [{ name := "this", ty := (.cls "review4e.Cnt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review4e.Cnt" "n") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.H#getS()Lreview4e/S;", params := [{ name := "this", ty := (.cls "review4e.H"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.S"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.S") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review4e.H" "s")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.W#g()I", params := [{ name := "this", ty := (.cls "review4e.W"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.cls "review4e.WB") }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "review4e.WB" (.load (.local "this"))) (.const .I "0")) [(.assign "s0" (.const .I "7") false)] [(.assign "t1" (.load (.local "this")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.call "review4e.WB#getB()I" [(.load (.local "t1"))] (some "exact"))), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.WB#getB()I", params := [{ name := "this", ty := (.cls "review4e.WB"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review4e.WB" "b")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := [{ name := "review4e.A", kind := "final", super := "review4e.S", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.B", kind := "final", super := "review4e.S", fields := [], «sealed» := none }, { name := "review4e.C", kind := "final", super := "review4e.M", fields := [{ name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.Cnt", kind := "final", super := "review4e.Q", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.D", kind := "final", super := "review4e.M", fields := [], «sealed» := none }, { name := "review4e.Fix", kind := "final", super := "review4e.Q", fields := [{ name := "k", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.H", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := (.cls "review4e.S"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.M", kind := "abstract", super := "review4e.S", fields := [], «sealed» := (some ["review4e.C", "review4e.D"]) }, { name := "review4e.Q", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4e.Cnt", "review4e.Fix"]) }, { name := "review4e.S", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4e.A", "review4e.B", "review4e.M"]) }, { name := "review4e.W", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4e.WA", "review4e.WB"]) }, { name := "review4e.WA", kind := "final", super := "review4e.W", fields := [], «sealed» := none }, { name := "review4e.WB", kind := "final", super := "review4e.W", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "d26dffcc3bc6713d253cb11b10a426cb63ab264c7cf6ba30e18964efe6a4afd3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review4e.A#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.A#getX()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.B#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#bump(Lreview4e/Q;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#empty(Lreview4e/S;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#mid(Lreview4e/S;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#same(Lreview4e/S;)Lreview4e/S;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#tag(Lreview4e/S;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#unbox(Lreview4e/H;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eKt#up(Lreview4e/A;)Lreview4e/S;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.C#getY()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.Cnt#getN()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.Cnt#setN(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.H#getS()Lreview4e/S;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.W#g()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.WB#getB()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
