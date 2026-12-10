import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "v", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.assign "v" (.load (.local "t3")) false), (.assign "t4" (.call "ownership.OwnCalleeAfterNpeKt#f(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t4")) (.load (.local "v")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "v", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.assign "v" (.load (.local "t3")) false), (.assign "t4" (.call "ownership.OwnCalleeAfterNpeKt#h(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t4")) (.load (.local "v")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAfterNpeKt#dead([II)I", params := [{ name := "a", ty := (.arr .I), nullable := true, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "t1" (.call "ownership.OwnCalleeAfterNpeKt#f(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAfterNpeKt#f(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "s0_1", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.assign "s0" (.load (.local "t")) false), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "s0")), (.checkIndex (.local "s0") (.const .I "0")), (.assign "t2" (.load (.elem (.local "s0") (.const .I "0"))) false), (.assign "s0_1" (.load (.local "t2")) false)] [(.assign "s0_1" (.const .I "0") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCalleeAfterNpeKt#h(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "n")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cc882559f1f06b4afe93ed0031c412702fedf942616f28641f649b16be59c23f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCalleeAfterNpeKt#afterNpe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAfterNpeKt#dead([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAfterNpeKt#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCalleeAfterNpeKt#h(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
