import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#dupNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t3", ty := (.arr .J) }, { name := "t4", ty := .J }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "t3" (.const (.arr .J) "null") false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.ret (some (.conv "l2i" (.load (.local "t4")))))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#dupTwo(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.const (.arr .J) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.conv "l2i" (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#ifnullConst(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "0")))] []), (.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "2")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#lenConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#loopMerge(I[I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "l2", ty := (.arr .I) }], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "s0" (.load (.local "p1")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.assign "l2" (.load (.local "s0")) false), (.ite (.nullcmp "isnull" (.load (.local "l2"))) [(.ret (some (.const .I "1")))] []), (.checkNonnull (.local "l2")), (.ret (some (.alen (.local "l2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#loopNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "1")))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#nullSwapFlush([II)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s1", ty := (.arr .I) }], body := [(.assign "s1" (.load (.local "p0")) false), (.ite (.cmp "icmpne" (.load (.local "p1")) (.const .I "0")) [(.assign "p0" (.load (.local "s1")) false), (.assign "p0" (.const (.arr .I) "null") false), (.ret (some (.const .I "0")))] []), (.checkNonnull (.local "s1")), (.assign "p1" (.alen (.local "s1")) false), (.assign "p0" (.const (.arr .I) "null") false), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#retNull2()[[J", params := [], ret := { ty := (.arr (.arr .J)), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr (.arr .J)) "null")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#swapFlush([II)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s1", ty := (.arr .I) }], body := [(.assign "s1" (.load (.local "p0")) false), (.ite (.cmp "icmpne" (.load (.local "p1")) (.const .I "0")) [(.assign "p0" (.load (.local "s1")) false), (.ret (some (.const .I "0")))] []), (.assign "p0" (.load (.local "s1")) false), (.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "1")))] []), (.checkNonnull (.local "p0")), (.ret (some (.alen (.local "p0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#swapNull([I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "l2" (.load (.local "p0")) false), (.ite (.nullcmp "notnull" (.load (.local "l2"))) [(.ret (some (.const .I "7")))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#switchNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["0"], [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "1")))] [])]), (["1"], [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "2")))] [])])] [(.ret (some (.const .I "3")))]), (.ret (some (.const .I "9")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullShapes#switchTyped(I[I[J)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "s0" (.load (.local "p1")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.switch (.load (.local "p0")) [(["0"], [(.assign "p1" (.load (.local "s0")) false), (.ite (.nullcmp "notnull" (.load (.local "p1"))) [(.ret (some (.const .I "9")))] []), (.ret (some (.const .I "1")))])] [(.ret (some (.const .I "3")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c731e26000163864bd2fcbbb5eaa678a8dadfec6137dad15e3decf981fc5c5c1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NullShapes#dupNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#dupTwo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#ifnullConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#lenConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#loopMerge(I[I)I", [], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#loopNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#nullSwapFlush([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#swapFlush([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#swapNull([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#switchNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullShapes#switchTyped(I[I[J)I", [], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
