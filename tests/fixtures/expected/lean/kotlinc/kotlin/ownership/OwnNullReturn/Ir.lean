import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullReturnKt#maybe(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := true, unsigned := false }, locals := [{ name := "r", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "r" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.assign "r" (.load (.local "t1")) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnNullReturnKt#nothing()[I", params := [], ret := { ty := (.arr .I), nullable := true, unsigned := false }, locals := [], body := [(.ret (some (.const (.arr .I) "null")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b06e71fdf57bf1eb42531a112c946530209dba1dffb25c9e34e307e1b1b9cc6f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnNullReturnKt#maybe(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnNullReturnKt#nothing()[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
