import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLong#at(I)J", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLong#maxOf()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }, { name := "m", ty := .J }, { name := "i", ty := .I }, { name := "t7", ty := (.arr .J) }, { name := "t3", ty := (.arr .J) }, { name := "t4", ty := .J }, { name := "t5", ty := (.arr .J) }, { name := "t6", ty := .J }], body := [(.assign "t1" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "m" (.load (.local "t2")) false), (.assign "i" (.const .I "1") false), (.loop 0 [(.assign "t7" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t7")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t7"))) [(.brk 0)] []), (.assign "t3" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "t4")) (.load (.local "m"))) (.const .I "0")) [(.assign "t5" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.load (.local "i"))), (.assign "t6" (.load (.elem (.local "t5") (.load (.local "i")))) false), (.assign "m" (.load (.local "t6")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLong#size()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.assign "t1" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableLong#sum(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.load (.static "spec.StaticTableLong" "TABLE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constanta0c0057d46b4d687bb5e8635927be6951aad6d9fb152f209db723b0c16416b80node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "1099511627776"), (.scalar "-5"), (.scalar "0"), (.scalar "9223372036854775807"), (.scalar "-9223372036854775808"), (.scalar "1")] }

def «#constanta0c0057d46b4d687bb5e8635927be6951aad6d9fb152f209db723b0c16416b80» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableLong" "TABLE" (.arr .J) 0 [«#constanta0c0057d46b4d687bb5e8635927be6951aad6d9fb152f209db723b0c16416b80node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constanta0c0057d46b4d687bb5e8635927be6951aad6d9fb152f209db723b0c16416b80»]
}

def sha256 : _root_.String := "61a87937e688b4d860a3ea5cc70f39785a3c4d82915d78f027036de556f6f471"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableLong#at(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableLong#maxOf()J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableLong#size()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableLong#sum(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
