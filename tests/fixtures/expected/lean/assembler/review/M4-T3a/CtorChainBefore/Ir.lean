import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "p0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "p0"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(J)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.const .I "7")), (.call "review.Box#<init>(I)V" [(.load (.local "this")), (.conv "l2i" (.load (.local "p0")))] (some "exact")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorChainBefore#boxBefore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Box") }, { name := "l1", ty := (.cls "review.Box") }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }], body := [(.assign "t1" (.new "review.Box") false), (.call "review.Box#<init>(J)V" [(.load (.local "t1")), (.conv "i2l" (.load (.local "p0")))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.Box" "x")) false), (.checkNonnull (.local "l1")), (.assign "t3" (.load (.field (.local "l1") "review.Box" "w")) false), (.checkNonnull (.local "t3")), (.ret (some (.binop "iadd" (.load (.local "t2")) (.alen (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I", params := [{ name := "p0", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Pt") }, { name := "l2", ty := (.cls "review.Pt") }, { name := "t2", ty := (.cls "review.Pt") }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "review.Pt") false), (.call "review.Pt#<init>(JLreview/Wrap;)V" [(.load (.local "t1")), (.conv "i2l" (.load (.local "p1"))), (.load (.local "p0"))] (some "exact")), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "review.Wrap" "pt")) false), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "review.Pt" "y")) false), (.checkNonnull (.local "l2")), (.assign "t4" (.load (.field (.local "l2") "review.Pt" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(ILreview/Wrap;B)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p2_1", ty := .I }], body := [(.assign "p2_1" (.conv "ofByte" (.load (.local "p2"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "x") (.load (.local "p0"))), (.checkNonnull (.local "p1")), (.store (.field (.local "p1") "review.Wrap" "pt") (.load (.local "this"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pt#<init>(JLreview/Wrap;)V", params := [{ name := "this", ty := (.cls "review.Pt"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.cls "review.Wrap"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Pt" "y") (.const .I "9")), (.call "review.Pt#<init>(ILreview/Wrap;B)V" [(.load (.local "this")), (.conv "l2i" (.load (.local "p0"))), (.load (.local "p1")), (.const .I "0")] (some "exact")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "review.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Pt", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Wrap", kind := "final", super := "java.lang.Object", fields := [{ name := "pt", ty := (.cls "review.Pt"), isFinal := false, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "63ccc124fcc457b88bdf04aca010ad67b0cb5593fa2675dd8b23f57d5433ef6d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Box#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Box#<init>(J)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CtorChainBefore#boxBefore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pt#<init>(ILreview/Wrap;B)V", [2], [(.nonnull 2), (.unshared 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pt#<init>(JLreview/Wrap;)V", [2], [(.nonnull 2), (.unshared 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
