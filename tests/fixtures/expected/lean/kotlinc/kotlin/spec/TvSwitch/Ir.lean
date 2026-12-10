import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#breakInLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (["1"], [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.cont 0)]), (["2"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10000")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "7")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#charSwitch(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.switch (.load (.local "c_1")) [(["97"], [(.assign "s0" (.const .I "1") false)]), (["122"], [(.assign "s0" (.const .I "26") false)]), (["65535"], [(.assign "s0" (.const .I "9") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#defaultMiddle(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "100") false)]), (["7"], [(.assign "s0" (.const .I "300") false)])] [(.assign "s0" (.const .I "200") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#defaultOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "3") false), (.assign "r" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#dense(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "5") false)]), (["1"], [(.assign "s0" (.const .I "4") false)]), (["2"], [(.assign "s0" (.const .I "3") false)]), (["3"], [(.assign "s0" (.const .I "2") false)]), (["4"], [(.assign "s0" (.const .I "1") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#earlyReturn(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "10")))]), (["2"], [(.ret (some (.const .I "20")))]), (["3"], [(.ret (some (.const .I "30")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#grouped(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["1", "2"], [(.assign "s0" (.const .I "11") false)]), (["3"], [(.assign "s0" (.const .I "12") false)])] [(.assign "s0" (.const .I "13") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#negativeKeys(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-2"], [(.assign "s0" (.const .I "1") false)]), (["-1"], [(.assign "s0" (.const .I "2") false)]), (["0"], [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "4") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitchKt#sparse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.assign "s0" (.const .I "5") false)]), (["-1000000"], [(.assign "s0" (.const .I "1") false)]), (["0"], [(.assign "s0" (.const .I "2") false)]), (["1000000"], [(.assign "s0" (.const .I "3") false)]), (["2147483647"], [(.assign "s0" (.const .I "4") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3a08a7a7fccf54d554a959d3ce6bc690238b535b6f8864e6eca4917f217d15f9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvSwitchKt#breakInLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#charSwitch(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#defaultMiddle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#defaultOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#dense(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#earlyReturn(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#grouped(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#negativeKeys(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitchKt#sparse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
