import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#bytes()[B", params := [], ret := { ty := (.arr .B), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "l0", ty := (.arr .B) }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .B) (.const .I "4")) false), (.assign "l0" (.load (.local "t1")) false), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "0")), (.store (.elem (.local "l0") (.const .I "0")) (.const .I "-1")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "1")), (.store (.elem (.local "l0") (.const .I "1")) (.const .I "0")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "2")), (.store (.elem (.local "l0") (.const .I "2")) (.const .I "127")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "3")), (.store (.elem (.local "l0") (.const .I "3")) (.const .I "-128")), (.ret (some (.load (.local "l0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#emptyLen()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "0")), (.assign "t1" (.newarray (.arr .I) (.const .I "0")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#fromParams(II)[I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l2", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.load (.local "x"))), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.load (.local "y"))), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.binop "iadd" (.load (.local "x")) (.load (.local "y")))), (.ret (some (.load (.local "l2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#pick(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "5")), (.assign "t1" (.newarray (.arr .I) (.const .I "5")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.const .I "5")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.const .I "4")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.const .I "3")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "3")), (.store (.elem (.local "l2") (.const .I "3")) (.const .I "2")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "4")), (.store (.elem (.local "l2") (.const .I "4")) (.const .I "1")), (.assign "t" (.load (.local "l2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#pickBool(I)Z", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }, { name := "l2", ty := (.arr .Z) }, { name := "t", ty := (.arr .Z) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .Z) (.const .I "3")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.const .I "0")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.const .I "1")), (.assign "t" (.load (.local "l2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.conv "toBool" (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#pickByte(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "l2", ty := (.arr .B) }, { name := "t", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .B) (.const .I "4")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.const .I "-1")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.const .I "0")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.const .I "127")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "3")), (.store (.elem (.local "l2") (.const .I "3")) (.const .I "-128")), (.assign "t" (.load (.local "l2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#pickChar(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "l2", ty := (.arr .C) }, { name := "t", ty := (.arr .C) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .C) (.const .I "3")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.const .I "97")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.const .I "122")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.const .I "65535")), (.assign "t" (.load (.local "l2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#pickLong(I)J", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "l2", ty := (.arr .J) }, { name := "t", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .J) (.const .I "3")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.const .J "1099511627776")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.const .J "-1")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.const .J "0")), (.assign "t" (.load (.local "l2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#pickShort(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "l2", ty := (.arr .S) }, { name := "t", ty := (.arr .S) }, { name := "t2", ty := .I }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .S) (.const .I "3")) false), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "0")), (.store (.elem (.local "l2") (.const .I "0")) (.const .I "-1")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "1")), (.store (.elem (.local "l2") (.const .I "1")) (.const .I "32767")), (.checkNonnull (.local "l2")), (.checkIndex (.local "l2") (.const .I "2")), (.store (.elem (.local "l2") (.const .I "2")) (.const .I "-32768")), (.assign "t" (.load (.local "l2")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#sumLit()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.checkIndex (.local "l1") (.const .I "0")), (.store (.elem (.local "l1") (.const .I "0")) (.const .I "10")), (.checkNonnull (.local "l1")), (.checkIndex (.local "l1") (.const .I "1")), (.store (.elem (.local "l1") (.const .I "1")) (.const .I "20")), (.checkNonnull (.local "l1")), (.checkIndex (.local "l1") (.const .I "2")), (.store (.elem (.local "l1") (.const .I "2")) (.const .I "30")), (.checkNonnull (.local "l1")), (.checkIndex (.local "l1") (.const .I "3")), (.store (.elem (.local "l1") (.const .I "3")) (.const .I "40")), (.assign "a" (.load (.local "l1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t3" (.load (.elem (.local "a") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t4" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "3")), (.assign "t5" (.load (.elem (.local "a") (.const .I "3"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))) (.load (.local "t4"))) (.load (.local "t5")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrLiteralKt#three()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "l0", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.assign "l0" (.load (.local "t1")) false), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "0")), (.store (.elem (.local "l0") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "1")), (.store (.elem (.local "l0") (.const .I "1")) (.const .I "2")), (.checkNonnull (.local "l0")), (.checkIndex (.local "l0") (.const .I "2")), (.store (.elem (.local "l0") (.const .I "2")) (.const .I "3")), (.ret (some (.load (.local "l0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9a1e5697442dfe822db84caf9da0e5322c121366d74407bebcdb1e34ce254ffc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArrLiteralKt#bytes()[B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#emptyLen()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#fromParams(II)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#pick(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#pickBool(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#pickByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#pickChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#pickLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#pickShort(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#sumLit()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrLiteralKt#three()[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
