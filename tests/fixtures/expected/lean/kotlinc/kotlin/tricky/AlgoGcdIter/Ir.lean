import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIterKt#gcdBinary(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }, { name := "shift", ty := .I }, { name := "t", ty := .I }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "y"))))] []), (.ite (.cmp "icmpeq" (.load (.local "y")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.assign "shift" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpne" (.binop "iand" (.binop "ior" (.load (.local "x")) (.load (.local "y"))) (.const .I "1")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "ishr" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.binop "ishr" (.load (.local "y")) (.const .I "1")) false), (.assign "shift" (.binop "iadd" (.load (.local "shift")) (.const .I "1")) false)]), (.loop 1 [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "x")) (.const .I "1")) (.const .I "0")) [(.brk 1)] []), (.assign "x" (.binop "ishr" (.load (.local "x")) (.const .I "1")) false)]), (.loop 2 [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "y")) (.const .I "1")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "x")) (.load (.local "y"))) [(.assign "t" (.load (.local "x")) false), (.assign "x" (.load (.local "y")) false), (.assign "y" (.load (.local "t")) false)] []), (.assign "y" (.binop "isub" (.load (.local "y")) (.load (.local "x"))) false), (.ite (.cmp "icmpeq" (.load (.local "y")) (.const .I "0")) [(.brk 2)] [])] [(.assign "y" (.binop "ishr" (.load (.local "y")) (.const .I "1")) false)])]), (.ret (some (.binop "ishl" (.load (.local "x")) (.load (.local "shift")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIterKt#gcdEuclid(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }, { name := "t", ty := .I }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "y")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "y"))), (.assign "t" (.binop "irem" (.load (.local "x")) (.load (.local "y"))) false), (.assign "x" (.load (.local "y")) false), (.assign "y" (.load (.local "t")) false)]), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIterKt#gcdEuclidLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "y", ty := .J }, { name := "t", ty := .J }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "y")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "y"))), (.assign "t" (.binop "lrem" (.load (.local "x")) (.load (.local "y"))) false), (.assign "x" (.load (.local "y")) false), (.assign "y" (.load (.local "t")) false)]), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIterKt#gcdSubtract(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.load (.local "y"))) [(.brk 0)] []), (.ite (.cmp "icmple" (.load (.local "x")) (.load (.local "y"))) [(.assign "y" (.binop "isub" (.load (.local "y")) (.load (.local "x"))) false)] [(.assign "x" (.binop "isub" (.load (.local "x")) (.load (.local "y"))) false)])]), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIterKt#lcmSmall(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoGcdIterKt#gcdEuclid(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.checkDivisor (.load (.local "t1"))), (.ret (some (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "t1"))) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "460311bf0223cba13664416fc7f3384061642822a753a64ad788855d36041257"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoGcdIterKt#gcdBinary(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIterKt#gcdEuclid(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIterKt#gcdEuclidLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIterKt#gcdSubtract(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIterKt#lcmSmall(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
