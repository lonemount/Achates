import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoAdlerKt#adler32([B)I", params := [{ name := "d", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "d")), (.assign "a" (.const .I "1") false), (.assign "b" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "d")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "d"))) [(.brk 0)] []), (.checkNonnull (.local "d")), (.checkIndex (.local "d") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "d") (.load (.local "i")))) false), (.checkDivisor (.const .I "65521")), (.assign "a" (.binop "irem" (.binop "iadd" (.load (.local "a")) (.binop "iand" (.load (.local "t1")) (.const .I "255"))) (.const .I "65521")) false), (.checkDivisor (.const .I "65521")), (.assign "b" (.binop "irem" (.binop "iadd" (.load (.local "b")) (.load (.local "a"))) (.const .I "65521")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "b")) (.const .I "16")) (.load (.local "a")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoAdlerKt#adler32Range([BII)I", params := [{ name := "d", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "off", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "len", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "d")), (.assign "a" (.const .I "1") false), (.assign "b" (.const .I "0") false), (.assign "i" (.load (.local "off")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.binop "iadd" (.load (.local "off")) (.load (.local "len")))) [(.brk 0)] []), (.checkNonnull (.local "d")), (.checkIndex (.local "d") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "d") (.load (.local "i")))) false), (.checkDivisor (.const .I "65521")), (.assign "a" (.binop "irem" (.binop "iadd" (.load (.local "a")) (.binop "iand" (.load (.local "t1")) (.const .I "255"))) (.const .I "65521")) false), (.checkDivisor (.const .I "65521")), (.assign "b" (.binop "irem" (.binop "iadd" (.load (.local "b")) (.load (.local "a"))) (.const .I "65521")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "b")) (.const .I "16")) (.load (.local "a")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoAdlerKt#adler32Signed([B)I", params := [{ name := "d", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "d")), (.assign "a" (.const .I "1") false), (.assign "b" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "d")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "d"))) [(.brk 0)] []), (.checkNonnull (.local "d")), (.checkIndex (.local "d") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "d") (.load (.local "i")))) false), (.checkDivisor (.const .I "65521")), (.assign "a" (.binop "irem" (.binop "iadd" (.load (.local "a")) (.load (.local "t1"))) (.const .I "65521")) false), (.checkDivisor (.const .I "65521")), (.assign "b" (.binop "irem" (.binop "iadd" (.load (.local "b")) (.load (.local "a"))) (.const .I "65521")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "b")) (.const .I "16")) (.load (.local "a")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoAdlerKt#adlerLong([B)J", params := [{ name := "d", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .J }, { name := "b", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "d")), (.assign "a" (.const .J "1") false), (.assign "b" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "d")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "d"))) [(.brk 0)] []), (.checkNonnull (.local "d")), (.checkIndex (.local "d") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "d") (.load (.local "i")))) false), (.checkDivisor (.const .J "65521")), (.assign "a" (.binop "lrem" (.binop "ladd" (.load (.local "a")) (.binop "land" (.conv "i2l" (.load (.local "t1"))) (.const .J "255"))) (.const .J "65521")) false), (.checkDivisor (.const .J "65521")), (.assign "b" (.binop "lrem" (.binop "ladd" (.load (.local "b")) (.load (.local "a"))) (.const .J "65521")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "lor" (.binop "lshl" (.load (.local "b")) (.const .I "16")) (.load (.local "a")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoAdlerKt#adlerStep(IB)I", params := [{ name := "state", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }, { name := "a", ty := .I }, { name := "b", ty := .I }], body := [(.assign "x_1" (.conv "ofByte" (.load (.local "x"))) false), (.assign "a" (.binop "iand" (.load (.local "state")) (.const .I "65535")) false), (.assign "b" (.binop "iushr" (.load (.local "state")) (.const .I "16")) false), (.checkDivisor (.const .I "65521")), (.assign "a" (.binop "irem" (.binop "iadd" (.load (.local "a")) (.binop "iand" (.load (.local "x_1")) (.const .I "255"))) (.const .I "65521")) false), (.checkDivisor (.const .I "65521")), (.assign "b" (.binop "irem" (.binop "iadd" (.load (.local "b")) (.load (.local "a"))) (.const .I "65521")) false), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "b")) (.const .I "16")) (.load (.local "a")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoAdlerKt#fletcher16([B)I", params := [{ name := "d", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "l3", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }], body := [(.checkNonnull (.local "d")), (.assign "s1" (.const .I "0") false), (.assign "s2" (.const .I "0") false), (.assign "l3" (.const .I "0") false), (.checkNonnull (.local "d")), (.assign "l4" (.alen (.local "d")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "d")), (.checkIndex (.local "d") (.load (.local "l3"))), (.assign "t1" (.load (.elem (.local "d") (.load (.local "l3")))) false), (.assign "x" (.load (.local "t1")) false), (.checkDivisor (.const .I "255")), (.assign "s1" (.binop "irem" (.binop "iadd" (.load (.local "s1")) (.binop "iand" (.load (.local "x")) (.const .I "255"))) (.const .I "255")) false), (.checkDivisor (.const .I "255")), (.assign "s2" (.binop "irem" (.binop "iadd" (.load (.local "s2")) (.load (.local "s1"))) (.const .I "255")) false), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.ret (some (.binop "ior" (.binop "ishl" (.load (.local "s2")) (.const .I "8")) (.load (.local "s1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "596b30a127e5fcc343ec6f26d9e454ce6224f3c2e0639d388a406dccd575568e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoAdlerKt#adler32([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoAdlerKt#adler32Range([BII)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoAdlerKt#adler32Signed([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoAdlerKt#adlerLong([B)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoAdlerKt#adlerStep(IB)I", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoAdlerKt#fletcher16([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
