import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Box#<init>()V", params := [{ name := "this", ty := (.cls "tricky.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V" [(.load (.local "this")), (.const .I "0"), (.const .I "0"), (.const .I "3")] (some "exact")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Box#<init>(II)V", params := [{ name := "this", ty := (.cls "tricky.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Box" "n") (.load (.local "n"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Box" "m") (.load (.local "m"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V", params := [{ name := "this", ty := (.cls "tricky.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := (.cls "kotlin.jvm.internal.DefaultConstructorMarker"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "1")) (.const .I "0")) [(.assign "p0" (.const .I "5") false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .I "6") false)] []), (.call "tricky.Box#<init>(II)V" [(.load (.local "this")), (.load (.local "p0")), (.load (.local "p1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#fillWith$default([IIILjava/lang/Object;)V", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .I "7") false)] []), (.call "tricky.KtDefaultArgsKt#fillWith([II)V" [(.load (.local "p0")), (.load (.local "p1"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#fillWith([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#makeBox()Ltricky/Box;", params := [], ret := { ty := (.cls "tricky.Box"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Box") }], body := [(.assign "t1" (.new "tricky.Box") false), (.call "tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V" [(.load (.local "t1")), (.const .I "0"), (.const .I "0"), (.const .I "3")] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#makeBoxBoth(II)Ltricky/Box;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Box"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Box") }], body := [(.assign "t1" (.new "tricky.Box") false), (.call "tricky.Box#<init>(II)V" [(.load (.local "t1")), (.load (.local "n")), (.load (.local "m"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#makeBoxM(I)Ltricky/Box;", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Box"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Box") }], body := [(.assign "t1" (.new "tricky.Box") false), (.call "tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "m")), (.const .I "1")] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#makeBoxN(I)Ltricky/Box;", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Box"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Box") }], body := [(.assign "t1" (.new "tricky.Box") false), (.call "tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V" [(.load (.local "t1")), (.load (.local "n")), (.const .I "0"), (.const .I "2")] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#offset$default(IIIILjava/lang/Object;)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .I "1") false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "4")) (.const .I "0")) [(.assign "p2" (.const .I "2") false)] []), (.assign "t1" (.call "tricky.KtDefaultArgsKt#offset(III)I" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#offset(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "x")) (.binop "imul" (.load (.local "a")) (.const .I "10"))) (.load (.local "b")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#scale$default(IIILjava/lang/Object;)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p2")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .I "3") false)] []), (.assign "t1" (.call "tricky.KtDefaultArgsKt#scale(II)I" [(.load (.local "p0")), (.load (.local "p1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#scale(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "k")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useFill([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "tricky.KtDefaultArgsKt#fillWith$default([IIILjava/lang/Object;)V" [(.load (.local "a")), (.const .I "0"), (.const .I "2")] none), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useFillV([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "tricky.KtDefaultArgsKt#fillWith([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useOffsetAll(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtDefaultArgsKt#offset(III)I" [(.load (.local "x")), (.const .I "4"), (.const .I "9")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useOffsetOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtDefaultArgsKt#offset$default(IIIILjava/lang/Object;)I" [(.load (.local "x")), (.const .I "5"), (.const .I "0"), (.const .I "4")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useOffsetSecond(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtDefaultArgsKt#offset$default(IIIILjava/lang/Object;)I" [(.load (.local "x")), (.const .I "0"), (.const .I "9"), (.const .I "2")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useScale(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtDefaultArgsKt#scale$default(IIILjava/lang/Object;)I" [(.load (.local "x")), (.const .I "0"), (.const .I "2")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useScaleBoth(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.KtDefaultArgsKt#scale(II)I" [(.load (.local "x")), (.load (.local "k"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#useWide(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.assign "t1" (.call "tricky.KtDefaultArgsKt#wide$default(JJIILjava/lang/Object;)J" [(.load (.local "x")), (.const .J "0"), (.const .I "0"), (.const .I "6")] none)), (.assign "t2" (.call "tricky.KtDefaultArgsKt#wide$default(JJIILjava/lang/Object;)J" [(.load (.local "x")), (.const .J "2"), (.const .I "0"), (.const .I "4")] none)), (.assign "t3" (.call "tricky.KtDefaultArgsKt#wide$default(JJIILjava/lang/Object;)J" [(.load (.local "x")), (.const .J "0"), (.const .I "1"), (.const .I "2")] none)), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#wide$default(JJIILjava/lang/Object;)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p4", ty := (.cls "java.lang.Object"), nullable := false, unsigned := false, kind := .marker }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.const .J "5") false)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "p3")) (.const .I "4")) (.const .I "0")) [(.assign "p2" (.const .I "3") false)] []), (.assign "t1" (.call "tricky.KtDefaultArgsKt#wide(JJI)J" [(.load (.local "p0")), (.load (.local "p1")), (.load (.local "p2"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtDefaultArgsKt#wide(JJI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "x")) (.load (.local "y"))) (.conv "i2l" (.load (.local "z"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22»]
  classes := [{ name := "tricky.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "m", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "aebb3813fbd27abff08c1374ffff84475210bc2058ff808da3c644922461ee2e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.Box#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Box#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#fillWith([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#makeBox()Ltricky/Box;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#makeBoxBoth(II)Ltricky/Box;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#makeBoxM(I)Ltricky/Box;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#makeBoxN(I)Ltricky/Box;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#offset(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#scale(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useFill([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useFillV([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useOffsetAll(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useOffsetOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useOffsetSecond(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useScale(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useScaleBoth(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#useWide(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#wide(JJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

def helpers : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#fillWith$default([IIILjava/lang/Object;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#offset$default(IIIILjava/lang/Object;)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#scale$default(IIILjava/lang/Object;)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtDefaultArgsKt#wide$default(JJIILjava/lang/Object;)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
