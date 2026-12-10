import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#bools([ZI)I", params := [{ name := "b", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IntrinsicsKt#box([Ljava/lang/Integer;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "[Ljava/lang/Integer;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#bump([BI)V", params := [{ name := "b", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "b") (.load (.local "i")))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "i"))), (.store (.elem (.local "b") (.load (.local "i"))) (.conv "i2b" (.binop "iadd" (.load (.local "t1")) (.const .I "1")))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#byteParam(B[B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.load (.local "b_1"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#callPriv([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "review.IntrinsicsKt#priv([I)I" [(.load (.local "a"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#chars([CI)C", params := [{ name := "c", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "c") (.load (.local "i")))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#fill([JJ)V", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "l4", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l4" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#firstOrNull([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.block 0 [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "a")), (.ite (.cmp "icmpne" (.alen (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "s0" (.load (.local "t1")) false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#flags([ZI)Z", params := [{ name := "f", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }, { name := "s2", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "f")), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "f") (.load (.local "i")))) false), (.assign "s0" (.load (.local "f")) false), (.assign "s1" (.load (.local "i")) false), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.assign "s2" (.const .I "0") false)] [(.assign "s2" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.load (.local "s1"))), (.store (.elem (.local "s0") (.load (.local "s1"))) (.load (.local "s2"))), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "f") (.load (.local "i")))) false), (.ret (some (.conv "toBool" (.load (.local "t2")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IntrinsicsKt#grid(I)[[I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#idx([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IntrinsicsKt#last([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.ArraysKt#getLastIndex([I)I") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#letSize([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }, { name := "it", ty := (.arr .I) }, { name := "_i_a__let_IntrinsicsKt_letSize_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "-1") false)] [(.assign "it" (.load (.local "s0")) false), (.assign "_i_a__let_IntrinsicsKt_letSize_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.assign "s0_1" (.alen (.local "it")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#lit()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l0", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "l0" (.load (.local "t1")) false), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "0")), (.store (.elem (.local "l0") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "1")), (.store (.elem (.local "l0") (.const .I "1")) (.const .I "2")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "2")), (.store (.elem (.local "l0") (.const .I "2")) (.const .I "3")), (.ret (some (.load (.local "l0"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#longs([JI)J", params := [{ name := "l", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "l")), (.checkNonnull (.local "l")), (.checkIndex (.local "l") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "l") (.load (.local "i")))) false), (.ret (some (.binop "ladd" (.load (.local "t1")) (.const .J "1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#maybe([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "s0_1" (.const .I "-1") false)] [(.checkNonnull (.local "s0")), (.assign "s0_1" (.alen (.local "s0")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#mk(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "l2", ty := (.arr .I) }, { name := "l3", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "l2" (.load (.local "t1")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l1")) (.load (.local "n"))) [(.brk 0)] []), (.assign "l3" (.load (.local "l1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.load (.local "l3"))), (.store (.elem (.local "l2") (.load (.local "l3"))) (.binop "imul" (.load (.local "l3")) (.const .I "2"))), (.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false)]), (.ret (some (.load (.local "l2"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#narrow(BCS)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "c_1", ty := .I }, { name := "s_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "b_1")) (.load (.local "c_1"))) (.load (.local "s_1")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#nested([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l3", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "l6", ty := .I }, { name := "l7", ty := .I }, { name := "t2", ty := .I }, { name := "y", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "s" (.const .I "0") false), (.assign "l3" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l4" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "l3")))) false), (.assign "x" (.load (.local "t1")) false), (.assign "l6" (.const .I "0") false), (.checkNonnull (.local "b")), (.assign "l7" (.alen (.local "b")) false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "l6")) (.load (.local "l7"))) [(.brk 1)] []), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.load (.local "l6"))), (.assign "t2" (.load (.elem (.local "b") (.load (.local "l6")))) false), (.assign "y" (.load (.local "t2")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "x")) (.load (.local "y")))) false), (.assign "l6" (.binop "iadd" (.load (.local "l6")) (.const .I "1")) false)]), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#priv([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#retByte(I)B", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#shorts([SII)V", params := [{ name := "s", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.checkIndex (.local "s") (.load (.local "i"))), (.store (.elem (.local "s") (.load (.local "i"))) (.conv "i2s" (.load (.local "v")))), (.ret none)], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#size([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IntrinsicsKt#sumExt([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.collections.ArraysKt#sum([I)I") }])

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#total([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l2"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "l2")))) false), (.assign "x" (.load (.local "t1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "x"))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#twoD([[II)I", params := [{ name := "g", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "g")), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IntrinsicsKt#ub-GBYM_sE([B)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.UByteArray#getSize-impl([B)I") }])

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#varargs([I)I", params := [{ name := "v", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "v")), (.checkNonnull (.local "v")), (.ret (some (.alen (.local "v"))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IntrinsicsKt#whenNull([I)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.nullcmp "notnull" (.load (.local "a"))) [(.checkNonnull (.local "a")), (.assign "s0" (.alen (.local "a")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e471e3d07f1e3ac9a24c6063de47d82a5b6c16f4895f08a5f67b16d63dd1a0cc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.IntrinsicsKt#bools([ZI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#bump([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#byteParam(B[B)I", [1], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#callPriv([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#chars([CI)C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#fill([JJ)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#firstOrNull([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#flags([ZI)Z", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#idx([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#letSize([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#lit()[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#longs([JI)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#maybe([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#mk(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#narrow(BCS)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#nested([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#priv([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#retByte(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#shorts([SII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#size([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#total([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#twoD([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#varargs([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.IntrinsicsKt#whenNull([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
