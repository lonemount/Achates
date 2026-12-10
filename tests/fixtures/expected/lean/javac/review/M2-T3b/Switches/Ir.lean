import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#allReturn(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "5")))]), (["2"], [(.ret (some (.const .I "6")))])] [(.ret (some (.const .I "7")))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#dense(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["0"], [(.assign "r" (.const .I "1") false)]), (["1"], [(.assign "r" (.const .I "2") false)]), (["2"], [(.assign "r" (.const .I "3") false)]), (["3"], [(.assign "r" (.const .I "4") false)]), (["4"], [(.assign "r" (.const .I "5") false)])] []), (.ret (some (.binop "imul" (.load (.local "r")) (.load (.local "x")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#fall(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.block 1 [(.block 2 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["-2147483648"], [(.assign "r" (.const .I "1") false), (.brk 1)]), (["0"], [(.assign "r" (.const .I "10") false)]), (["5"], [(.brk 2)]), (["7", "9"], [(.assign "r" (.const .I "7") false), (.brk 0)]), (["2147483647"], [(.brk 1)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1000")) false), (.brk 0)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#inLongLoop(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.const .J "4")), (.switch (.conv "l2i" (.binop "lrem" (.load (.local "i")) (.const .J "4"))) [(["0"], [(.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "i"))) false)]), (["2"], [(.assign "s" (.binop "lsub" (.load (.local "s")) (.load (.local "i"))) false)])] [(.assign "s" (.binop "lxor" (.load (.local "s")) (.const .J "1")) false)]), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#ladder(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.block 1 [(.block 2 [(.assign "r" (.load (.local "y")) false), (.switch (.load (.local "x")) [(["1"], []), (["2"], [(.brk 2)]), (["3"], [(.brk 1)]), (["4"], [(.assign "r" (.const .I "0") false), (.brk 0)])] [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "4")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "8")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#nested(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "i", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "a"))) [(.brk 1)] []), (.block 2 [(.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "3")) [(["0"], [(.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.binop "iadd" (.load (.local "i")) (.load (.local "b"))) (.const .I "4")) [(["0"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.brk 2)]), (["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)]), (["3"], [(.brk 0)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "10")) false)]), (["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false)])] [(.ite (.cmp "icmple" (.load (.local "r")) (.const .I "400")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1000")) false)] [])]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#reassign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.block 0 [(.assign "s" (.load (.local "x")) false), (.switch (.load (.local "s")) [(["1"], [(.assign "s" (.const .I "2") false)]), (["2"], []), (["3"], [(.assign "s" (.const .I "30") false), (.brk 0)])] [(.brk 0)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#selDiv(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.switch (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) [(["-1"], [(.ret (some (.const .I "3")))]), (["1"], [(.ret (some (.const .I "1")))]), (["2"], [(.ret (some (.const .I "2")))])] [(.ret (some (.load (.local "a"))))])], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Switches#sparse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-1000000"], [(.ret (some (.const .I "1")))]), (["-1"], [(.ret (some (.const .I "4")))]), (["65536"], [(.ret (some (.const .I "3")))]), (["1000000"], [(.ret (some (.const .I "2")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bc6aeae7afeeee6c616f47afee77474469e3bdc5e97590ffa515256caa8a227d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("rv.Switches#allReturn(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#dense(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#fall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#inLongLoop(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#ladder(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#nested(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#reassign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#selDiv(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Switches#sparse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
