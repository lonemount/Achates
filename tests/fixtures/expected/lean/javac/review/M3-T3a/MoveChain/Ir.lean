import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#freshIntoFresh([[[II)V", params := [{ name := "z", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNewsize (.const .I "3")), (.assign "t2" (.newarray (.arr .I) (.const .I "3")) false), (.assign "t" (.load (.local "t2")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.store (.elem (.local "g") (.const .I "0")) (.load (.local "t"))), (.checkNonnull (.local "z")), (.checkIndex (.local "z") (.load (.local "i"))), (.store (.elem (.local "z") (.load (.local "i"))) (.load (.local "g"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "9")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#moveIntoFreshThenReturn(I)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.load (.local "n"))]) false), (.assign "g" (.load (.local "t1")) false), (.checkNewsize (.load (.local "n"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t2")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "1")), (.store (.elem (.local "g") (.const .I "1")) (.load (.local "t"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#moveTwiceViaCopy([[I)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "u", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.assign "u" (.load (.local "t")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t"))), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.store (.elem (.local "m") (.const .I "1")) (.load (.local "u"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#partStored([[I)[[I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "3")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "3")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t2"))), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#retAfterMove([[I)[I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t"))), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#retPartMoved([[[I)[[I", params := [{ name := "z", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNewsize (.const .I "3")), (.assign "t2" (.newarray (.arr .I) (.const .I "3")) false), (.assign "t" (.load (.local "t2")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.store (.elem (.local "g") (.const .I "0")) (.load (.local "t"))), (.checkNonnull (.local "z")), (.checkIndex (.local "z") (.const .I "0")), (.store (.elem (.local "z") (.const .I "0")) (.load (.local "g"))), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#retRowOfFresh(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.load (.local "n"))]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#rowFollows([[[I)V", params := [{ name := "z", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "1")), (.assign "t2" (.load (.elem (.local "g") (.const .I "1"))) false), (.assign "r" (.load (.local "t2")) false), (.checkNonnull (.local "z")), (.checkIndex (.local "z") (.const .I "0")), (.store (.elem (.local "z") (.const .I "0")) (.load (.local "g"))), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.store (.elem (.local "r") (.const .I "0")) (.const .I "4")), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#rowOfParamIntoFresh([[I)[[I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "1")), (.checkNewsize (.const .I "1")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "1"), (.const .I "1")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t2" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.store (.elem (.local "g") (.const .I "0")) (.load (.local "t2"))), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.MoveChain#twoLevels([[[II)V", params := [{ name := "z", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.checkNewsize (.const .I "1")), (.checkNewsize (.const .I "1")), (.assign "t2" (.multianewarray (.arr (.arr .I)) [(.const .I "1"), (.const .I "1")]) false), (.assign "g" (.load (.local "t2")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.store (.elem (.local "g") (.const .I "0")) (.load (.local "t"))), (.checkNonnull (.local "z")), (.checkIndex (.local "z") (.load (.local "i"))), (.store (.elem (.local "z") (.load (.local "i"))) (.load (.local "g"))), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t3" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.store (.elem (.local "t3") (.const .I "1")) (.const .I "5")), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "6")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "336489e65fe9769e7dc9a0f136a4575eee667d1aa6c6f227dacfaa929ee41604"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.MoveChain#freshIntoFresh([[[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.MoveChain#moveIntoFreshThenReturn(I)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.MoveChain#retRowOfFresh(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.MoveChain#rowFollows([[[I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.MoveChain#twoLevels([[[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
