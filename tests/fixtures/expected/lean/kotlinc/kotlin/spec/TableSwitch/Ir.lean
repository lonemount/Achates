import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#afterSwitch(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["0"], [(.assign "r" (.const .I "2") false)]), (["1"], [(.assign "r" (.const .I "3") false)]), (["2"], [(.assign "r" (.const .I "5") false)])] [(.assign "r" (.const .I "7") false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "r")) (.load (.local "r"))) (.load (.local "x")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#dense(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "100") false)]), (["1"], [(.assign "s0" (.const .I "101") false)]), (["2"], [(.assign "s0" (.const .I "102") false)]), (["3"], [(.assign "s0" (.const .I "103") false)]), (["4"], [(.assign "s0" (.const .I "104") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#denseWide(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "100") false)]), (["1"], [(.assign "s0" (.const .I "101") false)]), (["2"], [(.assign "s0" (.const .I "102") false)]), (["3"], [(.assign "s0" (.const .I "103") false)]), (["4"], [(.assign "s0" (.const .I "104") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#grouped(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["1", "2", "3"], [(.assign "s0" (.const .I "1") false)]), (["4", "5"], [(.assign "s0" (.const .I "2") false)]), (["6"], [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#holes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "s0" (.const .I "10") false)]), (["1"], [(.assign "s0" (.const .I "11") false)]), (["2"], [(.assign "s0" (.const .I "12") false)]), (["4"], [(.assign "s0" (.const .I "14") false)]), (["5"], [(.assign "s0" (.const .I "15") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#longSelector(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.conv "l2i" (.load (.local "x"))) [(["0"], [(.assign "s0" (.const .I "100") false)]), (["1"], [(.assign "s0" (.const .I "101") false)]), (["2"], [(.assign "s0" (.const .I "102") false)]), (["3"], [(.assign "s0" (.const .I "103") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#offset(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["100"], [(.assign "s0" (.const .I "1") false)]), (["101"], [(.assign "s0" (.const .I "2") false)]), (["102"], [(.assign "s0" (.const .I "3") false)]), (["103"], [(.assign "s0" (.const .I "4") false)]), (["104"], [(.assign "s0" (.const .I "5") false)])] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitchKt#viaBreak(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "7") false), (.switch (.load (.local "x")) [(["0"], [(.assign "r" (.const .I "10") false)]), (["1"], [(.assign "r" (.const .I "20") false)]), (["2"], [(.assign "r" (.const .I "30") false)]), (["3"], [(.assign "r" (.const .I "40") false)])] [(.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "2")) false)]), (.ret (some (.binop "iadd" (.load (.local "r")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9c6b28e1c088bba5ce3a8036bffdef491bd2d213f80af2f40db67b897770c2fc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TableSwitchKt#afterSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#dense(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#denseWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#grouped(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#holes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#longSelector(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#offset(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitchKt#viaBreak(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
