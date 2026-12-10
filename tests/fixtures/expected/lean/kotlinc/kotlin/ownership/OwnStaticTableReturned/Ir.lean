import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturnedKt#copy()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "l2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturnedKt" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNewsize (.alen (.local "t1"))), (.assign "t2" (.newarray (.arr .I) (.alen (.local "t1"))) false), (.assign "c" (.load (.local "t2")) false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "c")), (.assign "l2" (.alen (.local "c")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l2"))) [(.brk 0)] []), (.assign "t3" (.load (.static "ownership.OwnStaticTableReturnedKt" "T" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t4"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturnedKt#row(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturnedKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturnedKt#rowCopy(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "j", ty := .I }, { name := "l4", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturnedKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "r" (.load (.local "t2")) false), (.checkNonnull (.local "r")), (.checkNewsize (.alen (.local "r"))), (.assign "t3" (.newarray (.arr .I) (.alen (.local "r"))) false), (.assign "c" (.load (.local "t3")) false), (.assign "j" (.const .I "0") false), (.checkNonnull (.local "c")), (.assign "l4" (.alen (.local "c")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "j"))), (.assign "t4" (.load (.elem (.local "r") (.load (.local "j")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "j"))), (.store (.elem (.local "c") (.load (.local "j"))) (.load (.local "t4"))), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturnedKt#rowViaLocal(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturnedKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "r" (.load (.local "t2")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturnedKt#table()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturnedKt" "T" (.arr .I))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6")] }

def «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode3» : _root_.Sem.Ir.ConstantArray :=
  { id := 3, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1), (.ref 2)] }

def «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104a» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTableReturnedKt" "M" (.arr (.arr .I)) 3 [«#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode0», «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode1», «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode2», «#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104anode3»])

def «#constant1094d484c0514cd92dfe3f51715b82dda1f28e759de4692c7cc2936f37b4393anode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constant1094d484c0514cd92dfe3f51715b82dda1f28e759de4692c7cc2936f37b4393a» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTableReturnedKt" "T" (.arr .I) 0 [«#constant1094d484c0514cd92dfe3f51715b82dda1f28e759de4692c7cc2936f37b4393anode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := [«#constantc41ef354e8a12bba7d67c952382b26fdb776c212c42111d3cf43da64cb5a104a», «#constant1094d484c0514cd92dfe3f51715b82dda1f28e759de4692c7cc2936f37b4393a»]
}

def sha256 : _root_.String := "3c7826458c1f08c61068f03f0b3396d0162d7d3d3aff78a0b3be1285a5eee27a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticTableReturnedKt#copy()[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTableReturnedKt#rowCopy(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
