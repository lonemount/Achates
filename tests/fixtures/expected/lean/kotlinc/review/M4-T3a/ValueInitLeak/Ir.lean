import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(Lreview/Wrap;)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "w")), (.checkNonnull (.local "w")), (.store (.field (.local "w") "review.Wrap" "pt") (.load (.local "this"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.const .I "5")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := [{ name := "review.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Wrap", kind := "final", super := "java.lang.Object", fields := [{ name := "pt", ty := (.cls "review.Pt"), isFinal := false, nullable := true, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3cff50f70a410769d40ba8fa2985c7f44c98cb6d01e287562328b67d1c5e3c9d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
