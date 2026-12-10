import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#assignInOperand(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "l3", ty := .I }, { name := "_i_a__run_TrickyEvalOrderKt_assignInOperand_1", ty := .I }, { name := "l4", ty := .I }], body := [(.assign "x" (.const .I "0") false), (.assign "x" (.load (.local "i")) false), (.assign "l3" (.load (.local "x")) false), (.assign "_i_a__run_TrickyEvalOrderKt_assignInOperand_1" (.const .I "0") false), (.assign "x" (.const .I "3") false), (.assign "l4" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "l3")) (.load (.local "l4"))) (.load (.local "x")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#assignIndex([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "l5", ty := .I }, { name := "l4", ty := (.arr .I) }, { name := "_i_a__run_TrickyEvalOrderKt_assignIndex_1", ty := .I }, { name := "l6", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.const .I "0") false), (.assign "j" (.load (.local "i")) false), (.assign "l5" (.load (.local "j")) false), (.assign "l4" (.load (.local "a")) false), (.assign "_i_a__run_TrickyEvalOrderKt_assignIndex_1" (.const .I "0") false), (.assign "j" (.const .I "2") false), (.assign "l6" (.const .I "2") false), (.checkNonnull (.local "l4")), (.checkIndex (.local "l4") (.load (.local "l5"))), (.store (.elem (.local "l4") (.load (.local "l5"))) (.load (.local "l6"))), (.ret (some (.load (.local "j"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#assignThenUse(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "_i_a__run_TrickyEvalOrderKt_assignThenUse_1", ty := .I }], body := [(.assign "x" (.const .I "0") false), (.assign "x" (.load (.local "i")) false), (.assign "_i_a__run_TrickyEvalOrderKt_assignThenUse_1" (.const .I "0") false), (.assign "x" (.const .I "3") false), (.ret (some (.binop "iadd" (.load (.local "x")) (.load (.local "x")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#chain(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }, { name := "c", ty := .I }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.assign "c" (.const .I "0") false), (.assign "y" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.load (.local "y")) false), (.assign "c" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "100")) (.binop "imul" (.load (.local "y")) (.const .I "10"))) (.load (.local "c")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#compoundArray([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l5", ty := .I }, { name := "l4", ty := .I }, { name := "l3", ty := (.arr .I) }, { name := "_i_a__run_TrickyEvalOrderKt_compoundArray_1", ty := .I }, { name := "l6", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "l5" (.load (.local "t1")) false), (.assign "l4" (.load (.local "i")) false), (.assign "l3" (.load (.local "a")) false), (.assign "_i_a__run_TrickyEvalOrderKt_compoundArray_1" (.const .I "0") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.const .I "3")), (.assign "l6" (.const .I "3") false), (.checkNonnull (.local "l3")), (.checkIndex (.local "l3") (.load (.local "l4"))), (.store (.elem (.local "l3") (.load (.local "l4"))) (.binop "iadd" (.load (.local "l5")) (.load (.local "l6")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#compoundIndexInc([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "t1", ty := .I }, { name := "l3", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.load (.local "i")) false), (.assign "t1" (.load (.local "j")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false), (.assign "l3" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "l3")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l3"))), (.store (.elem (.local "a") (.load (.local "l3"))) (.binop "iadd" (.load (.local "t2")) (.const .I "10"))), (.ret (some (.load (.local "j"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#indexThenRhs([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "j", ty := .I }, { name := "l6", ty := (.arr .I) }, { name := "l5", ty := .I }, { name := "l4", ty := (.arr .I) }, { name := "_i_a__run_TrickyEvalOrderKt_indexThenRhs_1", ty := .I }, { name := "l7", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "j" (.const .I "0") false), (.assign "j" (.load (.local "i")) false), (.assign "l6" (.load (.local "a")) false), (.assign "l5" (.load (.local "j")) false), (.assign "l4" (.load (.local "a")) false), (.assign "_i_a__run_TrickyEvalOrderKt_indexThenRhs_1" (.const .I "0") false), (.assign "j" (.const .I "1") false), (.assign "l7" (.load (.local "j")) false), (.checkNonnull (.local "l6")), (.checkIndex (.local "l6") (.load (.local "l7"))), (.assign "t1" (.load (.elem (.local "l6") (.load (.local "l7")))) false), (.checkNonnull (.local "l4")), (.checkIndex (.local "l4") (.load (.local "l5"))), (.store (.elem (.local "l4") (.load (.local "l5"))) (.binop "iadd" (.load (.local "t1")) (.load (.local "j")))), (.ret (some (.load (.local "j"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#longOrder(J)J", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "l4", ty := .J }], body := [(.assign "x" (.load (.local "v")) false), (.assign "l4" (.load (.local "x")) false), (.assign "x" (.binop "ladd" (.load (.local "l4")) (.const .J "1")) false), (.ret (some (.binop "ladd" (.load (.local "l4")) (.load (.local "x")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#plusAssignOrder(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "x" (.load (.local "i")) false), (.assign "t1" (.load (.local "x")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "t1")) (.binop "iadd" (.load (.local "t2")) (.load (.local "x")))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#postPost(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "x" (.load (.local "i")) false), (.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#prePost(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "x" (.load (.local "i")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t1" (.binop "imul" (.load (.local "x")) (.const .I "10")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#selfAssign(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x" (.load (.local "i")) false), (.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.load (.local "t1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyEvalOrderKt#xorChain([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l11", ty := .I }, { name := "l10", ty := .I }, { name := "l9", ty := (.arr .I) }, { name := "_i_a__run_TrickyEvalOrderKt_xorChain_1", ty := .I }, { name := "t2", ty := .I }, { name := "l4", ty := .I }, { name := "l5", ty := .I }, { name := "l6", ty := (.arr .I) }, { name := "_i_a__run_TrickyEvalOrderKt_xorChain_1_1", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "l8", ty := .I }, { name := "t6", ty := .I }, { name := "l12", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "l11" (.load (.local "t1")) false), (.assign "l10" (.load (.local "i")) false), (.assign "l9" (.load (.local "a")) false), (.assign "_i_a__run_TrickyEvalOrderKt_xorChain_1" (.const .I "0") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "j")))) false), (.assign "l4" (.load (.local "t2")) false), (.assign "l5" (.load (.local "j")) false), (.assign "l6" (.load (.local "a")) false), (.assign "_i_a__run_TrickyEvalOrderKt_xorChain_1_1" (.const .I "0") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t4" (.load (.elem (.local "a") (.load (.local "j")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "ixor" (.load (.local "t3")) (.load (.local "t4")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "l8" (.load (.local "t5")) false), (.checkNonnull (.local "l6")), (.checkIndex (.local "l6") (.load (.local "l5"))), (.store (.elem (.local "l6") (.load (.local "l5"))) (.binop "ixor" (.load (.local "l4")) (.load (.local "l8")))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "j"))), (.assign "t6" (.load (.elem (.local "a") (.load (.local "j")))) false), (.assign "l12" (.load (.local "t6")) false), (.checkNonnull (.local "l9")), (.checkIndex (.local "l9") (.load (.local "l10"))), (.store (.elem (.local "l9") (.load (.local "l10"))) (.binop "ixor" (.load (.local "l11")) (.load (.local "l12")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "afe571c3f1d8be9fea49325a2457af0f18dc899ca82e222eb8e38fc7e2664c22"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyEvalOrderKt#assignInOperand(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#assignIndex([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#assignThenUse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#chain(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#compoundArray([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#compoundIndexInc([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#indexThenRhs([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#longOrder(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#plusAssignOrder(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#postPost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#prePost(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#selfAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyEvalOrderKt#xorChain([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
