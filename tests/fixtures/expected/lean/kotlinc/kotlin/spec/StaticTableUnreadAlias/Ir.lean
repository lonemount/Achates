import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableUnreadAliasKt#aAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableUnreadAliasKt#cAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableUnreadAliasKt" "C" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant877ceb1341986ba76703d1071e55c2a7210c5aa0432d858b425e448351a09ff6node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "1"), (.scalar "4")] }

def «#constant877ceb1341986ba76703d1071e55c2a7210c5aa0432d858b425e448351a09ff6» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableUnreadAliasKt" "C" (.arr .I) 0 [«#constant877ceb1341986ba76703d1071e55c2a7210c5aa0432d858b425e448351a09ff6node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant877ceb1341986ba76703d1071e55c2a7210c5aa0432d858b425e448351a09ff6»]
}

def sha256 : _root_.String := "4f4528a8a3d1915ae8f2d4a9ff145d25893f75ebfb42e65969bc11bf2c22e7fe"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableUnreadAliasKt#cAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
