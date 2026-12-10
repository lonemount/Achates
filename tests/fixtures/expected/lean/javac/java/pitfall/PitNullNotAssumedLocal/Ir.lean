import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#maybeFresh(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#maybeFromParam([IZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "t" (.load (.local "a")) false), (.ite (.cmp "icmpne" (.load (.local "c_1")) (.const .I "0")) [(.assign "t" (.const (.arr .I) "null") false)] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#nullInLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "t" (.const (.arr .I) "null") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNewsize (.binop "iadd" (.load (.local "i")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.load (.local "i")) (.const .I "1"))) false), (.assign "t" (.load (.local "t1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#nullTestOfMaybe([IZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "t" (.load (.local "s0")) false), (.ite (.nullcmp "isnull" (.load (.local "t"))) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#paramNullTest([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.nullcmp "isnull" (.load (.local "a"))) [(.ret (some (.const .I "-1")))] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#reassignedUnconditionally([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.assign "t" (.load (.local "a")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitNullNotAssumedLocal#viaParam([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8001b5f12cfb6da6fcaff2003aae5ec08708f22131e13a030ec5f016c0acf979"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitNullNotAssumedLocal#maybeFresh(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullNotAssumedLocal#maybeFromParam([IZ)I", [], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullNotAssumedLocal#nullInLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullNotAssumedLocal#nullTestOfMaybe([IZ)I", [], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullNotAssumedLocal#paramNullTest([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullNotAssumedLocal#reassignedUnconditionally([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitNullNotAssumedLocal#viaParam([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
