import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJoinThenReassign#rejoined([I[IZ)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "t" (.load (.local "s0")) false), (.assign "t" (.load (.local "a")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJoinThenReassign#unusedJoin([I[IZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "s0_1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "t" (.load (.local "s0")) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0_1" (.const .I "0") false)] [(.assign "s0_1" (.const .I "1") false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "62b2177a0ae49d4523b596adfff1f978835b4802c71ae03161ffbf195cb7ee62"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJoinThenReassign#rejoined([I[IZ)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnJoinThenReassign#unusedJoin([I[IZ)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
