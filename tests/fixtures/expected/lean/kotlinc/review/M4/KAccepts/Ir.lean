import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KABox#<init>()V", params := [{ name := "this", ty := (.cls "review.KABox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KABox" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KACtr#<init>()V", params := [{ name := "this", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KACtr" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KACtr#addFrom(Lreview/KACtr;)I", params := [{ name := "this", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "review.KACtr" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KACtr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.KACtr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KACtr#next()I", params := [{ name := "this", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KACtr" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KACtr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.KACtr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KACtr#twice()I", params := [{ name := "this", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "review.KACtr#next()I" [(.load (.local "this"))] (some "cha"))), (.checkNonnull (.local "this")), (.assign "t2" (.call "review.KACtr#next()I" [(.load (.local "this"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAFrame#<init>()V", params := [{ name := "this", ty := (.cls "review.KAFrame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KACtr") }], body := [(.assign "t1" (.new "review.KACtr") false), (.call "review.KACtr#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KAFrame" "c") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#<init>(II)V", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KAPt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KAPt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#<init>(ILreview/KAHold;J)V", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "h", ty := (.cls "review.KAHold"), nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "h")), (.call "review.KAPt#<init>(II)V" [(.load (.local "this")), (.load (.local "x")), (.binop "iadd" (.load (.local "x")) (.const .I "1"))] (some "exact")), (.checkNonnull (.local "h")), (.store (.field (.local "h") "review.KAHold" "p") (.load (.local "this"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#component1()I", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KAPt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#component2()I", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KAPt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#getX()I", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KAPt" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#getY()I", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KAPt" "y")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAPt#shiftX(I)Lreview/KAPt;", params := [{ name := "this", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.KAPt"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KAPt") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "review.KAPt") false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.KAPt" "x")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "review.KAPt" "y")) false), (.call "review.KAPt#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "d"))), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#alsoFresh([I)Lreview/KABox;", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.KABox"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KABox") }, { name := "l1", ty := (.cls "review.KABox") }, { name := "it", ty := (.cls "review.KABox") }, { name := "_i_a__also_KAcceptsKt_alsoFresh_1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.new "review.KABox") false), (.call "review.KABox#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.assign "it" (.load (.local "l1")) false), (.assign "_i_a__also_KAcceptsKt_alsoFresh_1" (.const .I "0") false), (.checkNonnull (.local "a")), (.checkNonnull (.local "it")), (.store (.field (.local "it") "review.KABox" "x") (.alen (.local "a"))), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#bang(Lreview/KABox;)I", params := [{ name := "b", ty := (.cls "review.KABox"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.KABox" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#components(Lreview/KAPt;)I", params := [{ name := "p", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "a", ty := .I }, { name := "t2", ty := .I }, { name := "b", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "review.KAPt#component1()I" [(.load (.local "p"))] (some "exact"))), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.call "review.KAPt#component2()I" [(.load (.local "p"))] (some "exact"))), (.assign "b" (.load (.local "t2")) false), (.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#copyInto(Lreview/KAHold;Lreview/KAPt;)V", params := [{ name := "h", ty := (.cls "review.KAHold"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "p")), (.checkNonnull (.local "h")), (.store (.field (.local "h") "review.KAHold" "p") (.load (.local "p"))), (.checkNonnull (.local "p")), (.assign "t1" (.call "review.KAPt#getX()I" [(.load (.local "p"))] (some "exact"))), (.checkNonnull (.local "h")), (.store (.field (.local "h") "review.KAHold" "n") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#defaultArg(Lreview/KABox;)I", params := [{ name := "b", ty := (.cls "review.KABox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.KABox" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#fillLoop(Lreview/KABox;I)I", params := [{ name := "b", ty := (.cls "review.KABox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.KABox" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "iand" (.load (.local "i")) (.const .I "1"))), (.store (.elem (.local "t1") (.binop "iand" (.load (.local "i")) (.const .I "1"))) (.load (.local "i"))), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "review.KABox" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#frameK(Lreview/KAFrame;)I", params := [{ name := "f", ty := (.cls "review.KAFrame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "review.KAFrame" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#safeCall(Lreview/KABox;)I", params := [{ name := "b", ty := (.cls "review.KABox"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "review.KABox") }, { name := "s0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "b")) false), (.ite (.nullcmp "isnull" (.load (.local "b"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.assign "t1" (.load (.field (.local "s0") "review.KABox" "x")) false), (.assign "s0_1" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#shifted(Lreview/KAPt;)I", params := [{ name := "p", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KAPt") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.checkNonnull (.local "p")), (.assign "t1" (.call "review.KAPt#shiftX(I)Lreview/KAPt;" [(.load (.local "p")), (.const .I "1")] (some "exact"))), (.checkNonnull (.local "t1")), (.assign "t2" (.call "review.KAPt#getX()I" [(.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#sumInto(Lreview/KACtr;Lreview/KACtr;)I", params := [{ name := "a", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.call "review.KACtr#addFrom(Lreview/KACtr;)I" [(.load (.local "a")), (.load (.local "b"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#tick(Lreview/KACtr;)I", params := [{ name := "c", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "review.KACtr#next()I" [(.load (.local "c"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#tickTwice(Lreview/KACtr;)I", params := [{ name := "c", ty := (.cls "review.KACtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "review.KACtr#twice()I" [(.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KAcceptsKt#withHolder(Lreview/KAHold;Lreview/KAPt;)I", params := [{ name := "h", ty := (.cls "review.KAHold"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p", ty := (.cls "review.KAPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KAPt") }, { name := "t2", ty := .I }, { name := "q", ty := (.cls "review.KAPt") }, { name := "t3", ty := (.cls "review.KAPt") }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "p")), (.assign "t1" (.new "review.KAPt") false), (.checkNonnull (.local "p")), (.assign "t2" (.call "review.KAPt#getX()I" [(.load (.local "p"))] (some "exact"))), (.call "review.KAPt#<init>(ILreview/KAHold;J)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "h")), (.const .J "0")] (some "exact")), (.assign "q" (.load (.local "t1")) false), (.checkNonnull (.local "h")), (.assign "t3" (.load (.field (.local "h") "review.KAHold" "p")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.call "review.KAPt#getY()I" [(.load (.local "t3"))] (some "exact"))), (.checkNonnull (.local "q")), (.assign "t5" (.call "review.KAPt#getX()I" [(.load (.local "q"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t4")) (.load (.local "t5")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25»]
  classes := [{ name := "review.KABox", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KACtr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KAFrame", kind := "final", super := "java.lang.Object", fields := [{ name := "c", ty := (.cls "review.KACtr"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KAHold", kind := "final", super := "java.lang.Object", fields := [{ name := "p", ty := (.cls "review.KAPt"), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KAPt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "c5f512d6bb92edd667e5b32ab4790d512d2f060328e02c696f05663ba755869a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.KABox#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.KACtr#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KACtr#addFrom(Lreview/KACtr;)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KACtr#next()I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KACtr#twice()I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KAFrame#<init>()V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KAPt#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAPt#<init>(ILreview/KAHold;J)V", [2], [(.nonnull 2), (.unshared 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAPt#component1()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAPt#component2()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAPt#getX()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAPt#getY()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAPt#shiftX(I)Lreview/KAPt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#alsoFresh([I)Lreview/KABox;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#bang(Lreview/KABox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#components(Lreview/KAPt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#copyInto(Lreview/KAHold;Lreview/KAPt;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#defaultArg(Lreview/KABox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#fillLoop(Lreview/KABox;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#frameK(Lreview/KAFrame;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#safeCall(Lreview/KABox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#shifted(Lreview/KAPt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#sumInto(Lreview/KACtr;Lreview/KACtr;)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#tick(Lreview/KACtr;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#tickTwice(Lreview/KACtr;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KAcceptsKt#withHolder(Lreview/KAHold;Lreview/KAPt;)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
