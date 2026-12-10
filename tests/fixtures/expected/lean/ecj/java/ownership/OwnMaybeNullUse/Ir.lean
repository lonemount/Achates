import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMaybeNullUse#may([IZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t1" (.load (.elem (.local "t") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMaybeNullUse#testedFirst(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false)] []), (.ite (.nullcmp "notnull" (.load (.local "t"))) [(.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t") (.const .I "0"))) false), (.assign "s0" (.load (.local "t2")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ec3178d101ddebffe39599955048850ffd35959b8d22db7e93fc6ba53643808b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnMaybeNullUse#may([IZ)I", [], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnMaybeNullUse#testedFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
