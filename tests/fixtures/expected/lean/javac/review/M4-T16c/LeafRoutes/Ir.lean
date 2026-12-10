import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Ctr#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Ctr" "n") (.load (.local "n"))), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Ctr" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Ctr#next()I", params := [{ name := "this", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.Ctr" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Ctr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.Ctr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Ctr#plus(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Frame#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Frame"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Ctr") }], body := [(.assign "t1" (.new "review.Ctr") false), (.call "review.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Frame" "c") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Frame" "k") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Frame#getK()I", params := [{ name := "this", ty := (.cls "review.Frame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.Frame" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Hold#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Hold"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Box") }], body := [(.assign "t1" (.new "review.Box") false), (.call "review.Box#<init>(I)V" [(.load (.local "t1")), (.load (.local "k"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Hold" "b") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Hold" "k") (.load (.local "k"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LPt#<init>(II)V", params := [{ name := "this", ty := (.cls "review.LPt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.LPt" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.LPt" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#callsDeep(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.LeafRoutes#callsInside(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#callsInside(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.LeafRoutes#ctrSumNew(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#copyCtr(Lreview/Ctr;Lreview/Ctr;)V", params := [{ name := "a", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.Ctr" "n")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "review.Ctr" "n") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#ctrSumNew(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Ctr") }, { name := "t", ty := (.cls "review.Ctr") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.Ctr") false), (.call "review.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "review.Ctr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#frameK(Lreview/Frame;)I", params := [{ name := "f", ty := (.cls "review.Frame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "review.Frame" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#holdK(Lreview/Hold;)I", params := [{ name := "h", ty := (.cls "review.Hold"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "review.Hold" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#mutA(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "n"))))] []), (.assign "t1" (.call "review.LeafRoutes#mutB(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#mutB(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Ctr") }, { name := "t", ty := (.cls "review.Ctr") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "review.Ctr") false), (.call "review.Ctr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "review.Ctr" "n")) false), (.assign "t3" (.call "review.LeafRoutes#mutA(I)I" [(.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#outerZ(Lreview/Outer;)I", params := [{ name := "o", ty := (.cls "review.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "review.Outer" "z")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#retLPt(Lreview/LPt;)Lreview/LPt;", params := [{ name := "p", ty := (.cls "review.LPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.LPt"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#scalar(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "n"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#segX(Lreview/Seg;)I", params := [{ name := "s", ty := (.cls "review.Seg"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.LPt") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "review.Seg" "a")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "review.LPt" "x")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#setCtr(Lreview/Ctr;I)V", params := [{ name := "c", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "review.Ctr" "n") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#sumLPt(Lreview/LPt;)I", params := [{ name := "p", ty := (.cls "review.LPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "review.LPt" "x")) false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "review.LPt" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#tick(Lreview/Ctr;)I", params := [{ name := "c", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.call "review.Ctr#next()I" [(.load (.local "c"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRoutes#useCtr(Lreview/Ctr;)I", params := [{ name := "c", ty := (.cls "review.Ctr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "review.Ctr" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Outer#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Outer"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Frame") }], body := [(.assign "t1" (.new "review.Frame") false), (.call "review.Frame#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Outer" "f") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Outer" "z") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Seg#<init>(Lreview/LPt;)V", params := [{ name := "this", ty := (.cls "review.Seg"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.cls "review.LPt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Seg" "a") (.load (.local "a"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25»]
  classes := [{ name := "review.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Ctr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Frame", kind := "final", super := "java.lang.Object", fields := [{ name := "c", ty := (.cls "review.Ctr"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Hold", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "review.Box"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.LPt", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Outer", kind := "final", super := "java.lang.Object", fields := [{ name := "f", ty := (.cls "review.Frame"), isFinal := false, nullable := false, unsigned := false }, { name := "z", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Seg", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := (.cls "review.LPt"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "4ab494d6f9329e4bfaabac90f80d2fefd063b897f56e8b9bf99e49e9bb6e61d4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Box#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Ctr#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Ctr#next()I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Ctr#plus(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Frame#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Frame#getK()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Hold#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LPt#<init>(II)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#callsDeep(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#callsInside(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#copyCtr(Lreview/Ctr;Lreview/Ctr;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#ctrSumNew(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#frameK(Lreview/Frame;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#holdK(Lreview/Hold;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#mutA(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#mutB(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#outerZ(Lreview/Outer;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#retLPt(Lreview/LPt;)Lreview/LPt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#scalar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#segX(Lreview/Seg;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#setCtr(Lreview/Ctr;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#sumLPt(Lreview/LPt;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#tick(Lreview/Ctr;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.LeafRoutes#useCtr(Lreview/Ctr;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Outer#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Seg#<init>(Lreview/LPt;)V", [], [(.nonnull 1), (.unshared 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
