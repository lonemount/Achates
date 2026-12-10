import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRecordSuper#useQ(Lreview/Q;)I", params := [{ name := "p0", ty := (.cls "review.Q"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "review.Q" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LeafRecordSuper#useR(Lreview/R;)I", params := [{ name := "p0", ty := (.cls "review.R"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "review.R" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Q#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Q"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Q" "v") (.load (.local "p0"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.R#<init>(I)V", params := [{ name := "this", ty := (.cls "review.R"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.R" "v") (.load (.local "p0"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "review.Q", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.R", kind := "class", super := "java.lang.Record", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6de54ccf847c45fa863b56f64318abfb53822e066e272c8f1c2ee06ffe685543"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.LeafRecordSuper#useQ(Lreview/Q;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Q#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
