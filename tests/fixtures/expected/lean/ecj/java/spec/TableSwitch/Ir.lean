import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#afterSwitch(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.switch (.load (.local "x")) [(["0"], [(.assign "r" (.const .I "2") false)]), (["1"], [(.assign "r" (.const .I "3") false)]), (["2"], [(.assign "r" (.const .I "5") false)])] [(.assign "r" (.const .I "7") false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "r")) (.load (.local "r"))) (.load (.local "x")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#dense(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "100")))]), (["1"], [(.ret (some (.const .I "101")))]), (["2"], [(.ret (some (.const .I "102")))]), (["3"], [(.ret (some (.const .I "103")))]), (["4"], [(.ret (some (.const .I "104")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#denseWide(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "100")))]), (["1"], [(.ret (some (.const .I "101")))]), (["2"], [(.ret (some (.const .I "102")))]), (["3"], [(.ret (some (.const .I "103")))]), (["4"], [(.ret (some (.const .I "104")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#grouped(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1", "2", "3"], [(.ret (some (.const .I "1")))]), (["4", "5"], [(.ret (some (.const .I "2")))]), (["6"], [(.ret (some (.const .I "3")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#holes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "10")))]), (["1"], [(.ret (some (.const .I "11")))]), (["2"], [(.ret (some (.const .I "12")))]), (["4"], [(.ret (some (.const .I "14")))]), (["5"], [(.ret (some (.const .I "15")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#longSelector(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.conv "l2i" (.load (.local "x"))) [(["0"], [(.ret (some (.const .I "100")))]), (["1"], [(.ret (some (.const .I "101")))]), (["2"], [(.ret (some (.const .I "102")))]), (["3"], [(.ret (some (.const .I "103")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#offset(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["100"], [(.ret (some (.const .I "1")))]), (["101"], [(.ret (some (.const .I "2")))]), (["102"], [(.ret (some (.const .I "3")))]), (["103"], [(.ret (some (.const .I "4")))]), (["104"], [(.ret (some (.const .I "5")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TableSwitch#viaBreak(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "7") false), (.switch (.load (.local "x")) [(["0"], [(.assign "r" (.const .I "10") false)]), (["1"], [(.assign "r" (.const .I "20") false)]), (["2"], [(.assign "r" (.const .I "30") false)]), (["3"], [(.assign "r" (.const .I "40") false)])] [(.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "2")) false)]), (.ret (some (.binop "iadd" (.load (.local "r")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3dc8f0a800987d36c683c46434cc04fc4ab98e2a1e58c39d926387b2109e44f2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TableSwitch#afterSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#dense(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#denseWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#grouped(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#holes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#longSelector(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#offset(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TableSwitch#viaBreak(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
