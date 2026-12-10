import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropAmongLive(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropByZero(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "0")), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropInt(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropLong(JJ)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropMixed(JJI)I", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.checkDivisor (.load (.local "p2"))), (.ret (some (.load (.local "p2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropPair(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.checkDivisor (.load (.local "p1"))), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropRemInt(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivisionPop#dropRemLong(JJ)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "p1"))), (.ret (some (.load (.local "p1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "81ddfdc906024633e775df17d86c9fc987c6ee28df4247acac62b26573849ce1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesDropDivisionPop#dropAmongLive(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropByZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropInt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropMixed(JJI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropPair(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropRemInt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivisionPop#dropRemLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
