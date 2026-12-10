import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshReturnKt#fresh(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshReturnKt#freshByte(I)[B", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .B), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .B) (.load (.local "n"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshReturnKt#freshConst()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "5")), (.assign "t1" (.newarray (.arr .I) (.const .I "5")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnFreshReturnKt#freshLong(I)[J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .J), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .J) (.load (.local "n"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1616cd7d74b6f4a582e9122222904ff3ddf0fcf8801415cf82931b375d43ff25"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnFreshReturnKt#fresh(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshReturnKt#freshByte(I)[B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshReturnKt#freshConst()[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnFreshReturnKt#freshLong(I)[J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
