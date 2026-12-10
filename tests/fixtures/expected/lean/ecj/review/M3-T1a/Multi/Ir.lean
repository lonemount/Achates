import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Multi#bools(I)[[Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .Z)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .Z)) }, { name := "b", ty := (.arr (.arr .Z)) }, { name := "t2", ty := (.arr .Z) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.multianewarray (.arr (.arr .Z)) [(.load (.local "n")), (.load (.local "n"))]) false), (.assign "b" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t2" (.load (.elem (.local "b") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.store (.elem (.local "t2") (.const .I "0")) (.const .I "1")), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Multi#cell3([[[IIII)I", params := [{ name := "x", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "x")), (.checkIndex (.local "x") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "x") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "j")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "k"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "k")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Multi#cube(III)[[[I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .I))) }, { name := "x", ty := (.arr (.arr (.arr .I))) }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "a"))), (.checkNewsize (.load (.local "b"))), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .I))) [(.load (.local "a")), (.load (.local "b")), (.load (.local "c"))]) false), (.assign "x" (.load (.local "t1")) false), (.checkNonnull (.local "x")), (.checkIndex (.local "x") (.const .I "0")), (.assign "t2" (.load (.elem (.local "x") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.store (.elem (.local "t3") (.const .I "0")) (.const .I "1")), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Multi#rowsOf([JI)[[J" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Multi#set3([[[IIIII)V", params := [{ name := "x", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "x")), (.checkIndex (.local "x") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "x") (.load (.local "i")))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "j")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "k"))), (.store (.elem (.local "t2") (.load (.local "k"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Multi#sumRows([[I)I", params := [{ name := "g", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "j", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "g")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "g"))) [(.brk 0)] []), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "g") (.load (.local "i")))) false), (.assign "r" (.load (.local "t1")) false), (.assign "j" (.const .I "0") false), (.loop 1 [(.checkNonnull (.local "r")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "r"))) [(.brk 1)] []), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "j"))), (.assign "t2" (.load (.elem (.local "r") (.load (.local "j")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6efee7c594ceee295abb3e2441b4d977146a85ab51dbf1715a3bb9baf4cfef25"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Multi#bools(I)[[Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Multi#cell3([[[IIII)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Multi#cube(III)[[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Multi#set3([[[IIIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Multi#sumRows([[I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
