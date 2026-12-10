import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineLocalTwiceKt#branchTwice(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }, { name := "b_iv", ty := .I }, { name := "_i_f_clampAdd", ty := .I }, { name := "s_iv", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "l2" (.load (.local "a")) false), (.assign "b_iv" (.load (.local "b")) false), (.assign "_i_f_clampAdd" (.const .I "0") false), (.assign "s_iv" (.binop "iadd" (.load (.local "l2")) (.load (.local "b_iv"))) false), (.ite (.cmp "icmpge" (.load (.local "s_iv")) (.const .I "0")) [(.assign "s0" (.load (.local "s_iv")) false)] [(.assign "s0" (.const .I "0") false)]), (.assign "l2" (.load (.local "b")) false), (.assign "b_iv" (.unop "ineg" (.load (.local "a"))) false), (.assign "_i_f_clampAdd" (.const .I "0") false), (.assign "s_iv" (.binop "iadd" (.load (.local "l2")) (.load (.local "b_iv"))) false), (.ite (.cmp "icmpge" (.load (.local "s_iv")) (.const .I "0")) [(.assign "s1" (.load (.local "s_iv")) false)] [(.assign "s1" (.const .I "0") false)]), (.ret (some (.binop "isub" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "a_iv", ty := .J }, { name := "_i_f_spread", ty := .I }, { name := "t_iv", ty := .J }, { name := "t1", ty := .J }], body := [(.assign "a_iv" (.load (.local "a")) false), (.assign "_i_f_spread" (.const .I "0") false), (.assign "t_iv" (.binop "lmul" (.load (.local "a_iv")) (.const .J "31")) false), (.assign "a_iv" (.load (.local "b")) false), (.assign "_i_f_spread" (.const .I "0") false), (.assign "t1" (.binop "lxor" (.load (.local "t_iv")) (.binop "lushr" (.load (.local "t_iv")) (.const .I "7"))) false), (.assign "t_iv" (.binop "lmul" (.load (.local "a_iv")) (.const .J "31")) false), (.ret (some (.binop "ladd" (.load (.local "t1")) (.binop "lmul" (.binop "lxor" (.load (.local "t_iv")) (.binop "lushr" (.load (.local "t_iv")) (.const .I "7"))) (.const .J "3")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_iv", ty := .I }, { name := "_i_f_scramble", ty := .I }, { name := "t_iv", ty := .I }, { name := "u_iv", ty := .I }, { name := "u_iv_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_iv" (.load (.local "a")) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.assign "a_iv" (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv"))) false), (.assign "_i_f_scramble" (.load (.local "b")) false), (.assign "t_iv" (.const .I "0") false), (.assign "u_iv" (.binop "imul" (.load (.local "_i_f_scramble")) (.const .I "3")) false), (.assign "u_iv_1" (.binop "ixor" (.load (.local "u_iv")) (.binop "ishr" (.load (.local "u_iv")) (.const .I "2"))) false), (.assign "_i_f_scramble" (.binop "iadd" (.load (.local "u_iv_1")) (.load (.local "u_iv"))) false), (.assign "t_iv" (.const .I "0") false), (.assign "u_iv" (.binop "iadd" (.load (.local "a_iv")) (.load (.local "_i_f_scramble"))) false), (.ite (.cmp "icmpge" (.load (.local "u_iv")) (.const .I "0")) [(.assign "s0" (.load (.local "u_iv")) false)] [(.assign "s0" (.const .I "0") false)]), (.assign "a_iv" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.ret (some (.binop "iadd" (.load (.local "s0")) (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineLocalTwiceKt#threeInOne(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_iv", ty := .I }, { name := "_i_f_scramble", ty := .I }, { name := "t_iv", ty := .I }, { name := "u_iv", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "a_iv" (.load (.local "a")) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.assign "a_iv" (.load (.local "b")) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t1" (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv"))) false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.assign "a_iv" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t2" (.binop "imul" (.load (.local "t1")) (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv")))) false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.ret (some (.binop "isub" (.load (.local "t2")) (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_iv", ty := .I }, { name := "_i_f_scramble", ty := .I }, { name := "t_iv", ty := .I }, { name := "u_iv", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_iv" (.load (.local "x")) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.assign "a_iv" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "_i_f_scramble" (.const .I "0") false), (.assign "t1" (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv"))) false), (.assign "t_iv" (.binop "imul" (.load (.local "a_iv")) (.const .I "3")) false), (.assign "u_iv" (.binop "ixor" (.load (.local "t_iv")) (.binop "ishr" (.load (.local "t_iv")) (.const .I "2"))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.binop "iadd" (.load (.local "u_iv")) (.load (.local "t_iv"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "385565088a4b2719a05fcc0620eccba24f95930a7ad08e819faf8abf20e45fb4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtInlineLocalTwiceKt#branchTwice(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineLocalTwiceKt#longTwice(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineLocalTwiceKt#nestedArgument(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineLocalTwiceKt#threeInOne(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtInlineLocalTwiceKt#twiceInOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
