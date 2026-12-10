import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchFallthrough#emptyCases(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0", "1", "2"], [(.ret (some (.const .I "1")))]), (["3", "4"], [(.ret (some (.const .I "2")))])] [(.ret (some (.const .I "3")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchFallthrough#fall(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.block 1 [(.block 2 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.brk 2)]), (["2"], [(.brk 2)]), (["3"], [(.brk 1)]), (["4"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1000")) false)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "5")) false), (.brk 0)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "10")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchFallthrough#fallLong(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.block 0 [(.block 1 [(.assign "r" (.const .J "1") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.binop "lshl" (.load (.local "r")) (.const .I "20")) false)]), (["2"], []), (["3"], [(.brk 1)])] [(.brk 0)]), (.assign "r" (.binop "ladd" (.load (.local "r")) (.const .J "3")) false)]), (.assign "r" (.binop "lmul" (.load (.local "r")) (.const .J "1000000007")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchFallthrough#fallToDefault(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.assign "r" (.const .I "1") false), (.switch (.load (.local "x")) [(["0"], [(.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "2")) false)]), (["1"], [])] [(.brk 0)]), (.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "3")) false)]), (.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "5")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8f05892375fa3540f571bdffd47d4fd522efe90b424a04cd318179edc385e0db"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchFallthrough#emptyCases(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchFallthrough#fall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchFallthrough#fallLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchFallthrough#fallToDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
