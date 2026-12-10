import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3SwapKt#entry([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t1" (.call "ownership.MutualBoundRefCycle3SwapKt#f([I[II)I" [(.load (.local "a")), (.load (.local "b")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3SwapKt#f([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t2" (.load (.elem (.local "b") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t3" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "1")), (.assign "t4" (.load (.elem (.local "b") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))), (.assign "t5" (.call "ownership.MutualBoundRefCycle3SwapKt#g([I[II)I" [(.load (.local "b")), (.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3SwapKt#g([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t1" (.load (.elem (.local "a") (.const .I "1"))) false), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "1")), (.assign "t2" (.load (.elem (.local "b") (.const .I "1"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t3" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "1")), (.store (.elem (.local "b") (.const .I "1")) (.binop "ixor" (.load (.local "t2")) (.load (.local "t3")))), (.assign "t4" (.call "ownership.MutualBoundRefCycle3SwapKt#h([I[II)I" [(.load (.local "a")), (.load (.local "b")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.MutualBoundRefCycle3SwapKt#h([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "2")), (.assign "t1" (.load (.elem (.local "b") (.const .I "2"))) false), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t2" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.store (.elem (.local "a") (.const .I "2")) (.binop "iadd" (.load (.local "t2")) (.load (.local "n")))), (.assign "t3" (.call "ownership.MutualBoundRefCycle3SwapKt#f([I[II)I" [(.load (.local "b")), (.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2aab7cfb7fe6e42ea909de23eec49a4b8c9e8f2be03ce03d1aaea65dfe0a9391"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.MutualBoundRefCycle3SwapKt#entry([I[II)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefCycle3SwapKt#f([I[II)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefCycle3SwapKt#g([I[II)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.MutualBoundRefCycle3SwapKt#h([I[II)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
