import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitOrderKt#at(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitOrderKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitOrderKt#base()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitOrderKt" "BASE" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitOrderKt#sumPlusBase()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := (.arr .I) }, { name := "t6", ty := .I }, { name := "t7", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitOrderKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "t3" (.load (.static "spec.StaticClinitOrderKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "1"))) false), (.assign "t5" (.load (.static "spec.StaticClinitOrderKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.const .I "2")), (.assign "t6" (.load (.elem (.local "t5") (.const .I "2"))) false), (.assign "t7" (.load (.static "spec.StaticClinitOrderKt" "BASE" .I)) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t4"))) (.load (.local "t6"))) (.load (.local "t7")))))], outlines := [] })

def «#constant97c60fc3758e69df14f4800a22867ab70375fc0708ccbb0542a0b9dd29cfba50» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticClinitOrderKt" "BASE" .I "10")

def «#constant80a553cef37d94ed5bb8fd4f04c5969a14c16965de5c3544b118575ff40157a6node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "10"), (.scalar "11"), (.scalar "20")] }

def «#constant80a553cef37d94ed5bb8fd4f04c5969a14c16965de5c3544b118575ff40157a6» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticClinitOrderKt" "TABLE" (.arr .I) 0 [«#constant80a553cef37d94ed5bb8fd4f04c5969a14c16965de5c3544b118575ff40157a6node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant97c60fc3758e69df14f4800a22867ab70375fc0708ccbb0542a0b9dd29cfba50», «#constant80a553cef37d94ed5bb8fd4f04c5969a14c16965de5c3544b118575ff40157a6»]
}

def sha256 : _root_.String := "963213ab5fe0b1375e26e00624132819cffb04b99f94f2a85d17698ee1ca3972"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticClinitOrderKt#at(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitOrderKt#base()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitOrderKt#sumPlusBase()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
