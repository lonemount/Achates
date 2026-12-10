import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Arrays#copyOf([II)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "r" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "i"))), (.store (.elem (.local "r") (.load (.local "i"))) (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Arrays#fill([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "l3", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "v")) (.const .I "1"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Integer#bitCount(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "x")) (.const .I "255"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Integer#numberOfLeadingZeros(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.const .I "24"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Integer#rotateLeft(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.load (.local "d")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaJdkAbs(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaJdkBits(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "java.lang.Integer#numberOfLeadingZeros(I)I" [(.load (.local "x"))] none)), (.assign "t3" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "1")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaJdkCopyOf([II)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.load (.local "n"))] none)), (.checkNonnull (.local "t1")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaJdkFill([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaJdkMinMax(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#min(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "java.lang.Math#max(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "3")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaOwnAbs(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.Math#abs(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaOwnBits(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "spec.Integer#numberOfLeadingZeros(I)I" [(.load (.local "x"))] none)), (.assign "t3" (.call "spec.Integer#rotateLeft(II)I" [(.load (.local "x")), (.const .I "1")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaOwnCopyOf([II)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "spec.Arrays#copyOf([II)[I" [(.load (.local "a")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaOwnFill([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "spec.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkLookalikeKt#viaOwnMinMax(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.Math#min(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "t2" (.call "spec.Math#max(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "3")) (.load (.local "t2")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Math#abs(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.unop "ineg" (.load (.local "x"))) false)] [(.assign "s0" (.load (.local "x")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Math#max(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Math#min(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.load (.local "b")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "75f56edbbfc203a6d62f9011fea8f3b71ee1faf1d33f764b9764066e3e029f24"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Arrays#copyOf([II)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Arrays#fill([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Integer#bitCount(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Integer#numberOfLeadingZeros(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Integer#rotateLeft(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaJdkAbs(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaJdkBits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaJdkCopyOf([II)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaJdkFill([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaJdkMinMax(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaOwnAbs(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaOwnBits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaOwnCopyOf([II)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaOwnFill([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkLookalikeKt#viaOwnMinMax(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Math#abs(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Math#max(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Math#min(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
