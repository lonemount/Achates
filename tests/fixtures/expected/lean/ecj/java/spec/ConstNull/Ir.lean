import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNull#nullGuard(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.load (.local "x"))))] []), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "x")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNull#nullNotTest()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.nullcmp "isnull" (.const (.arr .I) "null")) [(.ret (some (.const .I "6")))] []), (.ret (some (.const .I "5")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNull#nullTest()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNull#nullThenFresh(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "t" (.const (.arr .I) "null") false), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2cccf0e8422f48466dff71da7a9962996af61fe36becfd4256197cb9d1da9032"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstNull#nullGuard(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstNull#nullNotTest()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstNull#nullTest()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstNull#nullThenFresh(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
