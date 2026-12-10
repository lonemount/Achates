import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsRefKt#chain([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "d", ty := (.arr .I) }, { name := "e", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "b" (.load (.local "a")) false), (.assign "c" (.load (.local "b")) false), (.assign "d" (.load (.local "c")) false), (.assign "e" (.load (.local "d")) false), (.checkNonnull (.local "e")), (.checkIndex (.local "e") (.const .I "0")), (.store (.elem (.local "e") (.const .I "0")) (.const .I "7")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsRefKt#first([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "b" (.load (.local "a")) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t1" (.load (.elem (.local "b") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsRefKt#reassignParam([I[I)I", params := [{ name := "a0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a0")), (.checkNonnull (.local "b")), (.assign "a" (.load (.local "a0")) false), (.assign "a" (.load (.local "b")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t1" (.load (.elem (.local "b") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsRefKt#sumFive([I[I[I[I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "e", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "c")), (.checkNonnull (.local "d")), (.checkNonnull (.local "e")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t2" (.load (.elem (.local "b") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t3" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "d")), (.checkIndex (.local "d") (.const .I "0")), (.assign "t4" (.load (.elem (.local "d") (.const .I "0"))) false), (.checkNonnull (.local "e")), (.checkIndex (.local "e") (.const .I "0")), (.assign "t5" (.load (.elem (.local "e") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) (.load (.local "t4"))) (.load (.local "t5")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsRefKt#swapLocals([I[I)V", params := [{ name := "a0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "a", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "a0")), (.checkNonnull (.local "b0")), (.assign "a" (.load (.local "a0")) false), (.assign "b" (.load (.local "b0")) false), (.assign "t" (.load (.local "a")) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "1")), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.store (.elem (.local "b") (.const .I "0")) (.const .I "2")), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsRefKt#twoTypes([I[J)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "_i_a__run_LocalsRefKt_twoTypes_1", ty := .I }, { name := "x", ty := (.arr .I) }, { name := "y", ty := (.arr .J) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "_i_a__run_LocalsRefKt_twoTypes_1" (.const .I "0") false), (.assign "x" (.load (.local "a")) false), (.checkNonnull (.local "x")), (.checkIndex (.local "x") (.const .I "0")), (.store (.elem (.local "x") (.const .I "0")) (.const .I "1")), (.assign "_i_a__run_LocalsRefKt_twoTypes_1" (.const .I "0") false), (.assign "y" (.load (.local "b")) false), (.checkNonnull (.local "y")), (.checkIndex (.local "y") (.const .I "0")), (.store (.elem (.local "y") (.const .I "0")) (.const .J "2")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9036551b121477eb489b0c90c02cc0e15ba0b34d96964ce9cd65b7db57552527"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsRefKt#chain([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsRefKt#first([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsRefKt#reassignParam([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsRefKt#sumFive([I[I[I[I[I)I", [], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.nonnull 3), (.nonnull 4), (.unshared 0), (.unshared 1), (.unshared 2), (.unshared 3), (.unshared 4), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 0 3), (.disjoint 0 4), (.disjoint 1 2), (.disjoint 1 3), (.disjoint 1 4), (.disjoint 2 3), (.disjoint 2 4), (.disjoint 3 4), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsRefKt#swapLocals([I[I)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsRefKt#twoTypes([I[J)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
