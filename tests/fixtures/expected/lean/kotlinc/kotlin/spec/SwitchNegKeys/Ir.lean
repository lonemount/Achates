import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeysKt#crossZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-1"], [(.assign "s0" (.const .I "10") false)]), (["0"], [(.assign "s0" (.const .I "20") false)]), (["1"], [(.assign "s0" (.const .I "30") false)])] [(.assign "s0" (.const .I "40") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeysKt#extremes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.assign "s0" (.const .I "1") false)]), (["-2147483647"], [(.assign "s0" (.const .I "2") false)]), (["-1"], [(.assign "s0" (.const .I "3") false)]), (["2147483646"], [(.assign "s0" (.const .I "4") false)]), (["2147483647"], [(.assign "s0" (.const .I "5") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeysKt#minMaxOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.assign "s0" (.const .I "-1") false)]), (["2147483647"], [(.assign "s0" (.const .I "1") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeysKt#negLow(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-3"], [(.assign "s0" (.const .I "1") false)]), (["-2"], [(.assign "s0" (.const .I "2") false)]), (["-1"], [(.assign "s0" (.const .I "3") false)]), (["0"], [(.assign "s0" (.const .I "4") false)]), (["1"], [(.assign "s0" (.const .I "5") false)]), (["2"], [(.assign "s0" (.const .I "6") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeysKt#negOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-5"], [(.assign "s0" (.const .I "50") false)]), (["-4"], [(.assign "s0" (.const .I "40") false)]), (["-3"], [(.assign "s0" (.const .I "30") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeysKt#negSparseShift(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.binop "ishl" (.load (.local "x")) (.const .I "20")) [(["-3145728"], [(.assign "s0" (.const .I "1") false)]), (["-1048576"], [(.assign "s0" (.const .I "2") false)]), (["0"], [(.assign "s0" (.const .I "3") false)]), (["2097152"], [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "234f74547c40cbe38eaa57c1d54c70dc1e4ec2bd3d03119c9cf91ec50784a4c9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.SwitchNegKeysKt#crossZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeysKt#extremes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeysKt#minMaxOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeysKt#negLow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeysKt#negOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeysKt#negSparseShift(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
