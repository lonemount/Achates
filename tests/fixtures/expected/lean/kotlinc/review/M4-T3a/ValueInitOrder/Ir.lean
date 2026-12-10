import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Late#<init>(Lreview/Wrap;)V", params := [{ name := "this", ty := (.cls "review.Late"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Late" "x") (.const .I "5")), (.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "late") (.load (.local "this"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(Lreview/Wrap;)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.call "review.Pt#<init>(I)V" [(.load (.local "this")), (.const .I "1")] (some "exact")), (.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "pt") (.load (.local "this"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "review.Late", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Wrap", kind := "final", super := "java.lang.Object", fields := [{ name := "pt", ty := (.cls "review.Pt"), isFinal := false, nullable := true, unsigned := false }, { name := "late", ty := (.cls "review.Late"), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "ad63102bc3807e841c0b9a0d2c7e6d483377b38dfe2cfdc87fd2e2e781ce37bc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Late#<init>(Lreview/Wrap;)V", [1], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pt#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pt#<init>(Lreview/Wrap;)V", [1], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
