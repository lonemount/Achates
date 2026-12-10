import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenElseKt#eqEmpty(Ltricky/Shape;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Empty;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.ite (.cmp "icmple" (.load (.local "t2")) (.const .I "3")) [(.assign "s0" (.const .I "2") false)] [(.assign "s0" (.const .I "1") false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "s")), (.ite (.cmp "icmpne" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.ite (.cmp "icmpgt" (.load (.local "t2")) (.const .I "3")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.cls "tricky.Rect") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "tricky.Rect") }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "tricky.Rect" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Rect" "w")) false), (.assign "t3" (.load (.local "s")) true), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "tricky.Rect" "h")) false), (.assign "s0" (.binop "imul" (.load (.local "t2")) (.load (.local "t4"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.load (.local "t2"))) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenElseKt#noSubjectTwo(Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpne" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.assign "s0" (.load (.local "t2")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.cls "tricky.Circle") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "-1") false)] [(.assign "t1" (.load (.local "s")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Circle" "r")) false), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkNonnull (.local "s")), (.ite (.cmp "icmpeq" (.test "tricky.Empty" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenElseKt#orArm(Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenElseKt#twoArms(Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I", params := [{ name := "s", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }, { name := "t", ty := (.cls "tricky.Shape"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "t")), (.ite (.cmp "icmpeq" (.test "tricky.Circle" (.load (.local "s"))) (.const .I "0")) [(.assign "s0" (.const .I "3") false)] [(.ite (.cmp "icmpeq" (.test "tricky.Circle" (.load (.local "t"))) (.const .I "0")) [(.assign "s0" (.const .I "2") false)] [(.assign "s0" (.const .I "1") false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "tricky.Circle", kind := "final", super := "tricky.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Empty", kind := "final", super := "tricky.Shape", fields := [], «sealed» := none }, { name := "tricky.Rect", kind := "final", super := "tricky.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["tricky.Circle", "tricky.Empty", "tricky.Rect"]) }]
  constants := []
}

def sha256 : _root_.String := "d05b7d009b02cd55ef6904df55e5fe6d45798212c0ad556f47b9b0dcbefe4ea9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtSealedWhenElseKt#guard(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#guardNoSubject(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#ifIs(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#ifIsElse(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#inLoop(Ltricky/Shape;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#noSubjectOne(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#notIs(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#oneArm(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#oneArmObject(Ltricky/Shape;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenElseKt#twoParams(Ltricky/Shape;Ltricky/Shape;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
