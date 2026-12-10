import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#dense(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "10")))]), (["1"], [(.ret (some (.const .I "11")))]), (["2"], [(.ret (some (.const .I "14")))]), (["3"], [(.ret (some (.const .I "19")))]), (["4"], [(.ret (some (.const .I "26")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseAssign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.switch (.load (.local "x")) [(["1"], [(.assign "r" (.const .I "100") false)]), (["2"], [(.assign "r" (.const .I "200") false)]), (["3"], [(.assign "r" (.const .I "300") false)]), (["4"], [(.assign "r" (.const .I "400") false)]), (["5"], [(.assign "r" (.const .I "500") false)])] [(.assign "r" (.const .I "0") false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseAtMax(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["2147483645"], [(.ret (some (.const .I "1")))]), (["2147483646"], [(.ret (some (.const .I "2")))]), (["2147483647"], [(.ret (some (.const .I "3")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseAtMin(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.ret (some (.const .I "1")))]), (["-2147483647"], [(.ret (some (.const .I "2")))]), (["-2147483646"], [(.ret (some (.const .I "3")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseHoles(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "1")))]), (["2"], [(.ret (some (.const .I "4")))]), (["4"], [(.ret (some (.const .I "16")))]), (["5"], [(.ret (some (.const .I "25")))]), (["7"], [(.ret (some (.const .I "49")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseLong(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .J "1")))]), (["1"], [(.ret (some (.const .J "8589934592")))]), (["2"], [(.ret (some (.const .J "-1")))]), (["3"], [(.ret (some (.const .J "9223372036854775807")))])] [(.ret (some (.const .J "-9223372036854775808")))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseNegative(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2"], [(.ret (some (.const .I "5")))]), (["-1"], [(.ret (some (.const .I "3")))]), (["0"], [(.ret (some (.const .I "0")))]), (["1"], [(.ret (some (.const .I "3")))]), (["2"], [(.ret (some (.const .I "5")))])] [(.ret (some (.const .I "99")))])], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDense#denseNoDefault(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "5") false), (.switch (.load (.local "x")) [(["10"], [(.assign "r" (.const .I "1") false)]), (["11"], [(.assign "r" (.const .I "2") false)]), (["12"], [(.assign "r" (.const .I "3") false)])] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "fd329fcf750935b6675b99a914cd296abbdbd67ba77a94074439b46e00eff328"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchDense#dense(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseAtMax(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseAtMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseHoles(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseNegative(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDense#denseNoDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
