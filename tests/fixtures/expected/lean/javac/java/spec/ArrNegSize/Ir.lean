import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#lenB(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .B) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#lenC(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .C) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#lenI(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#lenJ(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .J) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#lenS(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .S) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#lenZ(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .Z) (.load (.local "n"))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#minSize()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "-2147483648")), (.assign "t1" (.newarray (.arr .I) (.const .I "-2147483648")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#multiNegBoth(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#multiNegInner(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.const .I "-1")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.const .I "-1")]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#multiNegOuter(I)I", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.const .I "-1")), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "-1"), (.load (.local "m"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#negConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "-1")), (.assign "t1" (.newarray (.arr .I) (.const .I "-1")) false), (.assign "a" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ArrNegSize#sizeSum(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "iadd" (.load (.local "a")) (.load (.local "b")))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.load (.local "a")) (.load (.local "b")))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "641f162bd6cb912344662734ba1386e11b298abbd14b4a12af4feab1f1328aae"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ArrNegSize#lenB(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#lenC(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#lenI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#lenJ(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#lenS(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#lenZ(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#minSize()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#multiNegBoth(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#multiNegInner(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#multiNegOuter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#negConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ArrNegSize#sizeSum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
