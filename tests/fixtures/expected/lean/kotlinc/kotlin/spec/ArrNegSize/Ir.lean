import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#lenB(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .B) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#lenC(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .C) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#lenI(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#lenJ(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .J) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#lenS(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .S) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#lenZ(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .Z) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#minSize()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "-2147483648")), (.assign "t1" (.newarray (.arr .I) (.const .I "-2147483648")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#negConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "-1")), (.assign "t1" (.newarray (.arr .I) (.const .I "-1")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSizeKt#sizeSum(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "iadd" (.load (.local "a")) (.load (.local "b")))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.load (.local "a")) (.load (.local "b")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "da71306dc61af4e439c8a1453b3ce63b3490958c11fd5741388933a63b4ae33b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArrNegSizeKt#lenB(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#lenC(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#lenI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#lenJ(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#lenS(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#lenZ(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#minSize()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#negConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSizeKt#sizeSum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
