import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2D#at(II)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTable2D" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "c"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "c")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2D#rowSum(I)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "row", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTable2D" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.assign "row" (.load (.local "t2")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "row")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "row"))) [(.brk 0)] []), (.checkNonnull (.local "row")), (.checkIndex (.local "row") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "row") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2D#rows()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.assign "t1" (.load (.static "spec.StaticTable2D" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTable2D#trace()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t4", ty := (.arr (.arr .I)) }, { name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.assign "t4" (.load (.static "spec.StaticTable2D" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t4")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t4"))) [(.brk 0)] []), (.assign "t1" (.load (.static "spec.StaticTable2D" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3")] }

def «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "4"), (.scalar "5"), (.scalar "6")] }

def «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr .I), elements := [(.scalar "7"), (.scalar "8"), (.scalar "9")] }

def «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node3» : _root_.Sem.Ir.ConstantArray :=
  { id := 3, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1), (.ref 2)] }

def «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTable2D" "GRID" (.arr (.arr .I)) 3 [«#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node0», «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node1», «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node2», «#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711node3»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constant004e617b0b9f8517eec6d65e2d1cb62528ba1d0b4967ca7f569d05e95f5af711»]
}

def sha256 : _root_.String := "bcad573f25388a0bb826845e0206554a8a18c5625bdf81ae56a78bc51f952e81"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTable2D#at(II)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTable2D#rowSum(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTable2D#rows()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTable2D#trace()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
