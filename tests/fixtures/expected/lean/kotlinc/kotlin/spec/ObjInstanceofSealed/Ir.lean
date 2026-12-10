import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealedKt#afterJoin(Lspec/Shape;Z)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealedKt#area(Lspec/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#asCircle(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-2")))] []), (.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#both(Lspec/Shape;Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "t", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "n", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "t")), (.assign "n" (.const .I "0") false), (.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "1")) false)] []), (.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "t"))) (.const .I "0")) [(.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "2")) false)] []), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealedKt#forced(Lspec/Shape;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#isBlank(Lspec/Shape;)Z", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.ret (some (.conv "toBool" (.test "spec.Blank" (.load (.local "s"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#isCircle(Lspec/Shape;)Z", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.ret (some (.conv "toBool" (.test "spec.Circle" (.load (.local "s"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealedKt#isDog(Lspec/Animal;)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjInstanceofSealedKt#isLeaf1(Lspec/Base;)Z" [{ code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#kind(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpne" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "2")))] []), (.ite (.cmp "icmpeq" (.test "spec.Blank" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "3")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#negated(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Rect") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Rect") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Rect" "w")) false), (.assign "t3" (.load (.local "s")) true), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Rect" "h")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjInstanceofSealedKt#radius(Lspec/Shape;)I", params := [{ name := "s", ty := (.cls "spec.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "spec.Blank", kind := "final", super := "spec.Shape", fields := [], «sealed» := none }, { name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Blank", "spec.Circle", "spec.Rect"]) }]
  constants := []
}

def sha256 : _root_.String := "0c287bb8fd1764fda6f6b13e9fc56afe24c0347c22000ea6c64ec4511387a1d5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ObjInstanceofSealedKt#asCircle(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealedKt#both(Lspec/Shape;Lspec/Shape;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealedKt#isBlank(Lspec/Shape;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealedKt#isCircle(Lspec/Shape;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealedKt#kind(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealedKt#negated(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjInstanceofSealedKt#radius(Lspec/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
