import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#bump(Lreview4e/JQ;)I", params := [{ name := "q", ty := (.cls "review4e.JQ"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.JCnt") }, { name := "c", ty := (.cls "review4e.JCnt") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "review4e.JCnt" (.load (.local "q"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.load (.local "q")) true), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "review4e.JCnt" "n")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "review4e.JCnt" "n") (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "review4e.JCnt" "n")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#empty(Lreview4e/JS;)I", params := [{ name := "s", ty := (.cls "review4e.JS"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmpne" (.test "review4e.JB" (.load (.local "s"))) (.const .I "0")) [(.assign "r" (.const .I "1") false)] []), (.ite (.cmp "icmpne" (.test "review4e.JD" (.load (.local "s"))) (.const .I "0")) [(.assign "r" (.const .I "2") false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review4e.Boundary4eJ#fieldTwice(Lreview4e/JH;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#mid(Lreview4e/JS;)I", params := [{ name := "s", ty := (.cls "review4e.JS"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.test "review4e.JM" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpeq" (.test "review4e.JD" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "2") false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#retNode(Z)Lreview4e/JS;", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.JS"), nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t2", ty := (.cls "review4e.JB") }, { name := "s0", ty := (.cls "review4e.JS") }, { name := "t1", ty := (.cls "review4e.JA") }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "t2" (.new "review4e.JB") false), (.call "review4e.JB#<init>()V" [(.load (.local "t2"))] (some "exact")), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.new "review4e.JA") false), (.call "review4e.JA#<init>(I)V" [(.load (.local "t1")), (.const .I "1")] (some "exact")), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#same(Lreview4e/JS;)Lreview4e/JS;", params := [{ name := "s", ty := (.cls "review4e.JS"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.JS"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#tag(Lreview4e/JS;)I", params := [{ name := "s", ty := (.cls "review4e.JS"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.JA") }, { name := "a", ty := (.cls "review4e.JA") }, { name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "t3", ty := (.cls "review4e.JC") }, { name := "c", ty := (.cls "review4e.JC") }, { name := "t4", ty := .I }], body := [(.ite (.cmp "icmpne" (.test "review4e.JA" (.load (.local "s"))) (.const .I "0")) [(.assign "t1" (.load (.local "s")) true), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.assign "t2" (.load (.field (.local "a") "review4e.JA" "x")) false), (.ret (some (.load (.local "t2"))))] []), (.ite (.cmp "icmpeq" (.test "review4e.JC" (.load (.local "s"))) (.const .I "0")) [(.ite (.cmp "icmpeq" (.test "review4e.JB" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "-2") false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))] []), (.assign "t3" (.load (.local "s")) true), (.assign "c" (.load (.local "t3")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "review4e.JC" "y")) false), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#unbox(Lreview4e/JH;)I", params := [{ name := "h", ty := (.cls "review4e.JH"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review4e.JS") }, { name := "t", ty := (.cls "review4e.JS") }, { name := "s0", ty := .I }, { name := "t2", ty := (.cls "review4e.JA") }, { name := "a", ty := (.cls "review4e.JA") }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "review4e.JH" "s")) false), (.assign "t" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "review4e.JA" (.load (.local "t"))) (.const .I "0")) [(.ite (.cmp "icmpeq" (.test "review4e.JD" (.load (.local "t"))) (.const .I "0")) [(.assign "s0" (.const .I "-3") false)] [(.assign "s0" (.const .I "-4") false)]), (.ret (some (.load (.local "s0"))))] []), (.assign "t2" (.load (.local "t")) true), (.assign "a" (.load (.local "t2")) false), (.checkNonnull (.local "a")), (.assign "t3" (.load (.field (.local "a") "review4e.JA" "x")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.Boundary4eJ#up(Lreview4e/JA;)Lreview4e/JS;", params := [{ name := "a", ty := (.cls "review4e.JA"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review4e.JS"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.JA#<init>(I)V", params := [{ name := "this", ty := (.cls "review4e.JA"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review4e.JA" "x") (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.JB#<init>()V", params := [{ name := "this", ty := (.cls "review4e.JB"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review4e.JW#g()I", params := [{ name := "this", ty := (.cls "review4e.JW"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := (.cls "review4e.JW") }, { name := "s0", ty := .I }, { name := "t1", ty := (.cls "review4e.JWB") }, { name := "b", ty := (.cls "review4e.JWB") }, { name := "t2", ty := .I }], body := [(.assign "l2" (.load (.local "this")) false), (.ite (.cmp "icmpeq" (.test "review4e.JWB" (.load (.local "this"))) (.const .I "0")) [(.assign "s0" (.const .I "7") false)] [(.assign "t1" (.load (.local "l2")) true), (.assign "b" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "review4e.JWB" "b")) false), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "review4e.JA", kind := "final", super := "review4e.JS", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.JB", kind := "final", super := "review4e.JS", fields := [], «sealed» := none }, { name := "review4e.JC", kind := "final", super := "review4e.JM", fields := [{ name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.JCnt", kind := "final", super := "review4e.JQ", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.JD", kind := "final", super := "review4e.JM", fields := [], «sealed» := none }, { name := "review4e.JFix", kind := "final", super := "review4e.JQ", fields := [{ name := "k", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.JH", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := (.cls "review4e.JS"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review4e.JM", kind := "abstract", super := "review4e.JS", fields := [], «sealed» := (some ["review4e.JC", "review4e.JD"]) }, { name := "review4e.JQ", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4e.JCnt", "review4e.JFix"]) }, { name := "review4e.JS", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4e.JA", "review4e.JB", "review4e.JM"]) }, { name := "review4e.JW", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["review4e.JWA", "review4e.JWB"]) }, { name := "review4e.JWA", kind := "final", super := "review4e.JW", fields := [], «sealed» := none }, { name := "review4e.JWB", kind := "final", super := "review4e.JW", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "44be5cf763edbd5cc1325ebc8c83fa3b4486ebcc8234dac94ac3e86274be05dc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review4e.Boundary4eJ#bump(Lreview4e/JQ;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eJ#empty(Lreview4e/JS;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eJ#mid(Lreview4e/JS;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eJ#same(Lreview4e/JS;)Lreview4e/JS;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eJ#tag(Lreview4e/JS;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eJ#unbox(Lreview4e/JH;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.Boundary4eJ#up(Lreview4e/JA;)Lreview4e/JS;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review4e.JA#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.JB#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review4e.JW#g()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
