import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeAlso([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "l2", ty := (.arr .I) }, { name := "it", ty := (.arr .I) }, { name := "_i_a__also_KtSafeCallKt_safeAlso_1", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "notnull" (.load (.local "a"))) [(.assign "l2" (.load (.local "s0")) false), (.assign "it" (.load (.local "l2")) false), (.assign "_i_a__also_KtSafeCallKt_safeAlso_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.assign "r" (.alen (.local "it")) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeBoth([ILtricky/Cell;)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "tricky.Cell"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_2", ty := (.cls "tricky.Cell") }, { name := "s0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_2" (.load (.local "c")) false), (.ite (.nullcmp "isnull" (.load (.local "c"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0_2")), (.assign "t1" (.load (.field (.local "s0_2") "tricky.Cell" "v")) false), (.assign "s0_1" (.load (.local "t1")) false)])] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtSafeCallKt#safeBoxed([I)Ljava/lang/Integer;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeCell(Ltricky/Cell;)I", params := [{ name := "c", ty := (.cls "tricky.Cell"), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "tricky.Cell") }, { name := "s0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "c")) false), (.ite (.nullcmp "isnull" (.load (.local "c"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.assign "t1" (.load (.field (.local "s0") "tricky.Cell" "v")) false), (.assign "s0_1" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeField(Ltricky/Holder;)I", params := [{ name := "h", ty := (.cls "tricky.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "tricky.Holder" "w")) false), (.assign "s0" (.load (.local "t1")) false), (.ite (.nullcmp "isnull" (.load (.local "t1"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeFieldSet(Ltricky/Holder;I)V", params := [{ name := "h", ty := (.cls "tricky.Holder"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "tricky.Holder" "w")) false), (.assign "s0" (.load (.local "t1")) false), (.ite (.nullcmp "notnull" (.load (.local "t1"))) [(.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.const .I "0")), (.store (.elem (.local "s0") (.const .I "0")) (.load (.local "v")))] []), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeFirst([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "s0") (.const .I "0"))) false), (.assign "s0_1" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeLen([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "-1") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeLet([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }, { name := "it", ty := (.arr .I) }, { name := "_i_a__let_KtSafeCallKt_safeLet_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "0") false)] [(.assign "it" (.load (.local "s0")) false), (.assign "_i_a__let_KtSafeCallKt_safeLet_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.assign "s0_1" (.binop "imul" (.alen (.local "it")) (.const .I "2")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeSet([II)V", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.const .I "0")), (.store (.elem (.local "s0") (.const .I "0")) (.load (.local "v")))] []), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeSetCell(Ltricky/Cell;I)V", params := [{ name := "c", ty := (.cls "tricky.Cell"), nullable := true, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "tricky.Cell") }], body := [(.assign "s0" (.load (.local "c")) false), (.ite (.nullcmp "notnull" (.load (.local "c"))) [(.checkNonnull (.local "s0")), (.store (.field (.local "s0") "tricky.Cell" "v") (.load (.local "v")))] []), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtSafeCallKt#safeSum([II)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := (.arr .I) }, { name := "s1_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s0" (.load (.local "s")) false), (.assign "s1" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s1_1" (.const .I "1") false)] [(.checkNonnull (.local "s1")), (.checkIndex (.local "s1") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "s1") (.load (.local "i")))) false), (.assign "s1_1" (.load (.local "t1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1_1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "tricky.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := true, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "e1a18844625522d0b37189a5231fac712434e161657808b53adadb7296f99296"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtSafeCallKt#safeAlso([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeBoth([ILtricky/Cell;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeCell(Ltricky/Cell;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeField(Ltricky/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeFieldSet(Ltricky/Holder;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeFirst([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeLen([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeLet([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeSet([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeSetCell(Ltricky/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtSafeCallKt#safeSum([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
