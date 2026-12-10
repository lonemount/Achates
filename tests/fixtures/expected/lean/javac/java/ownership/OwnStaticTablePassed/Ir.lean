import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#fill([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "v"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#passRead()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassed" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassed#sumOf([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#passRow(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "t3" (.call "ownership.OwnStaticTablePassed#sumOf([I)I" [(.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#passRowWrite(I)V", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.call "ownership.OwnStaticTablePassed#fill([II)V" [(.load (.local "t2")), (.const .I "9")] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#passScaled()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassed" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassed#scaled([I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#passWrite()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassed" "T" (.arr .I))) false), (.call "ownership.OwnStaticTablePassed#fill([II)V" [(.load (.local "t1")), (.const .I "9")] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#scaled([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnStaticTablePassed#sumOf([I)I" [(.load (.local "a"))] none)), (.assign "t2" (.load (.static "ownership.OwnStaticTablePassed" "K" .I)) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassed#sumOf([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#constant422cb217d97e68bc16627059c50cec8ca0ad70686e52927a82b78edc499cafde» : _root_.Sem.Ir.Constant :=
  (.scalar "ownership.OwnStaticTablePassed" "K" .I "3")

def «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)) 2 [«#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334node0», «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334node1», «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334node2»])

def «#constanteff72e51ae64ccc1ac681ee4a4bd5727b4e53ba778714c42eaa5906a75cdf671node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constanteff72e51ae64ccc1ac681ee4a4bd5727b4e53ba778714c42eaa5906a75cdf671» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassed" "T" (.arr .I) 0 [«#constanteff72e51ae64ccc1ac681ee4a4bd5727b4e53ba778714c42eaa5906a75cdf671node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := [«#constant422cb217d97e68bc16627059c50cec8ca0ad70686e52927a82b78edc499cafde», «#constantbe2b6a7794b3fadfcd98cd0e48a1d5f0690e66d474c0d40fb4f83595003ca334», «#constanteff72e51ae64ccc1ac681ee4a4bd5727b4e53ba778714c42eaa5906a75cdf671»]
}

def sha256 : _root_.String := "2978dc73fce7f8223cbb695e4e91f956cf1686b6853247e9964dc96cc2be88e2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticTablePassed#fill([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassed#passRead()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassed#passRow(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassed#passScaled()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassed#scaled([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassed#sumOf([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
