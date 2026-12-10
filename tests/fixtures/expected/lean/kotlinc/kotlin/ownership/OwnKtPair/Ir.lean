import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtPairKt#bounds([I)Lkotlin/Pair;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lkotlin/Pair;") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.Pair#<init>(Ljava/lang/Object;Ljava/lang/Object;)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtPairKt#boundsArray([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "l1")), (.checkIndex (.local "l1") (.const .I "0")), (.store (.elem (.local "l1") (.const .I "0")) (.load (.local "t2"))), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "isub" (.alen (.local "a")) (.const .I "1"))), (.assign "t3" (.load (.elem (.local "a") (.binop "isub" (.alen (.local "a")) (.const .I "1")))) false), (.checkNonnull (.local "l1")), (.checkIndex (.local "l1") (.const .I "1")), (.store (.elem (.local "l1") (.const .I "1")) (.load (.local "t3"))), (.ret (some (.load (.local "l1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a7fcb13c73d9acf5da4aa142077a5ad3eb8ff525bfa6a5985a6feb8f71b33d98"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtPairKt#boundsArray([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
