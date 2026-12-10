import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNullKt#nullGuard(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNullKt#nullNotTest()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "6")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNullKt#nullTest()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "1")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstNullKt#nullThenFresh(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "t" (.const (.arr .I) "null") false), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "888bc72f07c8dcc2a5bb0180d96ed527bd49e53712260d52f4d3066f7db7f8ea"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstNullKt#nullGuard(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstNullKt#nullNotTest()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstNullKt#nullTest()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstNullKt#nullThenFresh(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
