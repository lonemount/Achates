import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2DKt#at(II)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTable2DKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "c"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "c")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2DKt#rowSum(I)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "row", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l4", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTable2DKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.assign "row" (.load (.local "t2")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "row")), (.assign "l4" (.alen (.local "row")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "row")), (.checkIndex (.local "row") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "row") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2DKt#rows()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.assign "t1" (.load (.static "spec.StaticTable2DKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2DKt#trace()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr (.arr .I)) }, { name := "l2", ty := .I }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "t1" (.load (.static "spec.StaticTable2DKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.assign "l2" (.alen (.local "t1")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l2"))) [(.brk 0)] []), (.assign "t2" (.load (.static "spec.StaticTable2DKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t4"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3")] }

def «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "4"), (.scalar "5"), (.scalar "6")] }

def «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr .I), elements := [(.scalar "7"), (.scalar "8"), (.scalar "9")] }

def «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node3» : _root_.Sem.Ir.ConstantArray :=
  { id := 3, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1), (.ref 2)] }

def «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTable2DKt" "GRID" (.arr (.arr .I)) 3 [«#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node0», «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node1», «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node2», «#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1node3»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constantd628f04a2da93b18c70329657c6f8f5ed076aff52752a53ba80d8cd8ba9a65d1»]
}

def sha256 : _root_.String := "5e8f76a9f6e703ff849d91d8d521d0089909b0dd27352ae943955bb512c253eb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTable2DKt#at(II)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTable2DKt#rowSum(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTable2DKt#rows()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTable2DKt#trace()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
