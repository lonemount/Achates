import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeStack#lenAtJoin(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "arraylength") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeStack#loopStack(I[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iload") }, { code := "UNSUPPORTED_INSN", detail := (some "pop") }, { code := "UNSUPPORTED_INSN", detail := (some "arraylength") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeStack#mergedDropped(Z[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "pop") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeStack#mergedOrNull(ZZ[[I[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeStack#nullsJoin(Z)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.ite (.cmp "icmpeq" (.load (.local "p0_1")) (.const .I "0")) [] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeStack#rowOfMerged(Z[[[I[[[J)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_0") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeStack#sameAtJoin(Z[[I[[I)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }, { name := "s0", ty := (.arr (.arr .I)) }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.ite (.cmp "icmpeq" (.load (.local "p0_1")) (.const .I "0")) [(.assign "s0" (.load (.local "p2")) false)] [(.assign "s0" (.load (.local "p1")) false)]), (.checkNonnull (.local "s0")), (.ret (some (.alen (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MergeStack#sameLoopStack(I[[I[[I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr (.arr .I)) }], body := [(.assign "s0" (.load (.local "p1")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.assign "s0" (.load (.local "p2")) false)]), (.checkNonnull (.local "s0")), (.ret (some (.alen (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.MergeStack#storeMerged(Z[[I[[J[[[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "aastore") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ad606cc5773e499843101ac1a648d7fc872589668ca4fda738642fd1b674f9da"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.MergeStack#nullsJoin(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
