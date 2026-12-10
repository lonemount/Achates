import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#codeAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.Registry" "CODES" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#distance(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.load (.local "x")) (.const .J "-9223372036854775808"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#flagged(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#narrow(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.const .I "-3") (.load (.local "b"))) (.const .I "300")) (.const .I "65"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#pack(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.binop "ishl" (.binop "iand" (.load (.local "a")) (.const .I "255")) (.const .I "5")) (.binop "iand" (.load (.local "b")) (.const .I "255")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#room(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.const .I "2147483647") (.load (.local "x")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#rowAt(II)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.Limits" "ROWS" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "j")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#tableAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.Limits" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#tableSum()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.assign "t1" (.load (.static "spec.Limits" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t1"))) [(.brk 0)] []), (.assign "t2" (.load (.static "spec.Limits" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t3"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtCompanionConstKt#wideAt(I)J", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "spec.Limits" "WIDE" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dacnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dacnode1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dacnode2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dac» : _root_.Sem.Ir.Constant :=
  (.array "spec.Limits" "ROWS" (.arr (.arr .I)) 2 [«#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dacnode0», «#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dacnode1», «#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dacnode2»])

def «#constant6bccd1893952671fb197c209089f16328a6695b04cf0296486b06afff39d075cnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7"), (.scalar "8")] }

def «#constant6bccd1893952671fb197c209089f16328a6695b04cf0296486b06afff39d075c» : _root_.Sem.Ir.Constant :=
  (.array "spec.Limits" "TABLE" (.arr .I) 0 [«#constant6bccd1893952671fb197c209089f16328a6695b04cf0296486b06afff39d075cnode0»])

def «#constant17bfdf601f22e5174954e48611f2f64719b175b600f7e990a12b439f7e7ee963node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "1"), (.scalar "-1"), (.scalar "9223372036854775807")] }

def «#constant17bfdf601f22e5174954e48611f2f64719b175b600f7e990a12b439f7e7ee963» : _root_.Sem.Ir.Constant :=
  (.array "spec.Limits" "WIDE" (.arr .J) 0 [«#constant17bfdf601f22e5174954e48611f2f64719b175b600f7e990a12b439f7e7ee963node0»])

def «#constant58a0342aec090df1aa57577a9e3d303ce39ffee1debf87f17c7da48e184d5b89node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "10"), (.scalar "20"), (.scalar "30")] }

def «#constant58a0342aec090df1aa57577a9e3d303ce39ffee1debf87f17c7da48e184d5b89» : _root_.Sem.Ir.Constant :=
  (.array "spec.Registry" "CODES" (.arr .I) 0 [«#constant58a0342aec090df1aa57577a9e3d303ce39ffee1debf87f17c7da48e184d5b89node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := [«#constant63058ccb1d03f3dcb610f43b4d046fa6c49566c1b9e59e92c0e0c1f533f95dac», «#constant6bccd1893952671fb197c209089f16328a6695b04cf0296486b06afff39d075c», «#constant17bfdf601f22e5174954e48611f2f64719b175b600f7e990a12b439f7e7ee963», «#constant58a0342aec090df1aa57577a9e3d303ce39ffee1debf87f17c7da48e184d5b89»]
}

def sha256 : _root_.String := "ec4cf6b95ef3fb29d73f8753491ed8262a31eec6bd4eb133e1d06c36d2266b9e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.KtCompanionConstKt#codeAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#distance(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#flagged(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#narrow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#pack(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#room(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#rowAt(II)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#tableAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#tableSum()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.KtCompanionConstKt#wideAt(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
