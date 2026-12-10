import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableUnreadAlias#aAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableUnreadAlias#cAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableUnreadAlias" "C" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant7700719e2b4d91ecb8858addbca268af6aecfbb0eb9f60a438a0b25060894fc7node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "1"), (.scalar "4")] }

def «#constant7700719e2b4d91ecb8858addbca268af6aecfbb0eb9f60a438a0b25060894fc7» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableUnreadAlias" "C" (.arr .I) 0 [«#constant7700719e2b4d91ecb8858addbca268af6aecfbb0eb9f60a438a0b25060894fc7node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant7700719e2b4d91ecb8858addbca268af6aecfbb0eb9f60a438a0b25060894fc7»]
}

def sha256 : _root_.String := "bc6e5730e3b3e0adbf206b31d1b217536bc4f75d2454dc61e01c66fd27a92782"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableUnreadAlias#cAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
