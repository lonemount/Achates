import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchNested#denseInSparse(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.binop "ishl" (.load (.local "a")) (.const .I "20")) [(["-2097152"], [(.assign "r" (.const .I "77") false)]), (["1048576"], [(.switch (.load (.local "b")) [(["0"], [(.assign "r" (.const .I "1") false)]), (["1"], [(.assign "r" (.const .I "2") false)]), (["2"], [(.assign "r" (.const .I "4") false)]), (["3"], [(.assign "r" (.const .I "8") false)])] [])]), (["3145728"], [(.assign "r" (.load (.local "b")) false)])] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchNested#nestedAssign(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.load (.local "a")) [(["1"], [(.switch (.load (.local "b")) [(["1"], [(.assign "r" (.const .I "11") false)]), (["2"], [(.assign "r" (.const .I "12") false)])] [(.assign "r" (.const .I "10") false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false)]), (["2"], [(.block 0 [(.switch (.load (.local "b")) [(["0"], [(.assign "r" (.const .I "20") false)]), (["1"], [])] [(.brk 0)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "21")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "200")) false)])] [(.assign "r" (.const .I "-1") false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchNested#nestedReturn(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "a")) [(["0"], [(.switch (.load (.local "b")) [(["0"], [(.ret (some (.const .I "1")))]), (["1"], [(.ret (some (.const .I "2")))])] [(.ret (some (.const .I "3")))])]), (["1"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "5")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "40a43e00b84717e322ac3cad6fd805f0d5c33364c66ebd6c951200514a4d9a71"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchNested#denseInSparse(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchNested#nestedAssign(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchNested#nestedReturn(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
