import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualRead#evenDot([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t2" (.load (.elem (.local "b") (.const .I "0"))) false), (.assign "t3" (.call "ownership.OwnSummaryMutualRead#oddDot([I[II)I" [(.load (.local "a")), (.load (.local "b")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualRead#evenSum([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.call "ownership.OwnSummaryMutualRead#oddSum([II)I" [(.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualRead#oddDot([I[II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t2" (.load (.elem (.local "b") (.const .I "0"))) false), (.assign "t3" (.call "ownership.OwnSummaryMutualRead#evenDot([I[II)I" [(.load (.local "a")), (.load (.local "b")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.binop "isub" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualRead#oddSum([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.call "ownership.OwnSummaryMutualRead#evenSum([II)I" [(.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "2")) (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualRead#selfDot([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnSummaryMutualRead#evenDot([I[II)I" [(.load (.local "a")), (.load (.local "a")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4ba3e9e43f5b044a501321a85f1433d5f5d8a64b4e5e78ac0cb88f1b22bc7f55"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnSummaryMutualRead#evenDot([I[II)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnSummaryMutualRead#evenSum([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnSummaryMutualRead#oddDot([I[II)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnSummaryMutualRead#oddSum([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnSummaryMutualRead#selfDot([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
