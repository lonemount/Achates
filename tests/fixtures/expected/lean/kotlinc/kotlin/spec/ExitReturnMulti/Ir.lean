import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#afterWrite(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.ite (.cmp "icmple" (.load (.local "r")) (.const .I "5")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false), (.ret (some (.load (.local "r"))))] []), (.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "2")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#boolMulti(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "x")) (.load (.local "y"))) [(.ret (some (.conv "toBool" (.const .I "1"))))] []), (.ite (.cmp "icmpgt" (.load (.local "x")) (.load (.local "y"))) [(.ret (some (.conv "toBool" (.const .I "0"))))] []), (.ite (.cmp "icmpge" (.binop "isub" (.load (.local "y")) (.load (.local "x"))) (.const .I "10")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#firstNeg(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.ite (.cmp "icmpge" (.load (.local "b")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))] []), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#inLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.ite (.cmp "icmpgt" (.binop "imul" (.load (.local "i")) (.load (.local "i"))) (.const .I "500")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#inNestedLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.assign "j" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "i"))) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.binop "imul" (.load (.local "i")) (.load (.local "j"))) (.const .I "42")) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "100")) (.load (.local "j")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#inSwitch(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "10")))]), (["1"], [(.ret (some (.const .I "11")))]), (["3"], [(.ret (some (.const .I "13")))])] [(.ret (some (.const .I "99")))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#longMulti(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.load (.local "y"))) (.const .I "0")) [(.ret (some (.const .J "0")))] []), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "x")) (.load (.local "y"))) (.const .I "0")) [(.ret (some (.binop "ladd" (.binop "lsub" (.load (.local "x")) (.load (.local "y"))) (.const .J "1000000000000"))))] []), (.ret (some (.binop "lsub" (.load (.local "y")) (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#mixedExits(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "1000")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ite (.cmp "icmpge" (.load (.local "s")) (.const .I "0")) [(.ret (some (.load (.local "s"))))] []), (.ret (some (.unop "ineg" (.load (.local "s")))))]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ExitReturnMultiKt#threeWay(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "100")) [(.ret (some (.const .I "3")))] []), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "10")) [(.ret (some (.const .I "2")))] []), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7ced3b6e138e6e0783664325e824f832e91939d50ae0d618f4ce14aa9ba7b546"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ExitReturnMultiKt#afterWrite(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#boolMulti(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#firstNeg(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#inLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#inNestedLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#inSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#longMulti(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#mixedExits(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ExitReturnMultiKt#threeWay(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
