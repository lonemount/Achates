import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#bytesOf(I)[B", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .B), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "r", ty := (.arr .B) }, { name := "i", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .B) (.load (.local "n"))) false), (.assign "r" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "i"))), (.store (.elem (.local "r") (.load (.local "i"))) (.conv "i2b" (.load (.local "i")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#copy([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "a"))) false), (.assign "c" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#earlyFresh(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "i", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.const .I "0")), (.assign "t1" (.newarray (.arr .I) (.const .I "0")) false), (.ret (some (.load (.local "t1"))))] []), (.checkNewsize (.load (.local "n"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "a" (.load (.local "t2")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "imul" (.load (.local "i")) (.load (.local "i")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#fresh(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#grid(II)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#reverseCopy([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.alen (.local "a"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "a"))) false), (.assign "c" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.binop "isub" (.binop "isub" (.alen (.local "a")) (.const .I "1")) (.load (.local "i")))), (.store (.elem (.local "c") (.binop "isub" (.binop "isub" (.alen (.local "a")) (.const .I "1")) (.load (.local "i")))) (.load (.local "t2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#single(I)[I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.store (.elem (.local "r") (.const .I "0")) (.load (.local "x"))), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnRef#zeros()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "af9514607426231d44ccafc423a73c3b804fba939a6f8b17bb19a4fe9efa1937"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ExitReturnRef#bytesOf(I)[B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#copy([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#earlyFresh(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#fresh(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#grid(II)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#reverseCopy([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#single(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnRef#zeros()[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
