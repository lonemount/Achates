import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitchKt#negKeysScaled(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.binop "ishl" (.load (.local "x")) (.const .I "16")) [(["-196608"], [(.assign "s0" (.const .I "1") false)]), (["-65536"], [(.assign "s0" (.const .I "2") false)]), (["0"], [(.assign "s0" (.const .I "3") false)]), (["131072"], [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitchKt#sparse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "s0" (.const .I "10") false)]), (["100"], [(.assign "s0" (.const .I "20") false)]), (["10000"], [(.assign "s0" (.const .I "30") false)]), (["1000000"], [(.assign "s0" (.const .I "40") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitchKt#twoKeys(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "5") false)]), (["1000"], [(.assign "s0" (.const .I "6") false)])] [(.assign "s0" (.const .I "7") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitchKt#unsortedScaled(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.binop "imul" (.load (.local "x")) (.const .I "100")) [(["-400"], [(.assign "s0" (.const .I "4") false)]), (["200"], [(.assign "s0" (.const .I "5") false)]), (["500"], [(.assign "s0" (.const .I "2") false)]), (["900"], [(.assign "s0" (.const .I "1") false)]), (["7000"], [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitchKt#viaBreak(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "1") false), (.switch (.binop "imul" (.load (.local "x")) (.const .I "1000")) [(["-2000"], [(.assign "r" (.const .I "30") false)]), (["0"], [(.assign "r" (.const .I "10") false)]), (["3000"], [(.assign "r" (.const .I "20") false)]), (["5000"], [(.assign "r" (.const .I "40") false)])] [(.assign "r" (.unop "ineg" (.load (.local "r"))) false)]), (.ret (some (.binop "imul" (.load (.local "r")) (.const .I "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitchKt#viaShift(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.binop "ishl" (.const .I "1") (.load (.local "x"))) [(["-2147483648"], [(.assign "s0" (.const .I "6") false)]), (["1"], [(.assign "s0" (.const .I "1") false)]), (["16"], [(.assign "s0" (.const .I "2") false)]), (["256"], [(.assign "s0" (.const .I "3") false)]), (["65536"], [(.assign "s0" (.const .I "4") false)]), (["1073741824"], [(.assign "s0" (.const .I "5") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "513d300105dccb8758dc48e33978d57daafdf77f61c8c9e35ebc07230eef28f1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LookupSwitchKt#negKeysScaled(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitchKt#sparse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitchKt#twoKeys(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitchKt#unsortedScaled(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitchKt#viaBreak(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitchKt#viaShift(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
