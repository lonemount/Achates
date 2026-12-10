import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtSpreadKt#direct()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l0", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "l0" (.load (.local "t1")) false), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "0")), (.store (.elem (.local "l0") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "1")), (.store (.elem (.local "l0") (.const .I "1")) (.const .I "2")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "2")), (.store (.elem (.local "l0") (.const .I "2")) (.const .I "3")), (.assign "t2" (.call "ownership.OwnKtSpreadKt#total([I)I" [(.load (.local "l0"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtSpreadKt#spread([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.alen (.local "a"))] none)), (.assign "t2" (.call "ownership.OwnKtSpreadKt#total([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtSpreadKt#spreadMixed([I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.IntSpreadBuilder#<init>(I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.IntSpreadBuilder#add(I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.PrimitiveSpreadBuilder#addSpread(Ljava/lang/Object;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.IntSpreadBuilder#toArray()[I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtSpreadKt#spreadTwo([I[I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.IntSpreadBuilder#<init>(I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.PrimitiveSpreadBuilder#addSpread(Ljava/lang/Object;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.PrimitiveSpreadBuilder#addSpread(Ljava/lang/Object;)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.IntSpreadBuilder#toArray()[I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtSpreadKt#total([I)I", params := [{ name := "x", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "l2", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "v", ty := .I }], body := [(.checkNonnull (.local "x")), (.assign "s" (.const .I "0") false), (.assign "l2" (.const .I "0") false), (.checkNonnull (.local "x")), (.assign "l3" (.alen (.local "x")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "l2")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "x")), (.checkIndex (.local "x") (.load (.local "l2"))), (.assign "t1" (.load (.elem (.local "x") (.load (.local "l2")))) false), (.assign "v" (.load (.local "t1")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "v"))) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "430625c8d08440d3194978b02a44d69ba503cb0aeff4dbd88350abb3364bc125"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtSpreadKt#direct()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtSpreadKt#spread([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtSpreadKt#total([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
