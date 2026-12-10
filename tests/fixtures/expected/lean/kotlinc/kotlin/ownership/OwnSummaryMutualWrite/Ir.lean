import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualWriteKt#callEvenSame([I)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "ownership.OwnSummaryMutualWriteKt#evenPair([I[II)V" [(.load (.local "a")), (.load (.local "a")), (.const .I "3")] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualWriteKt#evenPair([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret none)] []), (.call "ownership.OwnSummaryMutualWriteKt#oddPair([I[II)V" [(.load (.local "a")), (.load (.local "b")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnSummaryMutualWriteKt#oddPair([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret none)] []), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "0")), (.assign "t1" (.load (.elem (.local "b") (.const .I "0"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.call "ownership.OwnSummaryMutualWriteKt#evenPair([I[II)V" [(.load (.local "a")), (.load (.local "b")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c8dfb1af5ebcce6d46484c8090ffecb891eaf3680318ce4d7fd160b907a95584"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnSummaryMutualWriteKt#evenPair([I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnSummaryMutualWriteKt#oddPair([I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
