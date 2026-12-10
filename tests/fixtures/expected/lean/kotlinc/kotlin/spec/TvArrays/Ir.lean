import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#fill(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNewsize (.binop "iand" (.load (.local "n")) (.const .I "15"))), (.assign "t1" (.newarray (.arr .I) (.binop "iand" (.load (.local "n")) (.const .I "15"))) false), (.assign "a" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "imul" (.load (.local "i")) (.load (.local "i")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "t2" (.call "spec.TvArraysKt#sum([I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#freshLen(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#nullLocal(ZI)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.assign "a" (.load (.local "s0")) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#readBack([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#rowLen([[II)I", params := [{ name := "g", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "g")), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#storeBool(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }, { name := "a", ty := (.arr .Z) }, { name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "s0_1", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .Z) (.const .I "2")) false), (.assign "a" (.load (.local "t1")) false), (.assign "s0" (.load (.local "a")) false), (.assign "s1" (.const .I "1") false), (.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "v")) (.const .I "1")) (.const .I "0")) [(.assign "s2" (.const .I "0") false)] [(.assign "s2" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.load (.local "s1"))), (.store (.elem (.local "s0") (.load (.local "s1"))) (.load (.local "s2"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t2" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "t2"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t3" (.load (.elem (.local "a") (.const .I "0"))) false), (.ite (.cmp "icmpeq" (.load (.local "t3")) (.const .I "0")) [(.assign "s0_1" (.const .I "0") false)] [(.assign "s0_1" (.const .I "1") false)]), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t4" (.load (.elem (.local "a") (.const .I "1"))) false), (.ite (.cmp "icmpeq" (.load (.local "t4")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "2") false)]), (.ret (some (.binop "iadd" (.load (.local "s0_1")) (.load (.local "s1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#storeByte(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "a", ty := (.arr .B) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .B) (.const .I "2")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.conv "i2b" (.load (.local "v")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.store (.elem (.local "a") (.const .I "1")) (.conv "i2b" (.binop "ishr" (.load (.local "v")) (.const .I "8")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t3" (.load (.elem (.local "a") (.const .I "1"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t2")) (.const .I "1000")) (.load (.local "t3")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#storeChar(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "a", ty := (.arr .C) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .C) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.conv "i2c" (.load (.local "v")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#storeLong(J)J", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "a", ty := (.arr .J) }, { name := "t2", ty := .J }, { name := "t3", ty := .J }, { name := "t4", ty := .J }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .J) (.const .I "3")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.store (.elem (.local "a") (.const .I "2")) (.load (.local "v"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "lshr" (.load (.local "v")) (.const .I "32"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t3" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t4" (.load (.elem (.local "a") (.const .I "1"))) false), (.ret (some (.binop "ladd" (.binop "ladd" (.load (.local "t2")) (.load (.local "t3"))) (.load (.local "t4")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#storeShort(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "a", ty := (.arr .S) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .S) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.conv "i2s" (.load (.local "v")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#sum([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#sumEmpty()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "0")), (.assign "t1" (.newarray (.arr .I) (.const .I "0")) false), (.assign "t2" (.call "spec.TvArraysKt#sum([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#sumRows([[I)I", params := [{ name := "g", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "g")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "g")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "g"))) [(.brk 0)] []), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.assign "s" (.binop "iadd" (.load (.local "s")) (.alen (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#writeBool([ZIZ)V", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofBool" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v_1"))), (.ret none)], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#writeByte([BII)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2b" (.load (.local "v")))), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#writeChar([CII)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2c" (.load (.local "v")))), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#writeInt([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#writeLong([JIJ)V", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#writeShort([SII)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2s" (.load (.local "v")))), (.ret none)], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvArraysKt#zeroLen()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "0")), (.assign "t1" (.newarray (.arr .I) (.const .I "0")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "23b0e8e27928fa291d55f1ec094edb5af2e930843d821bf3d70dbf23831989ba"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvArraysKt#fill(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#freshLen(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#nullLocal(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#readBack([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#rowLen([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#storeBool(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#storeByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#storeChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#storeLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#storeShort(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#sum([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#sumEmpty()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#sumRows([[I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#writeBool([ZIZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#writeByte([BII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#writeChar([CII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#writeInt([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#writeLong([JIJ)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#writeShort([SII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvArraysKt#zeroLen()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
