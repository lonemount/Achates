import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#at([IJ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.load (.local "i")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.load (.local "i"))))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#atComposed([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .J }, { name := "t1", ty := .I }], body := [(.assign "i" (.binop "lor" (.binop "lshl" (.conv "i2l" (.load (.local "hi"))) (.const .I "32")) (.binop "land" (.conv "i2l" (.load (.local "lo"))) (.const .J "4294967295"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.load (.local "i")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.load (.local "i"))))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.binop "lushr" (.load (.local "i")) (.const .I "32")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.binop "lushr" (.load (.local "i")) (.const .I "32"))))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#atMasked([IJ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.binop "land" (.load (.local "i")) (.const .J "2147483647")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.binop "land" (.load (.local "i")) (.const .J "2147483647"))))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#byteAt([BJ)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.load (.local "i")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.load (.local "i"))))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#guarded([IJ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.conv "i2l" (.alen (.local "a")))) (.const .I "0")) [(.assign "s0" (.const .I "-1") false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.load (.local "i")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.load (.local "i"))))) false), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#longAt([JJ)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.load (.local "i")))), (.assign "t1" (.load (.elem (.local "a") (.conv "l2i" (.load (.local "i"))))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#store([IJI)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.conv "l2i" (.load (.local "i")))), (.store (.elem (.local "a") (.conv "l2i" (.load (.local "i")))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitBoundsLongIndex#viaLength([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "n", ty := .J }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "n" (.conv "i2l" (.alen (.local "a"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "isub" (.conv "l2i" (.load (.local "n"))) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "a") (.binop "isub" (.conv "l2i" (.load (.local "n"))) (.const .I "1")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6d372e02384cbfb910a9f0671ddaf961ab78748e38f9e16b5cf836fe31e26a6b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitBoundsLongIndex#at([IJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#atComposed([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#atHighHalf([IJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#atMasked([IJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#byteAt([BJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#guarded([IJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#longAt([JJ)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#store([IJI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitBoundsLongIndex#viaLength([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
