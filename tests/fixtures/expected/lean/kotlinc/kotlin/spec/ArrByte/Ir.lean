import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#addTo([BII)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2b" (.binop "iadd" (.load (.local "t1")) (.load (.local "x"))))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#fresh(II)[B", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .B), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "a", ty := (.arr .B) }, { name := "i", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .B) (.load (.local "n"))) false), (.assign "a" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2b" (.binop "iadd" (.load (.local "v")) (.load (.local "i"))))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#load([BI)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#loadUnsigned([BI)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.binop "iand" (.load (.local "t1")) (.const .I "255"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#packSigned([B)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t2" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t3" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "3")), (.assign "t4" (.load (.elem (.local "a") (.const .I "3"))) false), (.ret (some (.binop "ior" (.binop "ior" (.binop "ior" (.binop "ishl" (.load (.local "t1")) (.const .I "24")) (.binop "ishl" (.load (.local "t2")) (.const .I "16"))) (.binop "ishl" (.load (.local "t3")) (.const .I "8"))) (.load (.local "t4")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#packUnsigned([B)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t2" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t3" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "3")), (.assign "t4" (.load (.elem (.local "a") (.const .I "3"))) false), (.ret (some (.binop "ior" (.binop "ior" (.binop "ior" (.binop "ishl" (.binop "iand" (.load (.local "t1")) (.const .I "255")) (.const .I "24")) (.binop "ishl" (.binop "iand" (.load (.local "t2")) (.const .I "255")) (.const .I "16"))) (.binop "ishl" (.binop "iand" (.load (.local "t3")) (.const .I "255")) (.const .I "8"))) (.binop "iand" (.load (.local "t4")) (.const .I "255")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#roundTrip([BII)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2b" (.load (.local "v")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#store([BII)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2b" (.load (.local "v")))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#storeConst([BI)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.const .I "-56")), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#sum([B)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrByteKt#sumUnsigned([B)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iand" (.load (.local "t1")) (.const .I "255"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "631966ffcbac0f57bc326b60045a3d845afd11d4d1624cfa12315ddb83d6da4f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArrByteKt#addTo([BII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#fresh(II)[B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#load([BI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#loadUnsigned([BI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#packSigned([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#packUnsigned([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#roundTrip([BII)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#store([BII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#storeConst([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#sum([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrByteKt#sumUnsigned([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
