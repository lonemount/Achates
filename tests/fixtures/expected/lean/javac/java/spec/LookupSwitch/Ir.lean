import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitch#negKeysScaled(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.binop "ishl" (.load (.local "x")) (.const .I "16")) [(["-196608"], [(.ret (some (.const .I "1")))]), (["-65536"], [(.ret (some (.const .I "2")))]), (["0"], [(.ret (some (.const .I "3")))]), (["131072"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitch#sparse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "10")))]), (["100"], [(.ret (some (.const .I "20")))]), (["10000"], [(.ret (some (.const .I "30")))]), (["1000000"], [(.ret (some (.const .I "40")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitch#twoKeys(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "5")))]), (["1000"], [(.ret (some (.const .I "6")))])] [(.ret (some (.const .I "7")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitch#unsortedScaled(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.binop "imul" (.load (.local "x")) (.const .I "100")) [(["-400"], [(.ret (some (.const .I "4")))]), (["200"], [(.ret (some (.const .I "5")))]), (["500"], [(.ret (some (.const .I "2")))]), (["900"], [(.ret (some (.const .I "1")))]), (["7000"], [(.ret (some (.const .I "3")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitch#viaBreak(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "1") false), (.switch (.binop "imul" (.load (.local "x")) (.const .I "1000")) [(["-2000"], [(.assign "r" (.const .I "30") false)]), (["0"], [(.assign "r" (.const .I "10") false)]), (["3000"], [(.assign "r" (.const .I "20") false)]), (["5000"], [(.assign "r" (.const .I "40") false)])] [(.assign "r" (.unop "ineg" (.load (.local "r"))) false)]), (.ret (some (.binop "imul" (.load (.local "r")) (.const .I "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LookupSwitch#viaShift(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.binop "ishl" (.const .I "1") (.load (.local "x"))) [(["-2147483648"], [(.ret (some (.const .I "6")))]), (["1"], [(.ret (some (.const .I "1")))]), (["16"], [(.ret (some (.const .I "2")))]), (["256"], [(.ret (some (.const .I "3")))]), (["65536"], [(.ret (some (.const .I "4")))]), (["1073741824"], [(.ret (some (.const .I "5")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c78a6e51af12dd736ac94998f9f9825a8eedfafe7d6b829c93b0cd210ce6eaaa"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LookupSwitch#negKeysScaled(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitch#sparse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitch#twoKeys(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitch#unsortedScaled(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitch#viaBreak(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LookupSwitch#viaShift(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
