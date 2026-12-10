import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NullTable#aaloadNull(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "aaload") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#aastoreNull([[JI)V", params := [{ name := "p0", ty := (.arr (.arr .J)), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.load (.local "p1"))), (.store (.elem (.local "p0") (.load (.local "p1"))) (.const (.arr .J) "null")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NullTable#aastoreNullArray(I[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "aastore") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#baloadNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .B) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#bastoreNull(II)V", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }], body := [(.assign "t1" (.const (.arr .B) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.store (.elem (.local "t1") (.load (.local "p0"))) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#caloadNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .C) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#castoreNull(II)V", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }], body := [(.assign "t1" (.const (.arr .C) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.store (.elem (.local "t1") (.load (.local "p0"))) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#dupNullTwice(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "l1", ty := .I }, { name := "t3", ty := (.arr .J) }, { name := "t4", ty := .J }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.assign "l1" (.load (.local "t2")) false), (.assign "t3" (.const (.arr .J) "null") false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "p0"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "p0")))) false), (.ret (some (.binop "iadd" (.conv "l2i" (.load (.local "t4"))) (.load (.local "l1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#flushNullNoVar(ZI)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.ite (.cmp "icmpeq" (.load (.local "p0_1")) (.const .I "0")) [(.ret (some (.unop "ineg" (.load (.local "p1")))))] []), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NullTable#flushNullTwoTypes(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ifeq") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#flushNullVar(Z[C)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "s0", ty := (.arr .C) }, { name := "t1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.ite (.cmp "icmpeq" (.load (.local "p0_1")) (.const .I "0")) [(.assign "s0" (.load (.local "p1")) false)] [(.assign "s0" (.const (.arr .C) "null") false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.const .I "0")), (.assign "t1" (.load (.elem (.local "s0") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#ialoadNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#iastoreNull(II)V", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.store (.elem (.local "t1") (.load (.local "p0"))) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#ifnonnullNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#ifnullNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#laloadNull(I)J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.const (.arr .J) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#lastoreNull(IJ)V", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.assign "t1" (.const (.arr .J) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.store (.elem (.local "t1") (.load (.local "p0"))) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#lenNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#nullArgDeep(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "p0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "t1"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "t1")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#nullUnderDupX2([[II)[I", params := [{ name := "p0", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.load (.local "p1"))), (.store (.elem (.local "p0") (.load (.local "p1"))) (.const (.arr .I) "null")), (.ret (some (.const (.arr .I) "null")))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#returnNull()[[S", params := [], ret := { ty := (.arr (.arr .S)), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr (.arr .S)) "null")))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#saloadNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .S) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#sastoreNull(II)V", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }], body := [(.assign "t1" (.const (.arr .S) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.store (.elem (.local "t1") (.load (.local "p0"))) (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#storeNullNoType(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#storeNullOneType(I)[J", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .J), nullable := false, unsigned := false }, locals := [{ name := "l1", ty := (.arr .J) }, { name := "t1", ty := (.arr .J) }], body := [(.assign "l1" (.const (.arr .J) "null") false), (.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.checkNewsize (.load (.local "p0"))), (.assign "t1" (.newarray (.arr .J) (.load (.local "p0"))) false), (.assign "l1" (.load (.local "t1")) false)] []), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#storeNullThenLoadNull(I)[B", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .B), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr .B) "null")))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.NullTable#storeNullTwoTypes(Z)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }])

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullTable#swapNullUnder([II)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.checkIndex (.local "p0") (.load (.local "p1"))), (.assign "t1" (.load (.elem (.local "p0") (.load (.local "p1")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1059e4e2f44e81ffce157c48f93bb53644ad3cfc9ecd0c7d5da9053c22d855f4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NullTable#baloadNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#bastoreNull(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#caloadNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#castoreNull(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#dupNullTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#flushNullNoVar(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#flushNullVar(Z[C)I", [], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#ialoadNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#iastoreNull(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#ifnonnullNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#ifnullNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#laloadNull(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#lastoreNull(IJ)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#lenNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#nullArgDeep(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#saloadNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#sastoreNull(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#storeNullNoType(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullTable#swapNullUnder([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
