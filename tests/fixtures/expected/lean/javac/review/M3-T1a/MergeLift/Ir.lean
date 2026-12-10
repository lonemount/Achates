import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#cloneSame(Z[[I[[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr (.arr .I)) }, { name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "o" (.load (.local "s0")) false), (.checkNonnull (.local "o")), (.ret (some (.alen (.local "o"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#loopSame(I[[I[[I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "o", ty := (.arr (.arr .I)) }, { name := "i", ty := .I }], body := [(.assign "o" (.load (.local "a")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "o" (.load (.local "b")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "o")), (.ret (some (.alen (.local "o"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#nullOne(Z[[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr (.arr .I)) }, { name := "o", ty := (.arr (.arr .I)) }, { name := "s0_1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.const (.arr (.arr .I)) "null") false)]), (.assign "o" (.load (.local "s0")) false), (.ite (.nullcmp "notnull" (.load (.local "o"))) [(.checkNonnull (.local "o")), (.assign "s0_1" (.alen (.local "o")) false)] [(.assign "s0_1" (.const .I "0") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#rowAndArr(Z[[I[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "o", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "o" (.load (.local "s0")) false), (.ite (.nullcmp "notnull" (.load (.local "o"))) [(.assign "s0_1" (.const .I "1") false)] [(.assign "s0_1" (.const .I "0") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#rowSame(Z[[I[[[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := (.arr (.arr .I)) }, { name := "s0", ty := (.arr (.arr .I)) }, { name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t1" (.load (.elem (.local "b") (.const .I "0"))) false), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "o" (.load (.local "s0")) false), (.checkNonnull (.local "o")), (.ret (some (.alen (.local "o"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#same(Z[[I[[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr (.arr .I)) }, { name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "o" (.load (.local "s0")) false), (.checkNonnull (.local "o")), (.ret (some (.alen (.local "o"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#sameObj(Z[[I[[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr (.arr .I)) }, { name := "o", ty := (.arr (.arr .I)) }, { name := "s0_1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "o" (.load (.local "s0")) false), (.ite (.nullcmp "notnull" (.load (.local "o"))) [(.assign "s0_1" (.const .I "1") false)] [(.assign "s0_1" (.const .I "0") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#serialSame(Z[[I[[I)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr (.arr .I)) }, { name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "o" (.load (.local "s0")) false), (.checkNonnull (.local "o")), (.ret (some (.alen (.local "o"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeLift#unread(Z[[I[[J)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr (.arr .J)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "o_1", ty := (.arr (.arr .J)) }, { name := "o", ty := (.arr (.arr .I)) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "o_1" (.load (.local "b")) false)] [(.assign "o" (.load (.local "a")) false)]), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ret (some (.binop "iadd" (.alen (.local "a")) (.alen (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ba87f498ba1841726446207a1f4c7dfaeea8f099f3f6369d411c944f1f7f40c5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.MergeLift#nullOne(Z[[I)I", [], [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.MergeLift#unread(Z[[I[[J)I", [], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), (.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
