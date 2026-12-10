import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#fillIfPresent([II)V", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.block 0 [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.assign "i" (.const .I "0") false), (.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)])] [])]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#isMissing([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#lenOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)] [(.assign "s0_1" (.const .I "-1") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#longSum([J)J", params := [{ name := "a", ty := (.arr .J), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .J }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .J "0")))] []), (.assign "s" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#makeFillLen(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.KtNullableOptionKt#maybeNew(I)[I" [(.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.call "spec.KtNullableOptionKt#fillIfPresent([II)V" [(.load (.local "r")), (.load (.local "v"))] none), (.assign "t2" (.call "spec.KtNullableOptionKt#lenOf([I)I" [(.load (.local "r"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#makeThenLen(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.KtNullableOptionKt#maybeNew(I)[I" [(.load (.local "n"))] none)), (.assign "t2" (.call "spec.KtNullableOptionKt#lenOf([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#maybeNew(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := true, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.ite (.cmp "icmplt" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const (.arr .I) "null")))] []), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#orNew([II)[I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := true, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "s0")), (.checkNewsize (.binop "iadd" (.alen (.local "s0")) (.load (.local "n")))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.alen (.local "s0")) (.load (.local "n")))) false), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#passAlong([II)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.call "spec.KtNullableOptionKt#fillIfPresent([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.assign "t1" (.call "spec.KtNullableOptionKt#lenOf([I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#rowCount([[I)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr (.arr .I)) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "m")) false), (.ite (.nullcmp "notnull" (.load (.local "m"))) [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)] [(.assign "s0_1" (.const .I "0") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#rowLen([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := true, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.ite (.nullcmp "isnull" (.load (.local "m"))) [(.ret (some (.const .I "-1")))] []), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#sameBack([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := true, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "a"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtNullableOptionKt#twoNullable([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "a")), (.assign "r" (.binop "iadd" (.load (.local "r")) (.alen (.local "a"))) false)] []), (.ite (.nullcmp "notnull" (.load (.local "b"))) [(.checkNonnull (.local "b")), (.assign "r" (.binop "iadd" (.load (.local "r")) (.binop "imul" (.const .I "2") (.alen (.local "b")))) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "78d361c05b7893db72f2463b299690ec05bca0de7ce6c4f32f5c98590683f2ee"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.KtNullableOptionKt#fillIfPresent([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#isMissing([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#lenOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#longSum([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#makeFillLen(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#makeThenLen(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#maybeNew(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#orNew([II)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#passAlong([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#rowCount([[I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#rowLen([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtNullableOptionKt#twoNullable([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
