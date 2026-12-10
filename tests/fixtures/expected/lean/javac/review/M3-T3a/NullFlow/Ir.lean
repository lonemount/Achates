import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#afterSureNpe([[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.assign "t2" (.load (.elem (.local "m") (.const .I "1"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#freshRows(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "k"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "k"))]) false), (.assign "g" (.load (.local "t1")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.assign "s" (.binop "iadd" (.load (.local "s")) (.alen (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#loopNull([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "i", ty := .I }], body := [(.assign "t" (.load (.local "a")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpgt" (.load (.local "i")) (.const .I "2")) [(.assign "t" (.const (.arr .I) "null") false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#maybeNullRowStore([[I[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "c")) (.const .I "1")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#maybeNullTested([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "c")) (.const .I "1")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "t" (.load (.local "s0")) false), (.ite (.nullcmp "isnull" (.load (.local "t"))) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#nullCopy(I)I", params := [{ name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "c")) (.const .I "1")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#nullRowRead([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "c")) (.const .I "1")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#nullThenAssign([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "c")) (.const .I "1")) (.const .I "0")) [(.assign "t" (.load (.local "a")) false)] [(.assign "t" (.load (.local "a")) false)]), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#nullThenCheck(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.load (.local "n"))))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#retNullDead([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.store (.elem (.local "t2") (.const .I "0")) (.load (.local "t1"))), (.ret (some (.const (.arr .I) "null")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullFlow#storeNullDead([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "x", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "x" (.load (.local "t2")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.const (.arr .I) "null"))] []), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9aa97aa55c2dca737934aaa63a7e66e2d5af7718a476292a9405ef4660031100"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NullFlow#afterSureNpe([[I)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#freshRows(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#loopNull([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#maybeNullTested([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#nullCopy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#nullRowRead([[II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#nullThenAssign([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#nullThenCheck(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#retNullDead([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullFlow#storeNullDead([[II)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
