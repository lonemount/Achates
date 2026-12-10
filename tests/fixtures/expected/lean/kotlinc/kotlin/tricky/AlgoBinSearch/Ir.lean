import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoBinSearchKt#lowerBound([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "key", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "lo", ty := .I }, { name := "hi", ty := .I }, { name := "mid", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "lo" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "hi" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "lo")) (.load (.local "hi"))) [(.brk 0)] []), (.assign "mid" (.binop "iushr" (.binop "iadd" (.load (.local "lo")) (.load (.local "hi"))) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "mid"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "mid")))) false), (.ite (.cmp "icmpge" (.load (.local "t1")) (.load (.local "key"))) [(.assign "hi" (.load (.local "mid")) false)] [(.assign "lo" (.binop "iadd" (.load (.local "mid")) (.const .I "1")) false)])]), (.ret (some (.load (.local "lo"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoBinSearchKt#search([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "key", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "lo", ty := .I }, { name := "hi", ty := .I }, { name := "mid", ty := .I }, { name := "t1", ty := .I }, { name := "v", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "lo" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "hi" (.binop "isub" (.alen (.local "a")) (.const .I "1")) false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpgt" (.load (.local "lo")) (.load (.local "hi"))) [(.brk 1)] []), (.assign "mid" (.binop "iushr" (.binop "iadd" (.load (.local "lo")) (.load (.local "hi"))) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "mid"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "mid")))) false), (.assign "v" (.load (.local "t1")) false), (.ite (.cmp "icmpge" (.load (.local "v")) (.load (.local "key"))) [(.ite (.cmp "icmple" (.load (.local "v")) (.load (.local "key"))) [(.brk 0)] []), (.assign "hi" (.binop "isub" (.load (.local "mid")) (.const .I "1")) false)] [(.assign "lo" (.binop "iadd" (.load (.local "mid")) (.const .I "1")) false)])]), (.ret (some (.unop "ineg" (.binop "iadd" (.load (.local "lo")) (.const .I "1")))))]), (.ret (some (.load (.local "mid"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoBinSearchKt#searchLong([JJ)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "key", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "lo", ty := .I }, { name := "hi", ty := .I }, { name := "mid", ty := .I }, { name := "t1", ty := .J }, { name := "v", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "lo" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "hi" (.binop "isub" (.alen (.local "a")) (.const .I "1")) false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpgt" (.load (.local "lo")) (.load (.local "hi"))) [(.brk 1)] []), (.assign "mid" (.binop "iushr" (.binop "iadd" (.load (.local "lo")) (.load (.local "hi"))) (.const .I "1")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "mid"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "mid")))) false), (.assign "v" (.load (.local "t1")) false), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "v")) (.load (.local "key"))) (.const .I "0")) [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "v")) (.load (.local "key"))) (.const .I "0")) [(.brk 0)] []), (.assign "hi" (.binop "isub" (.load (.local "mid")) (.const .I "1")) false)] [(.assign "lo" (.binop "iadd" (.load (.local "mid")) (.const .I "1")) false)])]), (.ret (some (.unop "ineg" (.binop "iadd" (.load (.local "lo")) (.const .I "1")))))]), (.ret (some (.load (.local "mid"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoBinSearchKt#searchSafe([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "key", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "lo", ty := .I }, { name := "hi", ty := .I }, { name := "mid", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "lo" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "hi" (.binop "isub" (.alen (.local "a")) (.const .I "1")) false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpgt" (.load (.local "lo")) (.load (.local "hi"))) [(.brk 1)] []), (.checkDivisor (.const .I "2")), (.assign "mid" (.binop "iadd" (.load (.local "lo")) (.binop "idiv" (.binop "isub" (.load (.local "hi")) (.load (.local "lo"))) (.const .I "2"))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "mid"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "mid")))) false), (.ite (.cmp "icmpge" (.load (.local "t1")) (.load (.local "key"))) [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "mid"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "mid")))) false), (.ite (.cmp "icmple" (.load (.local "t2")) (.load (.local "key"))) [(.brk 0)] []), (.assign "hi" (.binop "isub" (.load (.local "mid")) (.const .I "1")) false)] [(.assign "lo" (.binop "iadd" (.load (.local "mid")) (.const .I "1")) false)])]), (.ret (some (.unop "ineg" (.binop "iadd" (.load (.local "lo")) (.const .I "1")))))]), (.ret (some (.load (.local "mid"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "52e8ac4a70f34fbb11ee9566bdcab60cad30fd1e2f432ff50d5d79797a771a71"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoBinSearchKt#lowerBound([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoBinSearchKt#search([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoBinSearchKt#searchLong([JJ)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoBinSearchKt#searchSafe([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
