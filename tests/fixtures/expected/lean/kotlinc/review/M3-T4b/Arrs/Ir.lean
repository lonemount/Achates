import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#bytes([BI)I", params := [{ name := "b", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.store (.elem (.local "b") (.load (.local "i"))) (.conv "i2b" (.binop "iadd" (.load (.local "t1")) (.const .I "1")))), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "b") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#early([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "l3", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "iand" (.load (.local "i")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "a") (.binop "iand" (.load (.local "i")) (.const .I "1")))) false), (.ite (.cmp "icmpgt" (.load (.local "t1")) (.const .I "5")) [(.brk 0)] []), (.assign "l3" (.binop "iand" (.load (.local "i")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "l3")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.store (.elem (.local "a") (.load (.local "l3"))) (.binop "iadd" (.load (.local "t2")) (.const .I "2"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#fillTwo([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "iand" (.load (.local "i")) (.const .I "1"))), (.store (.elem (.local "a") (.binop "iand" (.load (.local "i")) (.const .I "1"))) (.load (.local "i"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "iand" (.load (.local "i")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "a") (.binop "iand" (.load (.local "i")) (.const .I "1")))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.binop "iand" (.load (.local "i")) (.const .I "1"))), (.store (.elem (.local "b") (.binop "iand" (.load (.local "i")) (.const .I "1"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#fresh(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "i", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.load (.local "n")) false)] [(.assign "s0" (.const .I "0") false)]), (.checkNewsize (.load (.local "s0"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "s0"))) false), (.assign "t" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.store (.elem (.local "t") (.load (.local "i"))) (.load (.local "i"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#rows([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.load (.local "k")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.load (.local "k")) (.const .I "1")))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.store (.elem (.local "r") (.const .I "0")) (.load (.local "k"))), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.load (.local "k")) (.const .I "1"))), (.assign "t2" (.load (.elem (.local "m") (.binop "iand" (.load (.local "k")) (.const .I "1")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.checkNonnull (.local "r")), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t3")) (.const .I "10")) (.alen (.local "r")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#sizeOrNeg([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "-1") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#swapRows([[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.assign "t1" (.load (.elem (.local "m") (.const .I "1"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#unitWrite([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ArrsKt#whenElem([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.switch (.load (.local "t1")) [(["0"], [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.const .I "1")), (.assign "s0" (.const .I "10") false)]), (["1"], [(.assign "s0" (.const .I "20") false)])] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "isub" (.load (.local "t2")) (.const .I "1"))), (.assign "s0" (.const .I "30") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "83b6cd755dc515a18bb868df4c1dda93944bea818dedfac3e3ed45e359b28202"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.ArrsKt#bytes([BI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#early([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#fillTwo([I[II)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#fresh(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#rows([[II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#sizeOrNeg([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#unitWrite([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.ArrsKt#whenElem([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
