import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#afterNpe(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "v", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "v" (.load (.local "t2")) false), (.assign "t3" (.call "review.DeadCall#bad(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "v")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#afterNpeGood(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "v", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "v" (.load (.local "t2")) false), (.assign "t3" (.call "review.DeadCall#good(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "v")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#bad(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.assign "s0" (.load (.local "t2")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#callerOfDead(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.DeadCall#afterNpe(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#deadArmCall([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.assign "t1" (.call "review.DeadCall#bad(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#good(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "n")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DeadCall#liveCall(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.DeadCall#good(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7197ec47914b681f810a69df8ce29d5b75797165a1a585a3ff95be542b147fa0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.DeadCall#afterNpe(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadCall#afterNpeGood(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadCall#bad(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadCall#callerOfDead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadCall#deadArmCall([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadCall#good(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DeadCall#liveCall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
