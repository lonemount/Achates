import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#callThenIgnore(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "review.NopsKt#half(I)I" [(.load (.local "n"))] none), (.call "review.NopsKt#triple(I)I" [(.load (.local "n"))] none), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#closedRangeEnds(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }], body := [(.block 0 [(.assign "acc" (.const .I "0") false), (.assign "i" (.load (.local "n")) false), (.ite (.cmp "icmple" (.load (.local "i")) (.const .I "2147483647")) [(.loop 1 [(.assign "acc" (.binop "ixor" (.load (.local "acc")) (.load (.local "i"))) false), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "2147483647")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)])] [])]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#continueInDoWhile(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }, { name := "acc", ty := .I }], body := [(.assign "k" (.load (.local "n")) false), (.assign "acc" (.const .I "0") false), (.loop 0 [(.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "-1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "k")) (.const .I "2")) (.const .I "0")) [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "k"))) false)] []), (.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#downToNegative(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpge" (.const .I "-4") (.load (.local "i"))) [(.brk 0)] []), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#emptyThen(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }], body := [(.assign "k" (.load (.local "n")) false), (.ite (.cmp "icmple" (.load (.local "k")) (.const .I "10")) [] []), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.brk 0)] []), (.ite (.cmp "icmpne" (.load (.local "k")) (.const .I "5")) [(.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "-2")) false)] []), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "-1")) false)]), (.ret (some (.load (.local "k"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#half(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "2")), (.ret (some (.binop "idiv" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#ifExpressionWithCalls(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "v", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "t2" (.call "review.NopsKt#triple(I)I" [(.load (.local "b"))] none)), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.call "review.NopsKt#half(I)I" [(.load (.local "a"))] none)), (.assign "s0" (.load (.local "t1")) false)]), (.assign "v" (.load (.local "s0")) false), (.ret (some (.binop "iadd" (.load (.local "v")) (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#ifThenBlankLines(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }], body := [(.assign "k" (.load (.local "n")) false), (.ite (.cmp "icmpgt" (.load (.local "k")) (.const .I "3")) [(.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "-1")) false)] []), (.ret (some (.load (.local "k"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#nestedInline(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "l2", ty := .I }, { name := "i", ty := .I }, { name := "_i_a__repeat_NopsKt_nestedInline_1", ty := .I }, { name := "l5", ty := .I }, { name := "j", ty := .I }, { name := "_i_a__repeat_NopsKt_nestedInline_1_1", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.load (.local "l2")) false), (.assign "_i_a__repeat_NopsKt_nestedInline_1" (.const .I "0") false), (.assign "l5" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "l5")) (.load (.local "i"))) [(.brk 1)] []), (.assign "j" (.load (.local "l5")) false), (.assign "_i_a__repeat_NopsKt_nestedInline_1_1" (.const .I "0") false), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "j"))) false), (.assign "l5" (.binop "iadd" (.load (.local "l5")) (.const .I "1")) false)]), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#repeatReturnAt(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "l2", ty := .I }, { name := "it", ty := .I }, { name := "_i_a__repeat_NopsKt_repeatReturnAt_1", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "n"))) [(.brk 0)] []), (.assign "it" (.load (.local "l2")) false), (.assign "_i_a__repeat_NopsKt_repeatReturnAt_1" (.const .I "0") false), (.checkDivisor (.const .I "3")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "it")) (.const .I "3")) (.const .I "0")) [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "it"))) false)] []), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#runLabeled(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_i_a__run_NopsKt_runLabeled_r_1", ty := .I }, { name := "s0", ty := .I }, { name := "r", ty := .I }], body := [(.assign "_i_a__run_NopsKt_runLabeled_r_1" (.const .I "0") false), (.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.binop "iadd" (.load (.local "n")) (.const .I "10")) false)] [(.assign "s0" (.const .I "-1") false)]), (.assign "r" (.load (.local "s0")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#sq(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_i_f_sq", ty := .I }, { name := "y", ty := .I }], body := [(.assign "_i_f_sq" (.const .I "0") false), (.assign "y" (.binop "imul" (.load (.local "x")) (.load (.local "x"))) false), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#tailrecWithLoop(IIZ)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "odd", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "odd_1", ty := .I }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "l5", ty := .I }, { name := "l6", ty := .I }, { name := "l7", ty := .I }], body := [(.assign "odd_1" (.conv "ofBool" (.load (.local "odd"))) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.load (.local "acc")) false), (.assign "i" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.assign "s0" (.load (.local "s")) false), (.ite (.cmp "icmpeq" (.load (.local "odd_1")) (.const .I "0")) [(.assign "s1" (.unop "ineg" (.load (.local "i"))) false)] [(.assign "s1" (.load (.local "i")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "l5" (.binop "isub" (.load (.local "n")) (.const .I "2")) false), (.assign "l6" (.load (.local "s")) false), (.ite (.cmp "icmpne" (.load (.local "odd_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "l7" (.load (.local "s0")) false), (.assign "n" (.load (.local "l5")) false), (.assign "acc" (.load (.local "l6")) false), (.assign "odd_1" (.load (.local "l7")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#triple(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "3"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#untilEmpty(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }], body := [(.assign "acc" (.const .I "1") false), (.assign "i" (.load (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "b"))) [(.brk 0)] []), (.assign "acc" (.binop "iadd" (.binop "imul" (.load (.local "acc")) (.const .I "2")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#usesInline(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }, { name := "x_iv", ty := .I }, { name := "_i_f_sq", ty := .I }, { name := "y_iv", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "i")) (.const .I "0")) [(.brk 0)] []), (.assign "x_iv" (.load (.local "i")) false), (.assign "_i_f_sq" (.const .I "0") false), (.assign "y_iv" (.binop "imul" (.load (.local "x_iv")) (.load (.local "x_iv"))) false), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "y_iv"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "-2")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#usesMaxOf(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.ret (some (.load (.local "b"))))] []), (.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#whenBreakOuter(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.block 1 [(.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 2)] []), (.switch (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) [(["3"], [(.brk 1)]), (["5"], [(.brk 0)])] [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.binop "imul" (.load (.local "i")) (.load (.local "j")))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)])]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "100")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#whenMixedInLoop(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }, { name := "l4", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "acc" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkDivisor (.const .I "7")), (.assign "l4" (.binop "irem" (.load (.local "i")) (.const .I "7")) false), (.ite (.cmp "icmpne" (.load (.local "l4")) (.const .I "0")) [(.block 1 [(.ite (.cmp "icmpne" (.load (.local "l4")) (.const .I "1")) [(.ite (.cmp "icmpne" (.load (.local "l4")) (.const .I "2")) [(.ite (.cmp "icmpgt" (.const .I "3") (.load (.local "l4"))) [(.assign "s0" (.const .I "0") false)] [(.ite (.cmp "icmpge" (.load (.local "l4")) (.const .I "5")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.const .I "0")) [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "-1")) false), (.brk 1)] []), (.ite (.cmp "icmpeq" (.load (.local "l4")) (.const .I "6")) [(.brk 0)] []), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "i"))) false), (.brk 1)] [])] []), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.load (.local "m"))) false)]), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1")) false)] [])]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#whenNoSubject(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "r", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.binop "isub" (.load (.local "b")) (.load (.local "a"))) false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false)]), (.assign "r" (.load (.local "s0")) false), (.ret (some (.binop "imul" (.load (.local "r")) (.const .I "2"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#whileTrueFirst(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }], body := [(.assign "k" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.brk 0)] []), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "-3")) false)]), (.ret (some (.load (.local "k"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopsKt#whileTrueInLong(JZ)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "up", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "up_1", ty := .I }, { name := "k", ty := .J }, { name := "acc", ty := .J }, { name := "s0", ty := .J }, { name := "s1", ty := .J }], body := [(.assign "up_1" (.conv "ofBool" (.load (.local "up"))) false), (.assign "k" (.load (.local "n")) false), (.assign "acc" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "k")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "acc")) (.const .J "1000")) (.const .I "0")) [(.brk 0)] []), (.assign "s0" (.load (.local "acc")) false), (.ite (.cmp "icmpeq" (.load (.local "up_1")) (.const .I "0")) [(.assign "s1" (.unop "lneg" (.load (.local "k"))) false)] [(.assign "s1" (.load (.local "k")) false)]), (.assign "acc" (.binop "ladd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "k" (.binop "lsub" (.load (.local "k")) (.const .J "7")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "655956eac26878e7411e4c7b0fd74715de9c2f81ffd38346d17d32655ba87467"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NopsKt#callThenIgnore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#closedRangeEnds(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#continueInDoWhile(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#downToNegative(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#emptyThen(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#half(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#ifExpressionWithCalls(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#ifThenBlankLines(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#nestedInline(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#repeatReturnAt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#runLabeled(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#sq(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#tailrecWithLoop(IIZ)I", [], [(.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#triple(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#untilEmpty(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#usesInline(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#usesMaxOf(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#whenBreakOuter(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#whenMixedInLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#whenNoSubject(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#whileTrueFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopsKt#whileTrueInLong(JZ)J", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
