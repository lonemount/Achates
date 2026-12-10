import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#afterLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "s")) (.load (.local "t3")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#copyThenUse(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }], body := [(.assign "t" (.const (.arr .I) "null") false), (.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.assign "t3" (.const (.arr .I) "null") false), (.checkNonnull (.local "t3")), (.ret (some (.binop "iadd" (.binop "iadd" (.alen (.local "t")) (.alen (.local "t3"))) (.load (.local "n")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#divideFirst(I)I", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkDivisor (.load (.local "d"))), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "idiv" (.const .I "100") (.load (.local "d"))) (.load (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#lengthNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.ret (some (.alen (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#loadNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#loadNullByte()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .B) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .B) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#loadNullLong(I)J", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .J) }, { name := "t3", ty := .J }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .J) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#storeNull(I)V", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.store (.elem (.local "t2") (.load (.local "i"))) (.const .I "1")), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullLocalUseKt#writeThenNull([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "5")), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.ret (some (.alen (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "25eb33ab0b21bb9bc83e5729c107f652641accdb0f717ec72dc2bcf4813a9ed3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitNullLocalUseKt#afterLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#copyThenUse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#divideFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#lengthNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#loadNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#loadNullByte()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#loadNullLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#storeNull(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullLocalUseKt#writeThenNull([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
