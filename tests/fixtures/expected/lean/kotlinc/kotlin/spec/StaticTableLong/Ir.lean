import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLongKt#at(I)J", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLongKt#maxOf()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }, { name := "m", ty := .J }, { name := "i", ty := .I }, { name := "t3", ty := (.arr .J) }, { name := "l3", ty := .I }, { name := "t4", ty := (.arr .J) }, { name := "t5", ty := .J }, { name := "t6", ty := (.arr .J) }, { name := "t7", ty := .J }], body := [(.assign "t1" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.const .I "1") false), (.assign "t3" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t3")), (.assign "l3" (.alen (.local "t3")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.assign "t4" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "t5")) (.load (.local "m"))) (.const .I "0")) [(.assign "t6" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.load (.local "i"))), (.assign "t7" (.load (.elem (.local "t6") (.load (.local "i")))) false), (.assign "m" (.load (.local "t7")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLongKt#size()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.assign "t1" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLongKt#sum(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.load (.static "spec.StaticTableLongKt" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constantf00057243b68da338b855de2d512fbac7eb2895be8cae54c0cf825a696ac1732node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "1099511627776"), (.scalar "-5"), (.scalar "0"), (.scalar "9223372036854775807"), (.scalar "-9223372036854775808"), (.scalar "1")] }

def «#constantf00057243b68da338b855de2d512fbac7eb2895be8cae54c0cf825a696ac1732» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableLongKt" "TABLE" (.arr .J) 0 [«#constantf00057243b68da338b855de2d512fbac7eb2895be8cae54c0cf825a696ac1732node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constantf00057243b68da338b855de2d512fbac7eb2895be8cae54c0cf825a696ac1732»]
}

def sha256 : _root_.String := "106655320b360390d3ec45ab3faed767b933b58deadcfe612150e7c38170737b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableLongKt#at(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableLongKt#maxOf()J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableLongKt#size()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableLongKt#sum(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
