import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Cell#<init>(I)V", params := [{ name := "this", ty := (.cls "tricky.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Cell" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#alsoAccumulate([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "x", ty := .I }, { name := "l5", ty := .I }, { name := "it", ty := .I }, { name := "_i_a__also_KtLetApplyAlsoKt_alsoAccumulate_1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l2"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "l2")))) false), (.assign "x" (.load (.local "t1")) false), (.assign "l5" (.load (.local "x")) false), (.assign "it" (.load (.local "l5")) false), (.assign "_i_a__also_KtLetApplyAlsoKt_alsoAccumulate_1" (.const .I "0") false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "it"))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#alsoWrite([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := (.arr .I) }, { name := "it", ty := (.arr .I) }, { name := "_i_a__also_KtLetApplyAlsoKt_alsoWrite_1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "l2" (.load (.local "a")) false), (.assign "it" (.load (.local "l2")) false), (.assign "_i_a__also_KtLetApplyAlsoKt_alsoWrite_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.checkIndex (.local "it") (.const .I "0")), (.store (.elem (.local "it") (.const .I "0")) (.load (.local "v"))), (.checkNonnull (.local "l2")), (.ret (some (.alen (.local "l2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#applyCell(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Cell") }, { name := "l1", ty := (.cls "tricky.Cell") }, { name := "_this_applyCell_u24lambda_u240", ty := (.cls "tricky.Cell") }, { name := "_i_a__apply_KtLetApplyAlsoKt_applyCell_1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "tricky.Cell") false), (.call "tricky.Cell#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.assign "_this_applyCell_u24lambda_u240" (.load (.local "l1")) false), (.assign "_i_a__apply_KtLetApplyAlsoKt_applyCell_1" (.const .I "0") false), (.checkNonnull (.local "_this_applyCell_u24lambda_u240")), (.assign "t2" (.load (.field (.local "_this_applyCell_u24lambda_u240") "tricky.Cell" "v")) false), (.checkNonnull (.local "_this_applyCell_u24lambda_u240")), (.store (.field (.local "_this_applyCell_u24lambda_u240") "tricky.Cell" "v") (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "l1")), (.assign "t3" (.load (.field (.local "l1") "tricky.Cell" "v")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#applyFresh(I)[I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l1", ty := (.arr .I) }, { name := "_this_applyFresh_u24lambda_u240", ty := (.arr .I) }, { name := "_i_a__apply_KtLetApplyAlsoKt_applyFresh_1", ty := .I }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "l1" (.load (.local "t1")) false), (.assign "_this_applyFresh_u24lambda_u240" (.load (.local "l1")) false), (.assign "_i_a__apply_KtLetApplyAlsoKt_applyFresh_1" (.const .I "0") false), (.checkNonnull (.local "_this_applyFresh_u24lambda_u240")), (.checkIndex (.local "_this_applyFresh_u24lambda_u240") (.const .I "0")), (.store (.elem (.local "_this_applyFresh_u24lambda_u240") (.const .I "0")) (.load (.local "v"))), (.checkNonnull (.local "_this_applyFresh_u24lambda_u240")), (.checkIndex (.local "_this_applyFresh_u24lambda_u240") (.const .I "2")), (.store (.elem (.local "_this_applyFresh_u24lambda_u240") (.const .I "2")) (.binop "iadd" (.load (.local "v")) (.const .I "1"))), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#letArray([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "it", ty := (.arr .I) }, { name := "_i_a__let_KtLetApplyAlsoKt_letArray_1", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "it" (.load (.local "a")) false), (.assign "_i_a__let_KtLetApplyAlsoKt_letArray_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.checkIndex (.local "it") (.const .I "0")), (.assign "t1" (.load (.elem (.local "it") (.const .I "0"))) false), (.checkNonnull (.local "it")), (.ret (some (.binop "iadd" (.load (.local "t1")) (.alen (.local "it")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#letInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "it", ty := .I }, { name := "_i_a__let_KtLetApplyAlsoKt_letInt_1", ty := .I }], body := [(.assign "it" (.load (.local "x")) false), (.assign "_i_a__let_KtLetApplyAlsoKt_letInt_1" (.const .I "0") false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "it")) (.const .I "2")) (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#letLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "it", ty := .J }, { name := "_i_a__let_KtLetApplyAlsoKt_letLong_1", ty := .I }], body := [(.assign "it" (.load (.local "x")) false), (.assign "_i_a__let_KtLetApplyAlsoKt_letLong_1" (.const .I "0") false), (.ret (some (.binop "ladd" (.load (.local "it")) (.conv "i2l" (.load (.local "k"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#letNested([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := (.arr .I) }, { name := "_i_a__let_KtLetApplyAlsoKt_letNested_1", ty := .I }, { name := "l3", ty := (.arr .I) }, { name := "it", ty := (.arr .I) }, { name := "_i_a__also_KtLetApplyAlsoKt_letNested_1_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "b" (.load (.local "a")) false), (.assign "_i_a__let_KtLetApplyAlsoKt_letNested_1" (.const .I "0") false), (.assign "l3" (.load (.local "b")) false), (.assign "it" (.load (.local "l3")) false), (.assign "_i_a__also_KtLetApplyAlsoKt_letNested_1_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.checkIndex (.local "it") (.const .I "0")), (.assign "t1" (.load (.elem (.local "it") (.const .I "0"))) false), (.checkNonnull (.local "it")), (.checkIndex (.local "it") (.const .I "0")), (.store (.elem (.local "it") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.assign "it" (.load (.local "l3")) false), (.assign "_i_a__also_KtLetApplyAlsoKt_letNested_1_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.checkIndex (.local "it") (.const .I "0")), (.assign "t2" (.load (.elem (.local "it") (.const .I "0"))) false), (.ret (some (.binop "imul" (.load (.local "t2")) (.const .I "2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#runBlock([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_i_a__run_KtLetApplyAlsoKt_runBlock_1", ty := .I }, { name := "k", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "_i_a__run_KtLetApplyAlsoKt_runBlock_1" (.const .I "0") false), (.assign "k" (.binop "iand" (.load (.local "i")) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "k"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "k")))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#runLocalsTwice([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_i_a__run_KtLetApplyAlsoKt_runLocalsTwice_x_1", ty := .I }, { name := "t1", ty := .I }, { name := "t", ty := .I }, { name := "x", ty := .I }, { name := "t2", ty := .I }, { name := "t_1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "_i_a__run_KtLetApplyAlsoKt_runLocalsTwice_x_1" (.const .I "0") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t" (.binop "iadd" (.load (.local "t1")) (.load (.local "i"))) false), (.assign "x" (.binop "imul" (.load (.local "t")) (.const .I "2")) false), (.assign "t" (.const .I "0") false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t2" (.load (.elem (.local "a") (.const .I "1"))) false), (.assign "t_1" (.binop "isub" (.load (.local "t2")) (.load (.local "i"))) false), (.assign "_i_a__run_KtLetApplyAlsoKt_runLocalsTwice_x_1" (.binop "imul" (.load (.local "t_1")) (.const .I "3")) false), (.ret (some (.binop "iadd" (.load (.local "x")) (.load (.local "_i_a__run_KtLetApplyAlsoKt_runLocalsTwice_x_1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtLetApplyAlsoKt#runReceiver([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "_this_runReceiver_u24lambda_u240", ty := (.arr .I) }, { name := "_i_a__run_KtLetApplyAlsoKt_runReceiver_1", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "_this_runReceiver_u24lambda_u240" (.load (.local "a")) false), (.assign "_i_a__run_KtLetApplyAlsoKt_runReceiver_1" (.const .I "0") false), (.checkNonnull (.local "_this_runReceiver_u24lambda_u240")), (.checkIndex (.local "_this_runReceiver_u24lambda_u240") (.const .I "0")), (.assign "t1" (.load (.elem (.local "_this_runReceiver_u24lambda_u240") (.const .I "0"))) false), (.checkNonnull (.local "_this_runReceiver_u24lambda_u240")), (.ret (some (.binop "iadd" (.load (.local "t1")) (.alen (.local "_this_runReceiver_u24lambda_u240")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "tricky.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "0b375059f641eb3113848300a49c1475222d5b8a8a4707d1075c07ececab06c3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.Cell#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#alsoAccumulate([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#alsoWrite([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#applyCell(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#applyFresh(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#letArray([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#letInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#letLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#letNested([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#runBlock([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#runLocalsTwice([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtLetApplyAlsoKt#runReceiver([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
