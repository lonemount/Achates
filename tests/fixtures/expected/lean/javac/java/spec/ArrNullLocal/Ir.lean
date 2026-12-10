import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#fineAfterAssign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "a" (.const (.arr .I) "null") false), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "iand" (.load (.local "x")) (.const .I "3"))), (.assign "t2" (.load (.elem (.local "a") (.binop "iand" (.load (.local "x")) (.const .I "3")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#indexAfterNull(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "v", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "x"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "x")))) false), (.assign "v" (.load (.local "t2")) false), (.ret (some (.binop "iadd" (.load (.local "v")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#lengthNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#loadNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#loadNullBool()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .B) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.conv "toBool" (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#loadNullByte()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .B) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#loadNullChar()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .C) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#loadNullLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.const (.arr .J) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#loadNullShort()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.arr .S) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#storeNull(I)V", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.const .I "1")), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocal#storeNullLong(J)V", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.assign "t1" (.const (.arr .J) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.load (.local "v"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3fb0b228e9b4afdc3bb213529f5ad3a1d1820804ab39c2fbd6db51c29eedf598"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArrNullLocal#fineAfterAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#indexAfterNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#lengthNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#loadNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#loadNullBool()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#loadNullByte()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#loadNullChar()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#loadNullLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#loadNullShort()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#storeNull(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocal#storeNullLong(J)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
