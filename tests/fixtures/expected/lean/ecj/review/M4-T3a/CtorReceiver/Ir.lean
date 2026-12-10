import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Box#<init>(II)V" [(.load (.local "this")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.const .I "2")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(II)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.load (.local "x"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(Lreview/Cell;I)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "review.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "review.Cell" "b") (.load (.local "this"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorReceiver#chainThenWrite(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Box") }, { name := "t", ty := (.cls "review.Box") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.Box") false), (.call "review.Box#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "review.Box" "x")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorReceiver#leakStore(Lreview/Cell;I)V", params := [{ name := "c", ty := (.cls "review.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Box") }], body := [(.assign "t1" (.new "review.Box") false), (.call "review.Box#<init>(Lreview/Cell;I)V" [(.load (.local "t1")), (.load (.local "c")), (.load (.local "n"))] (some "exact")), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorReceiver#moveAfter(Lreview/Cell;I)V", params := [{ name := "c", ty := (.cls "review.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Box") }, { name := "t", ty := (.cls "review.Box") }], body := [(.assign "t1" (.new "review.Box") false), (.call "review.Box#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "review.Cell" "b") (.load (.local "t"))), (.checkNonnull (.local "t")), (.store (.field (.local "t") "review.Box" "x") (.const .I "2")), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorReceiver#useAfter(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Box") }, { name := "t", ty := (.cls "review.Box") }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "review.Box") false), (.call "review.Box#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.store (.field (.local "t") "review.Box" "x") (.const .I "1")), (.checkNonnull (.local "t")), (.assign "t2" (.load (.field (.local "t") "review.Box" "w")) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t")), (.assign "t3" (.load (.field (.local "t") "review.Box" "x")) false), (.ret (some (.binop "iadd" (.alen (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "review.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "review.Box"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "62b3f9c2d27d015b3c47140818713750413ca780d349b67029cb521fe58f3608"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Box#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Box#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CtorReceiver#chainThenWrite(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CtorReceiver#moveAfter(Lreview/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.CtorReceiver#useAfter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
