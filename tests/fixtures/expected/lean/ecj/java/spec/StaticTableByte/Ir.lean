import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByte#at(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableByte" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByte#atByte(I)B", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableByte" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.conv "toByte" (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByte#sum()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t3", ty := (.arr .B) }, { name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.assign "t3" (.load (.static "spec.StaticTableByte" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t3")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t3"))) [(.brk 0)] []), (.assign "t1" (.load (.static "spec.StaticTableByte" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableByte#unsigned(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableByte" "TABLE" (.arr .B))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.binop "iand" (.load (.local "t2")) (.const .I "255"))))], outlines := [] })

def «#constantfdf5719187ac360b8936aad0f4d035011a901c16600def2fb6a5f8c639e92a5bnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .B), elements := [(.scalar "-128"), (.scalar "127"), (.scalar "-1"), (.scalar "0"), (.scalar "100"), (.scalar "-56")] }

def «#constantfdf5719187ac360b8936aad0f4d035011a901c16600def2fb6a5f8c639e92a5b» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableByte" "TABLE" (.arr .B) 0 [«#constantfdf5719187ac360b8936aad0f4d035011a901c16600def2fb6a5f8c639e92a5bnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constantfdf5719187ac360b8936aad0f4d035011a901c16600def2fb6a5f8c639e92a5b»]
}

def sha256 : _root_.String := "4d547c4a848a6c14fdbc096aece4dad0c9667a30668d7ce6c83fc6d8e6a0e103"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableByte#at(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableByte#atByte(I)B", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableByte#sum()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableByte#unsigned(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
