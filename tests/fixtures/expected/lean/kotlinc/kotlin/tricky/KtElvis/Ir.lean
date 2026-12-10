import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#arrays([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }], body := [(.checkNonnull (.local "b")), (.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0" (.load (.local "b")) false)] []), (.checkNonnull (.local "s0")), (.ret (some (.alen (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I", params := [{ name := "c", ty := (.cls "tricky.Cell"), nullable := true, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "tricky.Cell") }, { name := "k", ty := (.cls "tricky.Cell") }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "c")) false), (.ite (.nullcmp "isnull" (.load (.local "c"))) [(.ret (some (.load (.local "d"))))] []), (.assign "k" (.load (.local "s0")) false), (.checkNonnull (.local "k")), (.assign "t1" (.load (.field (.local "k") "tricky.Cell" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#firstOr([II)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t1", ty := .I }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.load (.local "d"))))] []), (.assign "b" (.load (.local "s0")) false), (.checkNonnull (.local "b")), (.ite (.cmp "icmpne" (.alen (.local "b")) (.const .I "0")) [(.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t1" (.load (.elem (.local "b") (.const .I "0"))) false), (.assign "s0_1" (.load (.local "t1")) false)] [(.assign "s0_1" (.load (.local "d")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#fresh([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "s0" (.load (.local "t1")) false)] []), (.checkNonnull (.local "s0")), (.ret (some (.alen (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#lenChain([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0" (.load (.local "b")) false), (.ite (.nullcmp "isnull" (.load (.local "b"))) [(.assign "s0_1" (.const .I "0") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)])] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#lenOr([II)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.load (.local "d")) false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#sumOr([II)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "-1")))] []), (.assign "b" (.load (.local "s0")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "b")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "b"))) [(.brk 0)] []), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtElvisKt#writeOr([III)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "0")))] []), (.assign "b" (.load (.local "s0")) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.store (.elem (.local "b") (.load (.local "i"))) (.load (.local "v"))), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "tricky.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "02baca62e0a9c92b1216aa63d0b7a9faf38e923a71db9b22a080ec7904c72042"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtElvisKt#cellOr(Ltricky/Cell;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtElvisKt#firstOr([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtElvisKt#lenChain([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtElvisKt#lenOr([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtElvisKt#sumOr([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtElvisKt#writeOr([III)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
