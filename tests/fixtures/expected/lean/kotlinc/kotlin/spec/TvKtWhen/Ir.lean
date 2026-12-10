import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Circle#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Circle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Circle" "r") (.load (.local "r"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Rect#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Rect"), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "h", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Rect" "w") (.load (.local "w"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Rect" "h") (.load (.local "h"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtWhenKt#isCircle(Lspec/Shape;)Z", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.ret (some (.conv "toBool" (.test "spec.Circle" (.load (.local "s"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtWhenKt#mkSquare(I)Lspec/Shape;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Shape"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Rect") }], body := [(.assign "t1" (.new "spec.Rect") false), (.call "spec.Rect#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "n"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvKtWhenKt#shapeArea(Lspec/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvKtWhenKt#shapeAreaDefault(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.cls "spec.Rect") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Rect") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "-1") false)] [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Rect" "w")) false), (.assign "t3" (.load (.local "s")) true), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Rect" "h")) false), (.assign "s0" (.binop "imul" (.load (.local "t2")) (.load (.local "t4"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvKtWhenKt#shapeKind(Lspec/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Circle", "spec.Rect", "spec.Tri"]) }, { name := "spec.Tri", kind := "final", super := "spec.Shape", fields := [{ name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "964091dde6adb0b90d11ea309b7da05007fd3c42f3ded81feb4dde99b7e7bcfc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Circle#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Rect#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvKtWhenKt#isCircle(Lspec/Shape;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.TvKtWhenKt#mkSquare(I)Lspec/Shape;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.TvKtWhenKt#shapeAreaDefault(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
