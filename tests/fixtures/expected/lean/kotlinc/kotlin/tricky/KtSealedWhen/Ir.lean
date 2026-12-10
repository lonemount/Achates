import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenKt#areaWhen(Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenKt#isEmptyArm(Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenKt#nestedWhen(Ltricky/Shape;Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }, { code := "INVOKEDYNAMIC", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenKt#noSubject(Ltricky/Shape;)I" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenKt#single(Ltricky/Box;)I", params := [{ name := "b", ty := (.cls "tricky.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Full") }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "b")), (.ite (.cmp "icmpeq" (.test "tricky.Full" (.load (.local "b"))) (.const .I "0")) [(.throw "kotlin.NoWhenBranchMatchedException")] []), (.assign "t1" (.load (.local "b")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Full" "v")) false), (.assign "s0" (.load (.local "t2")) false), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V", params := [{ name := "b", ty := (.cls "tricky.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Full") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.ite (.cmp "icmpeq" (.test "tricky.Full" (.load (.local "b"))) (.const .I "0")) [(.throw "kotlin.NoWhenBranchMatchedException")] []), (.assign "t1" (.load (.local "b")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "tricky.Full" "v")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenKt#statement(Ltricky/Shape;[I)V" [{ code := "INVOKEDYNAMIC", detail := none }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSealedWhenKt#twoArms(Ltricky/Shape;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Empty;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "kotlin.NoWhenBranchMatchedException", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "tricky.Box", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["tricky.Full"]) }, { name := "tricky.Full", kind := "final", super := "tricky.Box", fields := [{ name := "v", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "49580a274d28f2d50345e4abc2d4fa09af34c556525aa311616ccfa24204d77a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtSealedWhenKt#single(Ltricky/Box;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("tricky.KtSealedWhenKt#singleStatement(Ltricky/Box;[I)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
