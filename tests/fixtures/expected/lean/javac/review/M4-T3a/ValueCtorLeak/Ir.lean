import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(ILreview/Wrap;)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "pt") (.load (.local "this"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(ILreview/Wrap;I)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "q", ty := (.cls "review.Pt") }], body := [(.assign "t1" (.call "review.ValueCtorLeak#id(Lreview/Pt;)Lreview/Pt;" [(.load (.local "this"))] none)), (.assign "q" (.load (.local "t1")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.load (.local "v"))), (.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "pt") (.load (.local "q"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(ILreview/Wrap;J)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.load (.local "v"))), (.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "pt") (.load (.local "this"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(ILreview/Wrap;[I)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "review.ValueCtorLeak#setPt(Lreview/Wrap;Lreview/Pt;)V" [(.load (.local "w")), (.load (.local "this"))] none), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorLeak#id(Lreview/Pt;)Lreview/Pt;", params := [{ name := "p", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.Pt"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorLeak#readAfter(Lreview/Wrap;I)I", params := [{ name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "q", ty := (.cls "review.Pt") }, { name := "t2", ty := (.cls "review.Pt") }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "review.Pt") false), (.call "review.Pt#<init>(ILreview/Wrap;J)V" [(.load (.local "t1")), (.load (.local "v")), (.load (.local "w")), (.const .J "0")] (some "exact")), (.assign "q" (.load (.local "t1")) false), (.checkNonnull (.local "w")), (.assign "t2" (.load (.field (.local "w") "review.Wrap" "pt")) false), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "review.Pt" "x")) false), (.checkNonnull (.local "q")), (.assign "t4" (.load (.field (.local "q") "review.Pt" "x")) false), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorLeak#readBack(Lreview/Wrap;I)I", params := [{ name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "q", ty := (.cls "review.Pt") }, { name := "t2", ty := (.cls "review.Pt") }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "review.Pt") false), (.call "review.Pt#<init>(ILreview/Wrap;)V" [(.load (.local "t1")), (.load (.local "v")), (.load (.local "w"))] (some "exact")), (.assign "q" (.load (.local "t1")) false), (.checkNonnull (.local "w")), (.assign "t2" (.load (.field (.local "w") "review.Wrap" "pt")) false), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "review.Pt" "x")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorLeak#setPt(Lreview/Wrap;Lreview/Pt;)V", params := [{ name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "pt") (.load (.local "p"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "review.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Wrap", kind := "final", super := "java.lang.Object", fields := [{ name := "pt", ty := (.cls "review.Pt"), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "762d1a604eca651b2b7b467b1faafb7b19e21dbfa1c756755d6da6f3bcfaf254"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Pt#<init>(ILreview/Wrap;J)V", [2], [(.nonnull 2), (.unshared 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ValueCtorLeak#id(Lreview/Pt;)Lreview/Pt;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ValueCtorLeak#readAfter(Lreview/Wrap;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ValueCtorLeak#setPt(Lreview/Wrap;Lreview/Pt;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
