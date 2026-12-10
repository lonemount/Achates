import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#arrowExpr(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.switch (.load (.local "x")) [(["1", "2"], [(.assign "s0" (.const .I "11") false)]), (["3"], [(.assign "s0" (.const .I "12") false)])] [(.assign "s0" (.const .I "13") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#blockTwoDepths(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "i", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.block 1 [(.loop 2 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "5")) [(.brk 2)] []), (.switch (.binop "iand" (.binop "iadd" (.load (.local "a")) (.load (.local "i"))) (.const .I "3")) [(["0"], [(.ite (.cmp "icmpeq" (.load (.local "b")) (.load (.local "i"))) [(.brk 1)] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)]), (["3"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "3")) false)])] [(.ite (.cmp "icmpgt" (.load (.local "b")) (.const .I "100")) [(.brk 0)] [])]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1000")) false), (.brk 0)]), (.assign "r" (.const .I "1") false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#breakInLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.block 1 [(.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (["1"], [(.brk 1)]), (["2"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10000")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "7")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#charSwitch(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.switch (.load (.local "c_1")) [(["97"], [(.ret (some (.const .I "1")))]), (["122"], [(.ret (some (.const .I "26")))]), (["65535"], [(.ret (some (.const .I "9")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#defaultMiddle(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "100")))]), (["7"], [(.ret (some (.const .I "300")))])] [(.ret (some (.const .I "200")))])], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#defaultOnly(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "3") false), (.switch (.load (.local "x")) [] [(.assign "r" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "r"))))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#dense(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "5")))]), (["1"], [(.ret (some (.const .I "4")))]), (["2"], [(.ret (some (.const .I "3")))]), (["3"], [(.ret (some (.const .I "2")))]), (["4"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#earlyReturn(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "10")))]), (["2"], [(.ret (some (.const .I "20")))]), (["3"], [(.ret (some (.const .I "30")))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#fallThrough(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.block 1 [(.block 2 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.brk 2)]), (["2"], [(.brk 2)]), (["3"], [(.brk 1)]), (["4"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "4000")) false)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "50000")) false), (.brk 0)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "20")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "300")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#negativeKeys(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2"], [(.ret (some (.const .I "1")))]), (["-1"], [(.ret (some (.const .I "2")))]), (["0"], [(.ret (some (.const .I "3")))])] [(.ret (some (.const .I "4")))])], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvSwitch#sparse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.ret (some (.const .I "5")))]), (["-1000000"], [(.ret (some (.const .I "1")))]), (["0"], [(.ret (some (.const .I "2")))]), (["1000000"], [(.ret (some (.const .I "3")))]), (["2147483647"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "98f82bcd34d221351c2b3b9c85bb0bea0ca4f579c308624e9697113febc08745"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvSwitch#arrowExpr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#blockTwoDepths(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#breakInLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#charSwitch(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#defaultMiddle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#defaultOnly(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#dense(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#earlyReturn(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#fallThrough(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#negativeKeys(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvSwitch#sparse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
