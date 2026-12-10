import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNew2D#identity(I)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "i", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "n"))]) false), (.assign "g" (.load (.local "t1")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.store (.elem (.local "t2") (.load (.local "i"))) (.const .I "1")), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNew2D#make(II)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNew2D#shape(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "s0", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "s1", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "g")), (.checkNonnull (.local "g")), (.assign "s0" (.binop "imul" (.alen (.local "g")) (.const .I "1000")) false), (.ite (.cmp "icmpne" (.alen (.local "g")) (.const .I "0")) [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "0")), (.assign "t2" (.load (.elem (.local "g") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.assign "s1" (.alen (.local "t2")) false)] [(.assign "s1" (.const .I "0") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.MultiNew2D#sumOfNew(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.assign "g" (.load (.local "t1")) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "g")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "g"))) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t4")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "t4"))) [(.brk 1)] []), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "g") (.load (.local "i")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "j"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "j")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.load (.local "t3")) (.const .I "1"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "957e229905e3223995264c7a1874820a9c76f06d284bf9736e0c7b9852eebaec"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.MultiNew2D#identity(I)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNew2D#make(II)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNew2D#shape(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.MultiNew2D#sumOfNew(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
