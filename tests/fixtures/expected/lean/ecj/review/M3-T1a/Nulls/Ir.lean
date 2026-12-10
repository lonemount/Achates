import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#elemJoin(Z[I[II)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "s0") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#joinOne(Z[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.assign "r" (.load (.local "s0")) false), (.ite (.nullcmp "notnull" (.load (.local "r"))) [(.checkNonnull (.local "r")), (.assign "s0_1" (.alen (.local "r")) false)] [(.assign "s0_1" (.const .I "-1") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#joinTwoNull(Z)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [] []), (.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#lenJoin(Z[I[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.checkNonnull (.local "s0")), (.ret (some (.alen (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#lenNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#loopNull(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.nullcmp "isnull" (.load (.local "t"))) [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t") (.const .I "0"))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#mixedSlot(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "o", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.assign "o" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "o" (.load (.local "t1")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "o"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#nullIndex([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "r" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "i")) (.const .I "0")) [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "r" (.load (.local "t1")) false)] []), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#nullThenArr(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := (.arr .I) }, { name := "s0", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "a" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.assign "s0" (.const .I "8") false)] [(.assign "s0" (.const .I "7") false)]), (.ret (some (.load (.local "s0"))))] []), (.checkNewsize (.binop "iadd" (.load (.local "n")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.load (.local "n")) (.const .I "1"))) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#objNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#paramNull([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.assign "a" (.const (.arr .I) "null") false), (.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#retNull(ZI)[I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#reuseName(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "a" (.const (.arr .I) "null") false), (.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "1")) false)] []), (.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "n"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#storeJoin(Z[I[III)V", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.load (.local "i"))), (.store (.elem (.local "s0") (.load (.local "i"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#storeNull(I)V", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#switchNull(I[I[I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.switch (.load (.local "k")) [(["0"], [(.assign "r" (.const (.arr .I) "null") false)]), (["1"], [(.assign "r" (.load (.local "a")) false)])] [(.assign "r" (.load (.local "b")) false)]), (.ite (.nullcmp "notnull" (.load (.local "r"))) [(.checkNonnull (.local "r")), (.assign "s0" (.alen (.local "r")) false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nulls#twoNull(Z)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t3", ty := (.arr .J) }, { name := "t4", ty := .J }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "t3" (.const (.arr .J) "null") false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.ret (some (.conv "l2i" (.load (.local "t4")))))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c099be4255820c2351b271af6f143107e6285d6d6853aad25c1a4d265c3ac767"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Nulls#joinOne(Z[I)I", [], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#joinTwoNull(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#lenNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#loopNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#mixedSlot(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#nullIndex([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#nullThenArr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#objNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#paramNull([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#reuseName(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#storeNull(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nulls#twoNull(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
