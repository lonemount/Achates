import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace ProofRegression.Models.java.tricky.AlgoGcdIter.Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIter#gcdBinary(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "shift", ty := .I }, { name := "t", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "a")) (.const .I "0")) [(.ret (some (.load (.local "b"))))] []), (.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.assign "shift" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpne" (.binop "iand" (.binop "ior" (.load (.local "a")) (.load (.local "b"))) (.const .I "1")) (.const .I "0")) [(.brk 0)] []), (.assign "a" (.binop "ishr" (.load (.local "a")) (.const .I "1")) false), (.assign "b" (.binop "ishr" (.load (.local "b")) (.const .I "1")) false), (.assign "shift" (.binop "iadd" (.load (.local "shift")) (.const .I "1")) false)]), (.loop 1 [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "a")) (.const .I "1")) (.const .I "0")) [(.brk 1)] []), (.assign "a" (.binop "ishr" (.load (.local "a")) (.const .I "1")) false)]), (.loop 2 [(.ite (.cmp "icmpne" (.binop "iand" (.load (.local "b")) (.const .I "1")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "a")) (.load (.local "b"))) [(.assign "t" (.load (.local "a")) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)] []), (.assign "b" (.binop "isub" (.load (.local "b")) (.load (.local "a"))) false), (.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.brk 2)] [])] [(.assign "b" (.binop "ishr" (.load (.local "b")) (.const .I "1")) false)])]), (.ret (some (.binop "ishl" (.load (.local "a")) (.load (.local "shift")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIter#gcdEuclid(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIter#gcdEuclidLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .J }], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false)]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIter#gcdSubtract(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "a")) (.load (.local "b"))) [(.brk 0)] []), (.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "b" (.binop "isub" (.load (.local "b")) (.load (.local "a"))) false)] [(.assign "a" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false)])]), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoGcdIter#lcmSmall(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.AlgoGcdIter#gcdEuclid(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.checkDivisor (.load (.local "t1"))), (.ret (some (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "t1"))) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9bcb8db59d28fd76a5c3bd7aea318d9572abc78dd7a2c63e2774872cf1241ec9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoGcdIter#gcdBinary(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIter#gcdEuclid(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIter#gcdEuclidLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIter#gcdSubtract(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoGcdIter#lcmSmall(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end ProofRegression.Models.java.tricky.AlgoGcdIter.Ir
