import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDefaultMiddle#defaultFirst(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "0")))]), (["1"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "9")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDefaultMiddle#defaultMiddle(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.const .I "10") false)]), (["2"], [(.assign "r" (.const .I "20") false)])] [(.assign "r" (.const .I "-1") false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.block 1 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)]), (["2"], [(.brk 1)]), (["3"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1000")) false), (.brk 0)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "10")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9fcd90e904e1019c0065c96828bf28d86e5251f4be04f507ecb114f04b661b64"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchDefaultMiddle#defaultFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDefaultMiddle#defaultMiddle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
