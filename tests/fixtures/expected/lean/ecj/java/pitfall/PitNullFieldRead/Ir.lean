import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.Late#<init>()V", params := [{ name := "this", ty := (.cls "pitfall.Late"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I", params := [{ name := "h", ty := (.cls "pitfall.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "pitfall.Holder" "data")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I", params := [{ name := "h", ty := (.cls "pitfall.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "pitfall.Holder" "data")) false), (.ite (.nullcmp "isnull" (.load (.local "t1"))) [(.ret (some (.const .I "-1")))] []), (.checkNonnull (.local "h")), (.assign "t2" (.load (.field (.local "h") "pitfall.Holder" "data")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I", params := [{ name := "h", ty := (.cls "pitfall.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "pitfall.Holder" "data")) false), (.ite (.nullcmp "isnull" (.load (.local "t1"))) [(.checkNewsize (.const .I "4")), (.assign "t2" (.newarray (.arr .I) (.const .I "4")) false), (.checkNonnull (.local "h")), (.store (.field (.local "h") "pitfall.Holder" "data") (.load (.local "t2")))] []), (.checkNonnull (.local "h")), (.assign "t3" (.load (.field (.local "h") "pitfall.Holder" "data")) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I", params := [{ name := "h", ty := (.cls "pitfall.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "d", ty := (.arr .I) }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "pitfall.Holder" "data")) false), (.assign "d" (.load (.local "t1")) false), (.ite (.nullcmp "notnull" (.load (.local "d"))) [(.checkNonnull (.local "d")), (.assign "s0" (.alen (.local "d")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullFieldRead#readUnset()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "pitfall.Late") }, { name := "l", ty := (.cls "pitfall.Late") }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "pitfall.Late") false), (.call "pitfall.Late#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l" (.load (.local "t1")) false), (.checkNonnull (.local "l")), (.assign "t2" (.load (.field (.local "l") "pitfall.Late" "data")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "pitfall.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "data", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "pitfall.Late", kind := "final", super := "java.lang.Object", fields := [{ name := "data", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6bc6a735d444da992503caeb49c536dab82943a0054f77978873b95a4f958cc5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitNullFieldRead#first(Lpitfall/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullFieldRead#guarded(Lpitfall/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullFieldRead#lazy(Lpitfall/Holder;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullFieldRead#lengthOrZero(Lpitfall/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
