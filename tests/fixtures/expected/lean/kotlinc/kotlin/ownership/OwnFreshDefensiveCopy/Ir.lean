import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshDefensiveCopyKt#copy([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "a"))) false), (.assign "c" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshDefensiveCopyKt#copyLong([J)[J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .J), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "c", ty := (.arr .J) }, { name := "i", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .J) (.alen (.local "a"))) false), (.assign "c" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshDefensiveCopyKt#replaceByCopy([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "src", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "j", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "src" (.load (.local "t1")) false), (.checkNonnull (.local "src")), (.checkNewsize (.alen (.local "src"))), (.assign "t2" (.newarray (.arr .I) (.alen (.local "src"))) false), (.assign "c" (.load (.local "t2")) false), (.assign "j" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "src")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "src"))) [(.brk 0)] []), (.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "src") (.load (.local "j")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "j"))), (.store (.elem (.local "c") (.load (.local "j"))) (.load (.local "t3"))), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.store (.elem (.local "m") (.load (.local "i"))) (.load (.local "c"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2e401a417e98a535e920908527ef6b4224b836279d241a6fcc0b79098aa1a825"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnFreshDefensiveCopyKt#copy([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshDefensiveCopyKt#copyLong([J)[J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshDefensiveCopyKt#replaceByCopy([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
