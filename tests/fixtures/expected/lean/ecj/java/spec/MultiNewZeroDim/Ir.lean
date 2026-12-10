import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNewZeroDim#bothZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.const .I "0")), (.checkNewsize (.const .I "0")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "0"), (.const .I "0")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.ret (some (.alen (.local "g"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNewZeroDim#negAfterZero(I)I", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.const .I "0")), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "0"), (.load (.local "m"))]) false), (.checkNonnull (.local "t1")), (.ret (some (.binop "iadd" (.alen (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNewZeroDim#zeroInner(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.const .I "0")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.const .I "0")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.ite (.cmp "icmpne" (.alen (.local "g")) (.const .I "0")) [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "g")), (.assign "s0" (.binop "iadd" (.alen (.local "t2")) (.alen (.local "g"))) false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNewZeroDim#zeroMiddle(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .J))) }, { name := "g", ty := (.arr (.arr (.arr .J))) }, { name := "t2", ty := (.arr (.arr .J)) }, { name := "s0", ty := .I }], body := [(.checkNewsize (.load (.local "a"))), (.checkNewsize (.const .I "0")), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .J))) [(.load (.local "a")), (.const .I "0"), (.load (.local "c"))]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.ite (.cmp "icmpne" (.alen (.local "g")) (.const .I "0")) [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "g")), (.assign "s0" (.binop "iadd" (.alen (.local "t2")) (.alen (.local "g"))) false)] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNewZeroDim#zeroOuter(I)I", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.const .I "0")), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "0"), (.load (.local "m"))]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.ret (some (.alen (.local "g"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c64b38151d5cb1263c421443e3f401702a536dd306fa328988221191ffabcb69"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.MultiNewZeroDim#bothZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNewZeroDim#negAfterZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNewZeroDim#zeroInner(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNewZeroDim#zeroMiddle(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNewZeroDim#zeroOuter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
