import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#<init>(IJ)V", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "v") (.load (.local "v"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "w") (.load (.local "w"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#component1()I", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Cell" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#component2()J", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Cell" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#copy$default(Lspec/Cell;IJILjava/lang/Object;)Lspec/Cell;", params := [{ name := "p0", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "spec.Cell"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := (.cls "spec.Cell") }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Cell" "v")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "spec.Cell" "w")) false), (.assign "p2" (.load (.local "t2")) false)] []), (.checkNonnull (.local "p0")), (.assign "t3" (.call "spec.Cell#copy(IJ)Lspec/Cell;" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#copy(IJ)Lspec/Cell;", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Cell"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Cell") }], body := [(.assign "t1" (.new "spec.Cell") false), (.call "spec.Cell#<init>(IJ)V" [(.load (.local "t1")), (.load (.local "v")), (.load (.local "w"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Cell#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#getV()I", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Cell" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#getW()J", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Cell" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Cell#hashCode()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Long#hashCode(J)I") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#setV(I)V", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "v") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#setW(J)V", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "w") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Cell#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#bump(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "spec.Cell#getV()I" [(.load (.local "c"))] (some "exact"))), (.checkNonnull (.local "c")), (.call "spec.Cell#setV(I)V" [(.load (.local "c")), (.binop "iadd" (.load (.local "t1")) (.const .I "1"))] (some "exact")), (.checkNonnull (.local "c")), (.assign "t2" (.call "spec.Cell#getW()J" [(.load (.local "c"))] (some "exact"))), (.checkNonnull (.local "c")), (.call "spec.Cell#setW(J)V" [(.load (.local "c")), (.binop "lmul" (.load (.local "t2")) (.conv "i2l" (.const .I "2")))] (some "exact")), (.checkNonnull (.local "c")), (.assign "t3" (.call "spec.Cell#getV()I" [(.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.KtDataClassKt#hashOf(Lspec/Pt;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.Pt#hashCode()I") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#mid(Lspec/Seg;)I", params := [{ name := "s", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Pt") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.call "spec.Seg#getA()Lspec/Pt;" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "t1")), (.assign "t2" (.call "spec.Pt#getX()I" [(.load (.local "t1"))] (some "exact"))), (.checkNonnull (.local "s")), (.assign "t3" (.call "spec.Seg#getB()Lspec/Pt;" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "t3")), (.assign "t4" (.call "spec.Pt#getX()I" [(.load (.local "t3"))] (some "exact"))), (.checkDivisor (.const .I "2")), (.ret (some (.binop "idiv" (.binop "iadd" (.load (.local "t2")) (.load (.local "t4"))) (.const .I "2"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#mkPt(II)Lspec/Pt;", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }], body := [(.assign "t1" (.new "spec.Pt") false), (.call "spec.Pt#<init>(II)V" [(.load (.local "t1")), (.load (.local "x")), (.load (.local "y"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#mkWide(I)Lspec/Wide;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Wide"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Wide") }, { name := "s0", ty := (.cls "spec.Wide") }, { name := "s1", ty := (.cls "spec.Wide") }, { name := "s2", ty := .I }, { name := "s3", ty := .J }, { name := "s4", ty := .I }], body := [(.assign "t1" (.new "spec.Wide") false), (.assign "s0" (.load (.local "t1")) false), (.assign "s1" (.load (.local "t1")) false), (.assign "s2" (.load (.local "n")) false), (.assign "s3" (.binop "lshl" (.conv "i2l" (.load (.local "n"))) (.const .I "32")) false), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "s4" (.const .I "0") false)] [(.assign "s4" (.const .I "1") false)]), (.call "spec.Wide#<init>(IJZBSC)V" [(.load (.local "s1")), (.load (.local "s2")), (.load (.local "s3")), (.load (.local "s4")), (.conv "i2b" (.load (.local "n"))), (.conv "i2s" (.load (.local "n"))), (.const .I "120")] (some "exact")), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.KtDataClassKt#same(Lspec/Pt;Lspec/Pt;)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z") }])

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.KtDataClassKt#shown(Lspec/Pt;)Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Pt#toString()Ljava/lang/String;") }])

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#span(Lspec/Seg;)Lspec/Pt;", params := [{ name := "s", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }, { name := "t2", ty := (.cls "spec.Pt") }, { name := "t3", ty := .I }, { name := "t4", ty := (.cls "spec.Pt") }, { name := "t5", ty := .I }, { name := "t6", ty := (.cls "spec.Pt") }, { name := "t7", ty := .I }, { name := "t8", ty := (.cls "spec.Pt") }, { name := "t9", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.new "spec.Pt") false), (.checkNonnull (.local "s")), (.assign "t2" (.call "spec.Seg#getB()Lspec/Pt;" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "t2")), (.assign "t3" (.call "spec.Pt#getX()I" [(.load (.local "t2"))] (some "exact"))), (.checkNonnull (.local "s")), (.assign "t4" (.call "spec.Seg#getA()Lspec/Pt;" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "t4")), (.assign "t5" (.call "spec.Pt#getX()I" [(.load (.local "t4"))] (some "exact"))), (.checkNonnull (.local "s")), (.assign "t6" (.call "spec.Seg#getB()Lspec/Pt;" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "t6")), (.assign "t7" (.call "spec.Pt#getY()I" [(.load (.local "t6"))] (some "exact"))), (.checkNonnull (.local "s")), (.assign "t8" (.call "spec.Seg#getA()Lspec/Pt;" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "t8")), (.assign "t9" (.call "spec.Pt#getY()I" [(.load (.local "t8"))] (some "exact"))), (.call "spec.Pt#<init>(II)V" [(.load (.local "t1")), (.binop "isub" (.load (.local "t3")) (.load (.local "t5"))), (.binop "isub" (.load (.local "t7")) (.load (.local "t9")))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#sumPt(Lspec/Pt;)I", params := [{ name := "p", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "spec.Pt#getX()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "p")), (.assign "t2" (.call "spec.Pt#getY()I" [(.load (.local "p"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtDataClassKt#tagHash(Lspec/Tagged;)I", params := [{ name := "t", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.assign "t1" (.call "spec.Tagged#hashCode()I" [(.load (.local "t"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Pt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Pt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#component1()I", params := [{ name := "this", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Pt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#component2()I", params := [{ name := "this", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Pt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#copy$default(Lspec/Pt;IIILjava/lang/Object;)Lspec/Pt;", params := [{ name := "p0", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Pt") }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Pt" "x")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "spec.Pt" "y")) false), (.assign "p2" (.load (.local "t2")) false)] []), (.checkNonnull (.local "p0")), (.assign "t3" (.call "spec.Pt#copy(II)Lspec/Pt;" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#copy(II)Lspec/Pt;", params := [{ name := "this", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }], body := [(.assign "t1" (.new "spec.Pt") false), (.call "spec.Pt#<init>(II)V" [(.load (.local "t1")), (.load (.local "x")), (.load (.local "y"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Pt#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#getX()I", params := [{ name := "this", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Pt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Pt#getY()I", params := [{ name := "this", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Pt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method30» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Pt#hashCode()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }])

def «#method31» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Pt#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method32» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#<init>(Lspec/Pt;Lspec/Pt;)V", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Seg" "a") (.load (.local "a"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Seg" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def «#method33» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#component1()Lspec/Pt;", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Seg" "a")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method34» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#component2()Lspec/Pt;", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Seg" "b")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method35» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#copy$default(Lspec/Seg;Lspec/Pt;Lspec/Pt;ILjava/lang/Object;)Lspec/Seg;", params := [{ name := "p0", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "spec.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }, { name := "t2", ty := (.cls "spec.Pt") }, { name := "t3", ty := (.cls "spec.Seg") }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Seg" "a")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "spec.Seg" "b")) false), (.assign "p2" (.load (.local "t2")) false)] []), (.checkNonnull (.local "p0")), (.assign "t3" (.call "spec.Seg#copy(Lspec/Pt;Lspec/Pt;)Lspec/Seg;" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method36» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#copy(Lspec/Pt;Lspec/Pt;)Lspec/Seg;", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Seg"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Seg") }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t1" (.new "spec.Seg") false), (.call "spec.Seg#<init>(Lspec/Pt;Lspec/Pt;)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method37» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Seg#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z") }])

def «#method38» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#getA()Lspec/Pt;", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Seg" "a")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method39» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Seg#getB()Lspec/Pt;", params := [{ name := "this", ty := (.cls "spec.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Pt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Pt") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Seg" "b")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method40» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Seg#hashCode()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.Pt#hashCode()I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Pt#hashCode()I") }])

def «#method41» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Seg#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method42» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tagged#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }, { name := "tag", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tagged" "tag") (.load (.local "tag"))), (.ret none)], outlines := [] })

def «#method43» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tagged#component1()I", params := [{ name := "this", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Tagged" "tag")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method44» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tagged#copy$default(Lspec/Tagged;IILjava/lang/Object;)Lspec/Tagged;", params := [{ name := "p0", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "spec.Tagged"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.cls "spec.Tagged") }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Tagged" "tag")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.checkNonnull (.local "p0")), (.assign "t2" (.call "spec.Tagged#copy(I)Lspec/Tagged;" [(.load (.local "p0")), (.load (.local "p1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method45» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tagged#copy(I)Lspec/Tagged;", params := [{ name := "this", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }, { name := "tag", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Tagged"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Tagged") }], body := [(.assign "t1" (.new "spec.Tagged") false), (.call "spec.Tagged#<init>(I)V" [(.load (.local "t1")), (.load (.local "tag"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method46» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Tagged#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method47» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tagged#getTag()I", params := [{ name := "this", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Tagged" "tag")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method48» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tagged#hashCode()I", params := [{ name := "this", ty := (.cls "spec.Tagged"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Tagged" "tag")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method49» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Tagged#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method50» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#<init>(IJZBSC)V", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "ok", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "ok_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }], body := [(.assign "ok_1" (.conv "ofBool" (.load (.local "ok"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "n") (.load (.local "n"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "f") (.load (.local "f"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "ok") (.load (.local "ok_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "b") (.load (.local "b_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "s") (.load (.local "s_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "c") (.load (.local "c_1"))), (.ret none)], outlines := [] })

def «#method51» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#component1()I", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method52» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#component2()J", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "f")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method53» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#component3()Z", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "ok")) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method54» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#component4()B", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "b")) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method55» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#component5()S", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "s")) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method56» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#component6()C", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "c")) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method57» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#copy$default(Lspec/Wide;IJZBSCILjava/lang/Object;)Lspec/Wide;", params := [{ name := "p0", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "p5", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "p6", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "p7", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p8", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "spec.Wide"), nullable := false, unsigned := false }, locals := [{ name := "p3_1", ty := .I }, { name := "p4_1", ty := .I }, { name := "p5_1", ty := .I }, { name := "p6_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .J }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := (.cls "spec.Wide") }], body := [(.assign "p3_1" (.conv "ofBool" (.load (.local "p3"))) false), (.assign "p4_1" (.conv "ofByte" (.load (.local "p4"))) false), (.assign "p5_1" (.conv "ofShort" (.load (.local "p5"))) false), (.assign "p6_1" (.conv "ofChar" (.load (.local "p6"))) false), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p7")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Wide" "n")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p7")) (.const .I "2")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "spec.Wide" "f")) false), (.assign "p2" (.load (.local "t2")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p7")) (.const .I "4")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t3" (.load (.field (.local "p0") "spec.Wide" "ok")) false), (.assign "p3_1" (.load (.local "t3")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p7")) (.const .I "8")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t4" (.load (.field (.local "p0") "spec.Wide" "b")) false), (.assign "p4_1" (.load (.local "t4")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p7")) (.const .I "16")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t5" (.load (.field (.local "p0") "spec.Wide" "s")) false), (.assign "p5_1" (.load (.local "t5")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p7")) (.const .I "32")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t6" (.load (.field (.local "p0") "spec.Wide" "c")) false), (.assign "p6_1" (.load (.local "t6")) false)] []), (.checkNonnull (.local "p0")), (.assign "t7" (.call "spec.Wide#copy(IJZBSC)Lspec/Wide;" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2")), (.load (.local "p3_1")), (.load (.local "p4_1")), (.load (.local "p5_1")), (.load (.local "p6_1"))] (some "exact"))), (.ret (some (.load (.local "t7"))))], outlines := [] })

def «#method58» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#copy(IJZBSC)Lspec/Wide;", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "ok", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Wide"), nullable := false, unsigned := false }, locals := [{ name := "ok_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }, { name := "t1", ty := (.cls "spec.Wide") }], body := [(.assign "ok_1" (.conv "ofBool" (.load (.local "ok"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.new "spec.Wide") false), (.call "spec.Wide#<init>(IJZBSC)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "f")), (.load (.local "ok_1")), (.load (.local "b_1")), (.load (.local "s_1")), (.load (.local "c_1"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method59» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Wide#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method60» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#getB()B", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "b")) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method61» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#getC()C", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "c")) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method62» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#getF()J", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "f")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method63» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#getN()I", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method64» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#getOk()Z", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "ok")) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method65» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#getS()S", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Wide" "s")) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method66» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Wide#hashCode()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Long#hashCode(J)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Boolean#hashCode(Z)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Byte#hashCode(B)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Short#hashCode(S)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Character#hashCode(C)I") }])

def «#method67» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Wide#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29», «#method30», «#method31», «#method32», «#method33», «#method34», «#method35», «#method36», «#method37», «#method38», «#method39», «#method40», «#method41», «#method42», «#method43», «#method44», «#method45», «#method46», «#method47», «#method48», «#method49», «#method50», «#method51», «#method52», «#method53», «#method54», «#method55», «#method56», «#method57», «#method58», «#method59», «#method60», «#method61», «#method62», «#method63», «#method64», «#method65», «#method66», «#method67»]
  classes := [{ name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := (.cls "spec.Pt"), isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := (.cls "spec.Pt"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Tagged", kind := "final", super := "java.lang.Object", fields := [{ name := "tag", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Wide", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "f", ty := .J, isFinal := true, nullable := false, unsigned := false }, { name := "ok", ty := .Z, isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := .B, isFinal := true, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := true, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "01ff1eb596e5ae3da7c7e56bcb5c6f43dcdf388da1385953a805152917b55c0f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Cell#<init>(IJ)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#component2()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#copy(IJ)Lspec/Cell;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#getV()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#getW()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#setV(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#setW(J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtDataClassKt#bump(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtDataClassKt#mid(Lspec/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtDataClassKt#mkPt(II)Lspec/Pt;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtDataClassKt#mkWide(I)Lspec/Wide;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtDataClassKt#span(Lspec/Seg;)Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtDataClassKt#sumPt(Lspec/Pt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#component2()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#copy(II)Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#getX()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#getY()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#<init>(Lspec/Pt;Lspec/Pt;)V", [], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#component1()Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#component2()Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#copy(Lspec/Pt;Lspec/Pt;)Lspec/Seg;", [], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#getA()Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Seg#getB()Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tagged#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tagged#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tagged#copy(I)Lspec/Tagged;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tagged#getTag()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#<init>(IJZBSC)V", [], [(.inRange 3), (.inRange 4), (.inRange 5), (.inRange 6), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#component2()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#component3()Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#component4()B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#component5()S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#component6()C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#copy(IJZBSC)Lspec/Wide;", [], [(.nonnull 0), (.unshared 0), (.inRange 3), (.inRange 4), (.inRange 5), (.inRange 6), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#getB()B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#getC()C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#getF()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#getN()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#getOk()Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#getS()S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

def helpers : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Cell#copy$default(Lspec/Cell;IJILjava/lang/Object;)Lspec/Cell;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Pt#copy$default(Lspec/Pt;IIILjava/lang/Object;)Lspec/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tagged#copy$default(Lspec/Tagged;IILjava/lang/Object;)Lspec/Tagged;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#copy$default(Lspec/Wide;IJZBSCILjava/lang/Object;)Lspec/Wide;", [], [(.nonnull 0), (.unshared 0), (.inRange 3), (.inRange 4), (.inRange 5), (.inRange 6), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
