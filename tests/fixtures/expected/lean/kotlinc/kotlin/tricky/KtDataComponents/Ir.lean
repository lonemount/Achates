import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Cell#component1()I", params := [{ name := "this", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Cell" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Cell#component2()J", params := [{ name := "this", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Cell" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Cell#getV()I", params := [{ name := "this", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Cell" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Cell#setV(I)V", params := [{ name := "this", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Cell" "v") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Cell#setW(J)V", params := [{ name := "this", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Cell" "w") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#asValues(Ltricky/Seg;)I", params := [{ name := "s", ty := (.cls "tricky.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Pt") }, { name := "a", ty := (.cls "tricky.Pt") }, { name := "t2", ty := (.cls "tricky.Pt") }, { name := "b", ty := (.cls "tricky.Pt") }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.call "tricky.Seg#component1()Ltricky/Pt;" [(.load (.local "s"))] (some "exact"))), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "s")), (.assign "t2" (.call "tricky.Seg#component2()Ltricky/Pt;" [(.load (.local "s"))] (some "exact"))), (.assign "b" (.load (.local "t2")) false), (.checkNonnull (.local "a")), (.assign "t3" (.call "tricky.Pt#getX()I" [(.load (.local "a"))] (some "exact"))), (.checkNonnull (.local "b")), (.assign "t4" (.call "tricky.Pt#getY()I" [(.load (.local "b"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#cellParts(Ltricky/Cell;)J", params := [{ name := "c", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "v", ty := .I }, { name := "t2", ty := .J }, { name := "w", ty := .J }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "tricky.Cell#component1()I" [(.load (.local "c"))] (some "exact"))), (.assign "v" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.call "tricky.Cell#component2()J" [(.load (.local "c"))] (some "exact"))), (.assign "w" (.load (.local "t2")) false), (.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "v"))) (.load (.local "w")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#cellWriteAfter(Ltricky/Cell;)I", params := [{ name := "c", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "v", ty := .I }, { name := "t2", ty := .J }, { name := "w", ty := .J }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "tricky.Cell#component1()I" [(.load (.local "c"))] (some "exact"))), (.assign "v" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.call "tricky.Cell#component2()J" [(.load (.local "c"))] (some "exact"))), (.assign "w" (.load (.local "t2")) false), (.checkNonnull (.local "c")), (.call "tricky.Cell#setV(I)V" [(.load (.local "c")), (.binop "iadd" (.load (.local "v")) (.const .I "1"))] (some "exact")), (.checkNonnull (.local "c")), (.call "tricky.Cell#setW(J)V" [(.load (.local "c")), (.binop "lmul" (.load (.local "w")) (.conv "i2l" (.const .I "2")))] (some "exact")), (.checkNonnull (.local "c")), (.assign "t3" (.call "tricky.Cell#getV()I" [(.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#destruct(Ltricky/Pt;)I", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }, { name := "y", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "tricky.Pt#component1()I" [(.load (.local "p"))] (some "exact"))), (.assign "x" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.call "tricky.Pt#component2()I" [(.load (.local "p"))] (some "exact"))), (.assign "y" (.load (.local "t2")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "10")) (.load (.local "y")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#explicit(Ltricky/Pt;)I", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "tricky.Pt#component1()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t2" (.call "tricky.Pt#component2()I" [(.load (.local "p"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#firstOnly(Ltricky/Pt;)I", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "x", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "tricky.Pt#component1()I" [(.load (.local "p"))] (some "exact"))), (.assign "x" (.load (.local "t1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#fromCall(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Pt") }, { name := "l1", ty := (.cls "tricky.Pt") }, { name := "t2", ty := .I }, { name := "a", ty := .I }, { name := "t3", ty := .I }, { name := "b", ty := .I }], body := [(.assign "t1" (.new "tricky.Pt") false), (.call "tricky.Pt#<init>(II)V" [(.load (.local "t1")), (.load (.local "x")), (.binop "imul" (.load (.local "x")) (.const .I "2"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.call "tricky.Pt#component1()I" [(.load (.local "l1"))] (some "exact"))), (.assign "a" (.load (.local "t2")) false), (.checkNonnull (.local "l1")), (.assign "t3" (.call "tricky.Pt#component2()I" [(.load (.local "l1"))] (some "exact"))), (.assign "b" (.load (.local "t3")) false), (.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#inLoop(Ltricky/Pt;I)I", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }, { name := "y", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "p")), (.assign "t1" (.call "tricky.Pt#component1()I" [(.load (.local "p"))] (some "exact"))), (.assign "x" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.call "tricky.Pt#component2()I" [(.load (.local "p"))] (some "exact"))), (.assign "y" (.load (.local "t2")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.binop "imul" (.load (.local "x")) (.load (.local "i"))) (.load (.local "y")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#letDestruct(Ltricky/Pt;)I", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := (.cls "tricky.Pt") }, { name := "_i_a__let_KtDataComponentsKt_letDestruct_1", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }, { name := "y", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "l1" (.load (.local "p")) false), (.assign "_i_a__let_KtDataComponentsKt_letDestruct_1" (.const .I "0") false), (.checkNonnull (.local "l1")), (.assign "t1" (.call "tricky.Pt#component1()I" [(.load (.local "l1"))] (some "exact"))), (.assign "x" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.call "tricky.Pt#component2()I" [(.load (.local "l1"))] (some "exact"))), (.assign "y" (.load (.local "t2")) false), (.ret (some (.binop "isub" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#nested(Ltricky/Seg;)I", params := [{ name := "s", ty := (.cls "tricky.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Pt") }, { name := "a", ty := (.cls "tricky.Pt") }, { name := "t2", ty := (.cls "tricky.Pt") }, { name := "b", ty := (.cls "tricky.Pt") }, { name := "t3", ty := .I }, { name := "x1", ty := .I }, { name := "t4", ty := .I }, { name := "y1", ty := .I }, { name := "t5", ty := .I }, { name := "x2", ty := .I }, { name := "t6", ty := .I }, { name := "y2", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.call "tricky.Seg#component1()Ltricky/Pt;" [(.load (.local "s"))] (some "exact"))), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "s")), (.assign "t2" (.call "tricky.Seg#component2()Ltricky/Pt;" [(.load (.local "s"))] (some "exact"))), (.assign "b" (.load (.local "t2")) false), (.checkNonnull (.local "a")), (.assign "t3" (.call "tricky.Pt#component1()I" [(.load (.local "a"))] (some "exact"))), (.assign "x1" (.load (.local "t3")) false), (.checkNonnull (.local "a")), (.assign "t4" (.call "tricky.Pt#component2()I" [(.load (.local "a"))] (some "exact"))), (.assign "y1" (.load (.local "t4")) false), (.checkNonnull (.local "b")), (.assign "t5" (.call "tricky.Pt#component1()I" [(.load (.local "b"))] (some "exact"))), (.assign "x2" (.load (.local "t5")) false), (.checkNonnull (.local "b")), (.assign "t6" (.call "tricky.Pt#component2()I" [(.load (.local "b"))] (some "exact"))), (.assign "y2" (.load (.local "t6")) false), (.ret (some (.binop "imul" (.binop "isub" (.load (.local "x2")) (.load (.local "x1"))) (.binop "isub" (.load (.local "y2")) (.load (.local "y1"))))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#secondOnly(Ltricky/Pt;)I", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "y", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "tricky.Pt#component2()I" [(.load (.local "p"))] (some "exact"))), (.assign "y" (.load (.local "t1")) false), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#swapPair(Ltricky/Pt;)Ltricky/Pt;", params := [{ name := "p", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }, { name := "y", ty := .I }, { name := "t3", ty := (.cls "tricky.Pt") }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "tricky.Pt#component1()I" [(.load (.local "p"))] (some "exact"))), (.assign "x" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.call "tricky.Pt#component2()I" [(.load (.local "p"))] (some "exact"))), (.assign "y" (.load (.local "t2")) false), (.assign "t3" (.new "tricky.Pt") false), (.call "tricky.Pt#<init>(II)V" [(.load (.local "t3")), (.load (.local "y")), (.load (.local "x"))] (some "exact")), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDataComponentsKt#triple(Ltricky/Tri;)J", params := [{ name := "t", ty := (.cls "tricky.Tri"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "a", ty := .I }, { name := "t2", ty := .J }, { name := "b", ty := .J }, { name := "t3", ty := .I }, { name := "c", ty := .I }, { name := "s0", ty := .J }], body := [(.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.assign "t1" (.call "tricky.Tri#component1()I" [(.load (.local "t"))] (some "exact"))), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.assign "t2" (.call "tricky.Tri#component2()J" [(.load (.local "t"))] (some "exact"))), (.assign "b" (.load (.local "t2")) false), (.checkNonnull (.local "t")), (.assign "t3" (.call "tricky.Tri#component3()Z" [(.load (.local "t"))] (some "exact"))), (.assign "c" (.load (.local "t3")) false), (.ite (.cmp "icmpeq" (.load (.local "c")) (.const .I "0")) [(.assign "s0" (.binop "lsub" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) false)] [(.assign "s0" (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Pt#<init>(II)V", params := [{ name := "this", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Pt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Pt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Pt#component1()I", params := [{ name := "this", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Pt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Pt#component2()I", params := [{ name := "this", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Pt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Pt#getX()I", params := [{ name := "this", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Pt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Pt#getY()I", params := [{ name := "this", ty := (.cls "tricky.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Pt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Seg#component1()Ltricky/Pt;", params := [{ name := "this", ty := (.cls "tricky.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Pt") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Seg" "a")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Seg#component2()Ltricky/Pt;", params := [{ name := "this", ty := (.cls "tricky.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Pt") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Seg" "b")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Tri#component1()I", params := [{ name := "this", ty := (.cls "tricky.Tri"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Tri" "a")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Tri#component2()J", params := [{ name := "this", ty := (.cls "tricky.Tri"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Tri" "b")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Tri#component3()Z", params := [{ name := "this", ty := (.cls "tricky.Tri"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.Tri" "c")) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27»]
  classes := [{ name := "tricky.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := (.cls "tricky.Pt"), isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := (.cls "tricky.Pt"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Tri", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := .J, isFinal := true, nullable := false, unsigned := false }, { name := "c", ty := .Z, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "33dde6c13cda280d2fb3dffa17f33de17066c90ec7cadaf5e83fc052988336bb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.Cell#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Cell#component2()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Cell#getV()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Cell#setV(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Cell#setW(J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#asValues(Ltricky/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#cellParts(Ltricky/Cell;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#cellWriteAfter(Ltricky/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#destruct(Ltricky/Pt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#explicit(Ltricky/Pt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#firstOnly(Ltricky/Pt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#fromCall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#inLoop(Ltricky/Pt;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#letDestruct(Ltricky/Pt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#nested(Ltricky/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#secondOnly(Ltricky/Pt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#swapPair(Ltricky/Pt;)Ltricky/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDataComponentsKt#triple(Ltricky/Tri;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Pt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Pt#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Pt#component2()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Pt#getX()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Pt#getY()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Seg#component1()Ltricky/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Seg#component2()Ltricky/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Tri#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Tri#component2()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Tri#component3()Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
