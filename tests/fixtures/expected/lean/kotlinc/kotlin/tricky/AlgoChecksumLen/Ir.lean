import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#adlerInts([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s1" (.const .I "1") false), (.assign "s2" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.const .I "65521")), (.assign "s1" (.binop "irem" (.binop "iadd" (.load (.local "s1")) (.binop "iand" (.load (.local "t1")) (.const .I "255"))) (.const .I "65521")) false), (.checkDivisor (.const .I "65521")), (.assign "s2" (.binop "irem" (.binop "iadd" (.load (.local "s2")) (.load (.local "s1"))) (.const .I "65521")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "s2")) (.const .I "16")) (.load (.local "s1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#adlerSigned([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s1" (.const .I "1") false), (.assign "s2" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.const .I "65521")), (.assign "s1" (.binop "irem" (.binop "iadd" (.load (.local "s1")) (.load (.local "t1"))) (.const .I "65521")) false), (.checkDivisor (.const .I "65521")), (.assign "s2" (.binop "irem" (.binop "iadd" (.load (.local "s2")) (.load (.local "s1"))) (.const .I "65521")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "s2")) (.const .I "16")) (.load (.local "s1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#crc32([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "crc", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "crc" (.const .I "-1") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.AlgoChecksumLenKt#crcStep(II)I" [(.load (.local "crc")), (.load (.local "t1"))] none)), (.assign "crc" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ixor" (.load (.local "crc")) (.const .I "-1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#crc64([J)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "crc", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "crc" (.const .J "-1") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J" [(.load (.local "crc")), (.load (.local "t1"))] none)), (.assign "crc" (.load (.local "t2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "lxor" (.load (.local "crc")) (.const .J "-1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#crcStep(II)I", params := [{ name := "crc0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "crc", ty := .I }, { name := "k", ty := .I }], body := [(.assign "crc" (.binop "ixor" (.load (.local "crc0")) (.binop "iand" (.load (.local "b")) (.const .I "255"))) false), (.assign "k" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "8")) [(.brk 0)] []), (.assign "crc" (.binop "ixor" (.binop "iushr" (.load (.local "crc")) (.const .I "1")) (.binop "iand" (.const .I "-306674912") (.unop "ineg" (.binop "iand" (.load (.local "crc")) (.const .I "1"))))) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.ret (some (.load (.local "crc"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J", params := [{ name := "crc0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "crc", ty := .J }, { name := "k", ty := .I }], body := [(.assign "crc" (.binop "lxor" (.load (.local "crc0")) (.binop "land" (.load (.local "b")) (.const .J "255"))) false), (.assign "k" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "8")) [(.brk 0)] []), (.assign "crc" (.binop "lxor" (.binop "lushr" (.load (.local "crc")) (.const .I "1")) (.binop "land" (.const .J "-3932672073523589310") (.unop "lneg" (.binop "land" (.load (.local "crc")) (.const .J "1"))))) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.ret (some (.load (.local "crc"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#fletcherLongs([J)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "s1" (.const .I "0") false), (.assign "s2" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.const .I "255")), (.assign "s1" (.binop "irem" (.binop "iadd" (.load (.local "s1")) (.conv "l2i" (.binop "land" (.load (.local "t1")) (.const .J "255")))) (.const .I "255")) false), (.checkDivisor (.const .I "255")), (.assign "s2" (.binop "irem" (.binop "iadd" (.load (.local "s2")) (.load (.local "s1"))) (.const .I "255")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "s2")) (.const .I "8")) (.load (.local "s1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoChecksumLenKt#rollHash([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "h", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "h" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "h" (.binop "ixor" (.binop "ior" (.binop "ishl" (.load (.local "h")) (.const .I "5")) (.binop "iushr" (.load (.local "h")) (.const .I "27"))) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "h"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "eb789452468e5fd16fec1af52c77e86d830b1117b018612430ad7e92ba29803b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoChecksumLenKt#adlerInts([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#adlerSigned([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#crc32([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#crc64([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#crcStep(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#crcStepLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#fletcherLongs([J)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoChecksumLenKt#rollHash([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
