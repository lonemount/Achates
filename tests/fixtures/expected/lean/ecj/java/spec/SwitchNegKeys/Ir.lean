import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeys#crossZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-1"], [(.ret (some (.const .I "10")))]), (["0"], [(.ret (some (.const .I "20")))]), (["1"], [(.ret (some (.const .I "30")))])] [(.ret (some (.const .I "40")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeys#extremes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.ret (some (.const .I "1")))]), (["-2147483647"], [(.ret (some (.const .I "2")))]), (["-1"], [(.ret (some (.const .I "3")))]), (["2147483646"], [(.ret (some (.const .I "4")))]), (["2147483647"], [(.ret (some (.const .I "5")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeys#minMaxOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.ret (some (.const .I "-1")))]), (["2147483647"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeys#negLow(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-3"], [(.ret (some (.const .I "1")))]), (["-2"], [(.ret (some (.const .I "2")))]), (["-1"], [(.ret (some (.const .I "3")))]), (["0"], [(.ret (some (.const .I "4")))]), (["1"], [(.ret (some (.const .I "5")))]), (["2"], [(.ret (some (.const .I "6")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeys#negOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-5"], [(.ret (some (.const .I "50")))]), (["-4"], [(.ret (some (.const .I "40")))]), (["-3"], [(.ret (some (.const .I "30")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchNegKeys#negSparseShift(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.binop "ishl" (.load (.local "x")) (.const .I "20")) [(["-3145728"], [(.ret (some (.const .I "1")))]), (["-1048576"], [(.ret (some (.const .I "2")))]), (["0"], [(.ret (some (.const .I "3")))]), (["2097152"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "03c8a1b21e09074f528565bee05a6061472ebadc01b5221043ac5d654386fd85"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.SwitchNegKeys#crossZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeys#extremes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeys#minMaxOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeys#negLow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeys#negOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchNegKeys#negSparseShift(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
