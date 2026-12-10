import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#back(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "i")) (.const .I "2")) [(.ret (some (.load (.local "i"))))] []), (.assign "t1" (.call "rv.Calls#viaLoop(I)I" [(.binop "isub" (.load (.local "i")) (.const .I "2"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#constSwitch()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .I }], body := [(.assign "k" (.const .I "3") false), (.ite (.cmp "icmple" (.load (.local "k")) (.const .I "2")) [(.ret (some (.load (.local "k"))))] []), (.switch (.load (.local "k")) [(["1"], [(.ret (some (.const .I "1")))]), (["3"], [(.checkDivisor (.binop "isub" (.load (.local "k")) (.const .I "3"))), (.ret (some (.binop "idiv" (.const .I "1") (.binop "isub" (.load (.local "k")) (.const .I "3")))))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#countTo()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#cyc(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "rv.Calls#helper(I)I" [(.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))] []), (.assign "t2" (.call "rv.Calls#cyc(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "t3" (.call "rv.Calls#helper(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#divArg(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "rv.Calls#helper(I)I" [(.binop "idiv" (.load (.local "a")) (.load (.local "b")))] none)), (.checkDivisor (.binop "iadd" (.load (.local "a")) (.const .I "1"))), (.assign "t2" (.call "rv.Calls#helper(I)I" [(.binop "idiv" (.load (.local "b")) (.binop "iadd" (.load (.local "a")) (.const .I "1")))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#dropped(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "rv.Calls#divArg(II)I" [(.load (.local "a")), (.load (.local "b"))] none), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#even(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "n")) (.const .I "2")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#fuel(II)I", params := [{ name := "fuel", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "rv.Calls#cyc(I)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "fuel")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#helper(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "3")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#justSwitch(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .I }], body := [(.assign "d" (.load (.local "k")) false), (.switch (.load (.local "d")) [(["1"], [(.ret (some (.const .I "1")))]), (["3"], [(.checkDivisor (.binop "isub" (.load (.local "d")) (.const .I "3"))), (.ret (some (.binop "idiv" (.const .I "1") (.binop "isub" (.load (.local "d")) (.const .I "3")))))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#lrec(JJ)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "n")) (.const .J "0")) (.const .I "0")) [(.ret (some (.load (.local "acc"))))] []), (.assign "t1" (.call "rv.Calls#lrec(JJ)J" [(.binop "lsub" (.load (.local "n")) (.const .J "1")), (.binop "ladd" (.binop "lmul" (.load (.local "acc")) (.const .J "3")) (.load (.local "n")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#ping(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "acc"))))] []), (.assign "t" (.load (.local "acc")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "3")) [(.brk 0)] []), (.assign "t1" (.call "rv.Calls#pong(II)I" [(.binop "isub" (.load (.local "n")) (.const .I "1")), (.binop "iadd" (.load (.local "t")) (.load (.local "i")))] none)), (.assign "t" (.load (.local "t1")) false), (.ite (.cmp "icmpgt" (.load (.local "t")) (.const .I "500")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#pong(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "acc")) (.const .I "1"))))] []), (.checkDivisor (.const .I "1000")), (.assign "t1" (.call "rv.Calls#ping(II)I" [(.binop "isub" (.load (.local "n")) (.const .I "1")), (.binop "irem" (.binop "imul" (.load (.local "acc")) (.const .I "2")) (.const .I "1000"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#selCall(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "rv.Calls#helper(I)I" [(.load (.local "n"))] none)), (.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "t1")) (.const .I "4")) [(["0"], [(.ret (some (.const .I "10")))]), (["1"], [(.ret (some (.const .I "11")))])] [(.ret (some (.load (.local "n"))))])], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#seven()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "7")))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#throwsViaConst(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.assign "t2" (.call "rv.Calls#viaConst()I" [] none)), (.ret (some (.binop "iadd" (.load (.local "x")) (.load (.local "t2")))))] []), (.assign "t1" (.call "rv.Calls#zeroDiv()I" [] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#useEven(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "rv.Calls#even(I)Z" [(.load (.local "i"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "t2" (.call "rv.Calls#even(I)Z" [(.load (.local "n"))] none)), (.assign "s0" (.load (.local "c")) false), (.ite (.cmp "icmpeq" (.load (.local "t2")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "10") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#viaConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "rv.Calls#seven()I" [] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#viaLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.assign "t1" (.call "rv.Calls#back(I)I" [(.load (.local "i"))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t1"))) false), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "100")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#withFuel(I)I", params := [{ name := "fuel", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "tag1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "fuel")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "rv.Calls#withFuel(I)I" [(.binop "isub" (.load (.local "fuel")) (.const .I "1"))] none)), (.assign "tag1" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.load (.local "tag1")) (.load (.local "fuel")))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Calls#zeroDiv()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }], body := [(.assign "a" (.const .I "0") false), (.checkDivisor (.load (.local "a"))), (.ret (some (.binop "idiv" (.const .I "1") (.load (.local "a")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "12033e78d540c19a7d555cd69f0083390b44ad1294ccaf3c74635d31090337b3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("rv.Calls#back(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#constSwitch()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#countTo()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#cyc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#divArg(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#dropped(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#even(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#fuel(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#helper(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#justSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#lrec(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#ping(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#pong(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#selCall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#seven()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#throwsViaConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#useEven(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#viaConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#viaLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#withFuel(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Calls#zeroDiv()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
