import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRepeatKt#countTo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "l2", ty := .I }, { name := "it", ty := .I }, { name := "_i_a__repeat_KtRepeatKt_countTo_1", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "n"))) [(.brk 0)] []), (.assign "it" (.load (.local "l2")) false), (.assign "_i_a__repeat_KtRepeatKt_countTo_1" (.const .I "0") false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRepeatKt#indexUsed(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "i", ty := .I }, { name := "_i_a__repeat_KtRepeatKt_indexUsed_1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.load (.local "l2")) false), (.assign "_i_a__repeat_KtRepeatKt_indexUsed_1" (.const .I "0") false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "i")))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRepeatKt#longAcc(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .J }, { name := "l1", ty := .I }, { name := "it", ty := .I }, { name := "_i_a__repeat_KtRepeatKt_longAcc_1", ty := .I }], body := [(.assign "acc" (.const .J "0") false), (.assign "acc" (.const .J "1") false), (.assign "l1" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l1")) (.load (.local "n"))) [(.brk 0)] []), (.assign "it" (.load (.local "l1")) false), (.assign "_i_a__repeat_KtRepeatKt_longAcc_1" (.const .I "0") false), (.assign "acc" (.binop "ladd" (.binop "lmul" (.load (.local "acc")) (.conv "i2l" (.const .I "31"))) (.conv "i2l" (.const .I "7"))) false), (.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRepeatKt#nestedRepeat(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l3", ty := .I }, { name := "i", ty := .I }, { name := "_i_a__repeat_KtRepeatKt_nestedRepeat_1", ty := .I }, { name := "l6", ty := .I }, { name := "j", ty := .I }, { name := "_i_a__repeat_KtRepeatKt_nestedRepeat_1_1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "l3" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l3")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.load (.local "l3")) false), (.assign "_i_a__repeat_KtRepeatKt_nestedRepeat_1" (.const .I "0") false), (.assign "l6" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "l6")) (.load (.local "m"))) [(.brk 1)] []), (.assign "j" (.load (.local "l6")) false), (.assign "_i_a__repeat_KtRepeatKt_nestedRepeat_1_1" (.const .I "0") false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "10")) (.load (.local "j")))) false), (.assign "l6" (.binop "iadd" (.load (.local "l6")) (.const .I "1")) false)]), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtRepeatKt#sumRepeat(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "it", ty := .I }, { name := "_i_a__repeat_KtRepeatKt_sumRepeat_1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "n"))) [(.brk 0)] []), (.assign "it" (.load (.local "l2")) false), (.assign "_i_a__repeat_KtRepeatKt_sumRepeat_1" (.const .I "0") false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "3")) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "983382d11d7b2c1008a6eca593118923ffacc55386b6a5ccd3983c2d849e6194"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtRepeatKt#countTo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRepeatKt#indexUsed(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRepeatKt#longAcc(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRepeatKt#nestedRepeat(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtRepeatKt#sumRepeat(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
