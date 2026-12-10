import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#armsNested(ZZIII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "g", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "g_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "g_1" (.conv "ofBool" (.load (.local "g"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "c")) false)] [(.ite (.cmp "icmpeq" (.load (.local "g_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#bucket(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "100")) [(.assign "s0" (.const .I "3") false)] [(.assign "s0" (.const .I "2") false)])] [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "-100")) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#clampRange(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.load (.local "lo"))) [(.ite (.cmp "icmple" (.load (.local "x")) (.load (.local "hi"))) [(.assign "s0" (.load (.local "x")) false)] [(.assign "s0" (.load (.local "hi")) false)])] [(.assign "s0" (.load (.local "lo")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#fourWay(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmpge" (.load (.local "b")) (.const .I "0")) [(.assign "s0" (.const .I "4") false)] [(.assign "s0" (.const .I "3") false)])] [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "2") false)] [(.assign "s0" (.const .I "1") false)])])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#median3(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "c"))) [(.ite (.cmp "icmple" (.load (.local "b")) (.load (.local "c"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "c")) false)])] [(.assign "s0" (.load (.local "a")) false)])] [(.ite (.cmp "icmple" (.load (.local "b")) (.load (.local "c"))) [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "c"))) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.load (.local "c")) false)])] [(.assign "s0" (.load (.local "b")) false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#sign(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "-1") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryNestedKt#signLong(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .J "0") false)] [(.assign "s0" (.const .J "-1") false)])] [(.assign "s0" (.const .J "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3b7a62b2276677cdc9ac36d29449abf203d39591edf7c197a0c5dbcd24b3c486"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TernaryNestedKt#armsNested(ZZIII)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryNestedKt#bucket(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryNestedKt#clampRange(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryNestedKt#fourWay(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryNestedKt#median3(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryNestedKt#sign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryNestedKt#signLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
