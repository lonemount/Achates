import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(Lreview/Pt;)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "review.Pt" "x") (.const .I "7")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.const .I "0")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(Lreview/Wrap;)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.const .I "1")), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "review.Wrap" "pt") (.load (.local "this"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.const .I "2")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorOther#g(Lreview/Wrap;Lreview/Pt;)I", params := [{ name := "p0", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "t2", ty := (.cls "review.Pt") }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "review.Wrap" "pt") (.load (.local "p1"))), (.assign "t1" (.new "review.Pt") false), (.call "review.Pt#<init>(Lreview/Pt;)V" [(.load (.local "t1")), (.load (.local "p1"))] (some "exact")), (.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "review.Wrap" "pt")) false), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "review.Pt" "x")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorOther#h(Lreview/Wrap;)I", params := [{ name := "p0", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "t2", ty := (.cls "review.Pt") }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "review.Pt") false), (.call "review.Pt#<init>(Lreview/Wrap;)V" [(.load (.local "t1")), (.load (.local "p0"))] (some "exact")), (.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "review.Wrap" "pt")) false), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "review.Pt" "x")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ValueCtorOther#shared(Lreview/Wrap;Lreview/Pt;)I", params := [{ name := "p0", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "review.Wrap" "pt")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "review.Pt" "x")) false), (.checkNonnull (.local "p1")), (.assign "t3" (.load (.field (.local "p1") "review.Pt" "x")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "review.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Wrap", kind := "final", super := "java.lang.Object", fields := [{ name := "pt", ty := (.cls "review.Pt"), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5609be73cfe87ee9bd85635d749fc0f68bdb31500b9763d04ba3cd0e5e7ebbbc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.ValueCtorOther#shared(Lreview/Wrap;Lreview/Pt;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
