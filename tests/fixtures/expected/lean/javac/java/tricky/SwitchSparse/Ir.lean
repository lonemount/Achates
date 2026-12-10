import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchSparse#sparse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "10")))]), (["100"], [(.ret (some (.const .I "20")))]), (["10000"], [(.ret (some (.const .I "30")))]), (["1000000"], [(.ret (some (.const .I "40")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchSparse#sparseExtremes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.ret (some (.const .I "1")))]), (["-1000"], [(.ret (some (.const .I "2")))]), (["0"], [(.ret (some (.const .I "3")))]), (["7777"], [(.ret (some (.const .I "4")))]), (["2147483647"], [(.ret (some (.const .I "5")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchSparse#sparseShifted(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.binop "ishl" (.load (.local "x")) (.const .I "20")) [(["-1048576"], [(.ret (some (.const .I "99")))]), (["0"], [(.ret (some (.const .I "100")))]), (["1048576"], [(.ret (some (.const .I "101")))]), (["2097152"], [(.ret (some (.const .I "102")))]), (["3145728"], [(.ret (some (.const .I "103")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchSparse#sparseSingle(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["42"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchSparse#sparseSum(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.block 0 [(.block 1 [(.assign "r" (.const .J "0") false), (.switch (.binop "ishl" (.load (.local "x")) (.const .I "20")) [(["-3145728"], [(.brk 1)]), (["1048576"], [(.assign "r" (.const .J "1099511627776") false)]), (["2097152"], [])] [(.brk 0)]), (.assign "r" (.binop "ladd" (.load (.local "r")) (.const .J "7")) false)]), (.assign "r" (.binop "ladd" (.load (.local "r")) (.const .J "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2d8c3ae664b6dd432abd49e7e9b670a441d76d76d9386a7f3b3c1f59910db696"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchSparse#sparse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchSparse#sparseExtremes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchSparse#sparseShifted(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchSparse#sparseSingle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchSparse#sparseSum(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
