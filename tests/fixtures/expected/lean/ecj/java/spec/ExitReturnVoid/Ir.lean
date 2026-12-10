import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#earlyReturn([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "0")) [(.ret none)] []), (.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.const .I "1")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#fillAll([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#firstMatch([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "n"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)]), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#noopArray([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#noopScalar(I)V", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#twoArrays([I[J)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.store (.elem (.local "b") (.const .I "0")) (.const .J "2")), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnVoid#zeroFirst([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "0")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "04fa9dd88ada2450adba4af894308e4da76650f855d5e5d2928d07f3d68eda59"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ExitReturnVoid#earlyReturn([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnVoid#fillAll([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnVoid#firstMatch([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnVoid#noopArray([I)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnVoid#noopScalar(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnVoid#twoArrays([I[J)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnVoid#zeroFirst([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
