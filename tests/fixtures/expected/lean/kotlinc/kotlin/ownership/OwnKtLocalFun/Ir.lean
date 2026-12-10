import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLocalFunKt#forEachIdx([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "_this_forEachIndexed_iv", ty := (.arr .I) }, { name := "_i_f_forEachIndexed", ty := .I }, { name := "index_iv", ty := .I }, { name := "l5", ty := .I }, { name := "l6", ty := .I }, { name := "t1", ty := .I }, { name := "item_iv", ty := .I }, { name := "t2", ty := .I }, { name := "l8", ty := .I }, { name := "i", ty := .I }, { name := "_i_a__forEachIndexed_OwnKtLocalFunKt_forEachIdx_1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "_this_forEachIndexed_iv" (.load (.local "a")) false), (.assign "_i_f_forEachIndexed" (.const .I "0") false), (.assign "index_iv" (.const .I "0") false), (.assign "l5" (.const .I "0") false), (.checkNonnull (.local "_this_forEachIndexed_iv")), (.assign "l6" (.alen (.local "_this_forEachIndexed_iv")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l5")) (.load (.local "l6"))) [(.brk 0)] []), (.checkNonnull (.local "_this_forEachIndexed_iv")), (.checkIndex (.local "_this_forEachIndexed_iv") (.load (.local "l5"))), (.assign "t1" (.load (.elem (.local "_this_forEachIndexed_iv") (.load (.local "l5")))) false), (.assign "item_iv" (.load (.local "t1")) false), (.assign "t2" (.load (.local "index_iv")) false), (.assign "index_iv" (.binop "iadd" (.load (.local "index_iv")) (.const .I "1")) false), (.assign "l8" (.load (.local "item_iv")) false), (.assign "i" (.load (.local "t2")) false), (.assign "_i_a__forEachIndexed_OwnKtLocalFunKt_forEachIdx_1" (.const .I "0") false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "l8")))) false), (.assign "l5" (.binop "iadd" (.load (.local "l5")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLocalFunKt#indexed([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "v", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "l3"))) [(.brk 0)] []), (.assign "i" (.load (.local "l2")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "l2"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "l2")))) false), (.assign "v" (.load (.local "t1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "v")))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLocalFunKt#inlineLambda([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "_this_forEach_iv", ty := (.arr .I) }, { name := "_i_f_forEach", ty := .I }, { name := "l4", ty := .I }, { name := "l5", ty := .I }, { name := "t1", ty := .I }, { name := "element_iv", ty := .I }, { name := "it", ty := .I }, { name := "_i_a__forEach_OwnKtLocalFunKt_inlineLambda_1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "_this_forEach_iv" (.load (.local "a")) false), (.assign "_i_f_forEach" (.const .I "0") false), (.assign "l4" (.const .I "0") false), (.checkNonnull (.local "_this_forEach_iv")), (.assign "l5" (.alen (.local "_this_forEach_iv")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l4")) (.load (.local "l5"))) [(.brk 0)] []), (.checkNonnull (.local "_this_forEach_iv")), (.checkIndex (.local "_this_forEach_iv") (.load (.local "l4"))), (.assign "t1" (.load (.elem (.local "_this_forEach_iv") (.load (.local "l4")))) false), (.assign "element_iv" (.load (.local "t1")) false), (.assign "it" (.load (.local "element_iv")) false), (.assign "_i_a__forEach_OwnKtLocalFunKt_inlineLambda_1" (.const .I "0") false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "it"))) false), (.assign "l4" (.binop "iadd" (.load (.local "l4")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLocalFunKt#viaArray$zero([II)V", params := [{ name := "_a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "_a")), (.checkIndex (.local "_a") (.load (.local "i"))), (.store (.elem (.local "_a") (.load (.local "i"))) (.const .I "0")), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLocalFunKt#viaArray([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "ownership.OwnKtLocalFunKt#viaArray$zero([II)V" [(.load (.local "a")), (.const .I "0")] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtLocalFunKt#viaVar$add(Lkotlin/jvm/internal/Ref$IntRef;I)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/jvm/internal/Ref$IntRef;") }, { code := "UNSUPPORTED_INSN", detail := (some "getfield") }, { code := "UNSUPPORTED_INSN", detail := (some "putfield") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtLocalFunKt#viaVar([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Ref$IntRef#<init>()V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "ownership.OwnKtLocalFunKt#viaVar$add(Lkotlin/jvm/internal/Ref$IntRef;I)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getfield") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "85cf21f18b559e425002edfe43dfababab4a0c2482d8d701c474e7267138b507"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtLocalFunKt#forEachIdx([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtLocalFunKt#indexed([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtLocalFunKt#inlineLambda([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtLocalFunKt#viaArray$zero([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtLocalFunKt#viaArray([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
