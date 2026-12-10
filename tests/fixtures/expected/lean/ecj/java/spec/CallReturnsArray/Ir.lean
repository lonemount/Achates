import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#chain(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.call "spec.CallReturnsArray#make(II)[I" [(.load (.local "n")), (.const .I "5")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#copyOf([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "a"))) false), (.assign "r" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "i"))), (.store (.elem (.local "r") (.load (.local "i"))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#grid(II)[[I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "r"))), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "r")), (.load (.local "c"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#gridSum(II)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.assign "t1" (.call "spec.CallReturnsArray#grid(II)[[I" [(.load (.local "r")), (.load (.local "c"))] none)), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.store (.elem (.local "t2") (.const .I "0")) (.const .I "4")), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t3" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.checkNonnull (.local "g")), (.ret (some (.binop "iadd" (.load (.local "t4")) (.alen (.local "g")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#keep([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.call "spec.CallReturnsArray#make(II)[I" [(.load (.local "n")), (.const .I "1")] none)), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#make(II)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "i", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.store (.elem (.local "t") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#makeAndSet(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "t1" (.call "spec.CallReturnsArray#make(II)[I" [(.load (.local "n")), (.const .I "0")] none)), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "9")), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#twoCalls(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.call "spec.CallReturnsArray#make(II)[I" [(.load (.local "n")), (.const .I "1")] none)), (.assign "a" (.load (.local "t1")) false), (.assign "t2" (.call "spec.CallReturnsArray#copyOf([I)[I" [(.load (.local "a"))] none)), (.assign "b" (.load (.local "t2")) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.store (.elem (.local "b") (.const .I "0")) (.const .I "7")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t3" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t4" (.load (.elem (.local "b") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t3")) (.load (.local "t4"))) (.alen (.local "a")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#useMade(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallReturnsArray#make(II)[I" [(.load (.local "n")), (.const .I "3")] none)), (.assign "t" (.load (.local "t1")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "t")), (.ret (some (.binop "iadd" (.load (.local "s")) (.alen (.local "t")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallReturnsArray#viaCopy([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.call "spec.CallReturnsArray#copyOf([I)[I" [(.load (.local "a"))] none)), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t2" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.store (.elem (.local "c") (.const .I "0")) (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t3" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t4" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "92c02dfd14d1fc7f0340b429562bd10c8c795439fd31a854b002cbe389285b31"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallReturnsArray#chain(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#copyOf([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#grid(II)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#gridSum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#keep([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#make(II)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#makeAndSet(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#twoCalls(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#useMade(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallReturnsArray#viaCopy([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
