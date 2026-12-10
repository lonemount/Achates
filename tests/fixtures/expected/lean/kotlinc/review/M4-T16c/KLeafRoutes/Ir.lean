import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KCtr#<init>(I)V", params := [{ name := "this", ty := (.cls "review.KCtr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KCtr" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KCtr#next()I", params := [{ name := "this", ty := (.cls "review.KCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KCtr" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KCtr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.KCtr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KFrame#<init>(I)V", params := [{ name := "this", ty := (.cls "review.KFrame"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KCtr") }], body := [(.assign "t1" (.new "review.KCtr") false), (.call "review.KCtr#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KFrame" "c") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KFrame" "k") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KFrame#k2()I", params := [{ name := "this", ty := (.cls "review.KFrame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KFrame" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I", params := [{ name := "f", ty := (.cls "review.KFrame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "review.KFrame" "k")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I", params := [{ name := "c", ty := (.cls "review.KCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "review.KCtr#next()I" [(.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I", params := [{ name := "c", ty := (.cls "review.KCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "review.KCtr" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KLeafRoutesKt#useKOpen(Lreview/KOpen;)I", params := [{ name := "o", ty := (.cls "review.KOpen"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "review.KOpen" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KLeafRoutesKt#useKSub(Lreview/KSub;)I", params := [{ name := "s", ty := (.cls "review.KSub"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "review.KOpen" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "review.KCtr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KFrame", kind := "final", super := "java.lang.Object", fields := [{ name := "c", ty := (.cls "review.KCtr"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KOpen", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KSub", kind := "final", super := "review.KOpen", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "79da5f6f7492cbe22a743d4e5291874415605cedd22ddc5c66ef7afb51aa6945"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.KCtr#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KCtr#next()I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KFrame#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KFrame#k2()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KLeafRoutesKt#frameK(Lreview/KFrame;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KLeafRoutesKt#tickK(Lreview/KCtr;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
