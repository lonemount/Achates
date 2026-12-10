import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticRowStoredKt#copyRow(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "f", ty := (.arr .I) }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := (.arr (.arr .I)) }, { name := "t6", ty := (.arr .I) }, { name := "t7", ty := .I }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "f" (.load (.local "t1")) false), (.assign "t2" (.load (.static "ownership.OwnStaticRowStoredKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "1"))) false), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "0")), (.store (.elem (.local "f") (.const .I "0")) (.load (.local "t4"))), (.assign "t5" (.load (.static "ownership.OwnStaticRowStoredKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.load (.local "i"))), (.assign "t6" (.load (.elem (.local "t5") (.load (.local "i")))) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.const .I "0")), (.assign "t7" (.load (.elem (.local "t6") (.const .I "0"))) false), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "1")), (.store (.elem (.local "f") (.const .I "1")) (.load (.local "t7"))), (.ret (some (.load (.local "f"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticRowStoredKt#installTwice([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }, { name := "t4", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.assign "t1" (.load (.static "ownership.OwnStaticRowStoredKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t2"))), (.assign "t3" (.load (.static "ownership.OwnStaticRowStoredKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.store (.elem (.local "m") (.const .I "1")) (.load (.local "t4"))), (.ret none)], outlines := [] })

def «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6")] }

def «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode3» : _root_.Sem.Ir.ConstantArray :=
  { id := 3, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1), (.ref 2)] }

def «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49b» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticRowStoredKt" "M" (.arr (.arr .I)) 3 [«#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode0», «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode1», «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode2», «#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49bnode3»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant7b1fa8c79407a63ef0fd7878a8bc1392f6c75716e4bf2d08ffceb8dcde82e49b»]
}

def sha256 : _root_.String := "151cbe1c96b08463d25985e51709eb09c1cca12bc8f83d0646ea8bd22a915f5a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticRowStoredKt#copyRow(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
