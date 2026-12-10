import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#fineAfterAssign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "a" (.const (.arr .I) "null") false), (.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.binop "iand" (.load (.local "x")) (.const .I "3"))), (.assign "t2" (.load (.elem (.local "a") (.binop "iand" (.load (.local "x")) (.const .I "3")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#indexAfterNull(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "v", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "x"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "x")))) false), (.assign "v" (.load (.local "t3")) false), (.ret (some (.binop "iadd" (.load (.local "v")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#lengthNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.ret (some (.alen (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#loadNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#loadNullBool()Z", params := [], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .B) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .B) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.conv "toBool" (.load (.local "t3")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#loadNullByte()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .B) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .B) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#loadNullChar()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .C) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .C) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#loadNullLong()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .J) }, { name := "t3", ty := .J }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .J) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#loadNullShort()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .S) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .S) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#storeNull(I)V", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.store (.elem (.local "t2") (.load (.local "i"))) (.const .I "1")), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNullLocalKt#storeNullLong(J)V", params := [{ name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .J) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .J) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.store (.elem (.local "t2") (.const .I "0")) (.load (.local "v"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "df6222bd44e71acf5cd81273d034b48be3f578c02050b35ac4ac00efa1cf41d0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArrNullLocalKt#fineAfterAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#indexAfterNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#lengthNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#loadNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#loadNullBool()Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#loadNullByte()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#loadNullChar()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#loadNullLong()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#loadNullShort()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#storeNull(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNullLocalKt#storeNullLong(J)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
