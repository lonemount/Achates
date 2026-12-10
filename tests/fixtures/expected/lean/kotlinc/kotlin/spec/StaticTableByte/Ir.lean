import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByteKt#at(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableByteKt" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByteKt#atByte(I)B", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableByteKt" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.conv "toByte" (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByteKt#sum()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .B) }, { name := "l2", ty := .I }, { name := "t2", ty := (.arr .B) }, { name := "t3", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "t1" (.load (.static "spec.StaticTableByteKt" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.assign "l2" (.alen (.local "t1")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l2"))) [(.brk 0)] []), (.assign "t2" (.load (.static "spec.StaticTableByteKt" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByteKt#unsigned(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableByteKt" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.binop "iand" (.load (.local "t2")) (.const .I "255"))))], outlines := [] })

def «#constant34a4ff3b91d6078d4ebb12c6f359723d01effb14a39d8c2a047a24723d4f6179node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .B), elements := [(.scalar "-128"), (.scalar "127"), (.scalar "-1"), (.scalar "0"), (.scalar "100"), (.scalar "-56")] }

def «#constant34a4ff3b91d6078d4ebb12c6f359723d01effb14a39d8c2a047a24723d4f6179» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableByteKt" "TABLE" (.arr .B) 0 [«#constant34a4ff3b91d6078d4ebb12c6f359723d01effb14a39d8c2a047a24723d4f6179node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constant34a4ff3b91d6078d4ebb12c6f359723d01effb14a39d8c2a047a24723d4f6179»]
}

def sha256 : _root_.String := "08f13161303a6b8a50691bae7170540ee0d6d627056ea9d0ba62044d10c87a0d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableByteKt#at(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableByteKt#atByte(I)B", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableByteKt#sum()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableByteKt#unsigned(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
