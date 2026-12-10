import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMultiFull#full(II)[[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.load (.local "n"))), (.checkNewsize (.load (.local "m"))), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.load (.local "n")), (.load (.local "m"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMultiFull#full3(III)[[[J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr (.arr .J))), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr (.arr .J))) }], body := [(.checkNewsize (.load (.local "a"))), (.checkNewsize (.load (.local "b"))), (.checkNewsize (.load (.local "c"))), (.assign "t1" (.multianewarray (.arr (.arr (.arr .J))) [(.load (.local "a")), (.load (.local "b")), (.load (.local "c"))]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMultiFull#fullConst()[[I", params := [], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "3")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "3")]) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7657df6921dcdd4ea5e594a2c57bb7721f37ec9f7d109233334a21052d514773"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnMultiFull#full(II)[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnMultiFull#full3(III)[[[J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnMultiFull#fullConst()[[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
