import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRBox#<init>()V", params := [{ name := "this", ty := (.cls "review.KRBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRBox" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRBox#getW()[I", params := [{ name := "this", ty := (.cls "review.KRBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KRBox" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRBox#getX()I", params := [{ name := "this", ty := (.cls "review.KRBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KRBox" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRBox#setW([I)V", params := [{ name := "this", ty := (.cls "review.KRBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "_set___")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRBox" "w") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRHold#<init>()V", params := [{ name := "this", ty := (.cls "review.KRHold"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRHold#setP(Lreview/KRPt;)V", params := [{ name := "this", ty := (.cls "review.KRHold"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := (.cls "review.KRPt"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRHold" "p") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRLate#<init>()V", params := [{ name := "this", ty := (.cls "review.KRLate"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KROpen#<init>(I)V", params := [{ name := "this", ty := (.cls "review.KROpen"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KROpen" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KROpen#getN()I", params := [{ name := "this", ty := (.cls "review.KROpen"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KROpen" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRPair#<init>(II)V", params := [{ name := "this", ty := (.cls "review.KRPair"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRPair" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRPair" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRPair#copy$default(Lreview/KRPair;IIILjava/lang/Object;)Lreview/KRPair;", params := [{ name := "p0", ty := (.cls "review.KRPair"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := (.cls "review.KRPair"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "review.KRPair") }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "1")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "review.KRPair" "x")) false), (.assign "p1" (.load (.local "t1")) false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "review.KRPair" "y")) false), (.assign "p2" (.load (.local "t2")) false)] []), (.checkNonnull (.local "p0")), (.assign "t3" (.call "review.KRPair#copy(II)Lreview/KRPair;" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] (some "exact"))), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRPair#copy(II)Lreview/KRPair;", params := [{ name := "this", ty := (.cls "review.KRPair"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.KRPair"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KRPair") }], body := [(.assign "t1" (.new "review.KRPair") false), (.call "review.KRPair#<init>(II)V" [(.load (.local "t1")), (.load (.local "x")), (.load (.local "y"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRPair#getY()I", params := [{ name := "this", ty := (.cls "review.KRPair"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KRPair" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRPt#<init>(ILreview/KRHold;)V", params := [{ name := "this", ty := (.cls "review.KRPt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "h", ty := (.cls "review.KRHold"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRPt" "x") (.load (.local "x"))), (.checkNonnull (.local "h")), (.call "review.KRHold#setP(Lreview/KRPt;)V" [(.load (.local "h")), (.load (.local "this"))] (some "exact")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KRPt" "x")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KRPt" "y") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRSeal#getN()I", params := [{ name := "this", ty := (.cls "review.KRSeal"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KRSeal" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt#anon()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KRejectsKt$anon$o$1") }, { name := "o", ty := (.cls "review.KRejectsKt$anon$o$1") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.KRejectsKt$anon$o$1") false), (.call "review.KRejectsKt$anon$o$1#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "o" (.load (.local "t1")) false), (.checkNonnull (.local "o")), (.assign "t2" (.call "review.KRejectsKt$anon$o$1#next()I" [(.load (.local "o"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt#copyDefault(Lreview/KRPair;)I", params := [{ name := "p", ty := (.cls "review.KRPair"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KRPair") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.call "review.KRPair#copy$default(Lreview/KRPair;IIILjava/lang/Object;)Lreview/KRPair;" [(.load (.local "p")), (.const .I "0"), (.const .I "5"), (.const .I "1")] none)), (.checkNonnull (.local "t1")), (.assign "t2" (.call "review.KRPair#getY()I" [(.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt#elvis(Lreview/KRBox;)I", params := [{ name := "b", ty := (.cls "review.KRBox"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "review.KRBox") }, { name := "t1", ty := (.cls "review.KRBox") }, { name := "t2", ty := .I }], body := [(.assign "s0" (.load (.local "b")) false), (.ite (.nullcmp "isnull" (.load (.local "b"))) [(.assign "t1" (.new "review.KRBox") false), (.call "review.KRBox#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "s0" (.load (.local "t1")) false)] []), (.checkNonnull (.local "s0")), (.assign "t2" (.call "review.KRBox#getX()I" [(.load (.local "s0"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt#swap(Lreview/KRBox;Lreview/KRBox;)V", params := [{ name := "a", ty := (.cls "review.KRBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "review.KRBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.call "review.KRBox#getW()[I" [(.load (.local "a"))] (some "exact"))), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.assign "t2" (.call "review.KRBox#getW()[I" [(.load (.local "b"))] (some "exact"))), (.checkNonnull (.local "a")), (.call "review.KRBox#setW([I)V" [(.load (.local "a")), (.load (.local "t2"))] (some "exact")), (.checkNonnull (.local "b")), (.call "review.KRBox#setW([I)V" [(.load (.local "b")), (.load (.local "t"))] (some "exact")), (.ret none)], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.KRejectsKt#tickOpen(Lreview/KROpen;)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt#useOpen(Lreview/KROpen;)I", params := [{ name := "o", ty := (.cls "review.KROpen"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.call "review.KROpen#getN()I" [(.load (.local "o"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt#useSealed(Lreview/KRSeal;)I", params := [{ name := "s", ty := (.cls "review.KRSeal"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.call "review.KRSeal#getN()I" [(.load (.local "s"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt$anon$o$1#<init>()V", params := [{ name := "this", ty := (.cls "review.KRejectsKt$anon$o$1"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "review.KROpen#<init>(I)V" [(.load (.local "this")), (.const .I "1")] (some "exact")), (.ret none)], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KRejectsKt$anon$o$1#next()I", params := [{ name := "this", ty := (.cls "review.KRejectsKt$anon$o$1"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "5")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23»]
  classes := [{ name := "review.KRBox", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KRHold", kind := "final", super := "java.lang.Object", fields := [{ name := "p", ty := (.cls "review.KRPt"), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }, { name := "review.KRLate", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KROpen", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KROpenSub", kind := "final", super := "review.KROpen", fields := [], «sealed» := none }, { name := "review.KRPair", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KRPt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KRSeal", kind := "abstract", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := (some ["review.KRSeal$A"]) }, { name := "review.KRSeal$A", kind := "final", super := "review.KRSeal", fields := [], «sealed» := none }, { name := "review.KRejectsKt$anon$o$1", kind := "final", super := "review.KROpen", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "4b4811f5d20e7118987a72e491d9afac905c7a0f540f2422bedc86993e2168d7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.KRBox#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRBox#getX()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRHold#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRHold#setP(Lreview/KRPt;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRPair#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRPair#copy(II)Lreview/KRPair;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRPair#getY()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KRejectsKt#copyDefault(Lreview/KRPair;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

def helpers : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.KRPair#copy$default(Lreview/KRPair;IIILjava/lang/Object;)Lreview/KRPair;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
