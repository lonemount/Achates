import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhile#digitsCount(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.checkDivisor (.const .I "10")), (.assign "x" (.binop "idiv" (.load (.local "x")) (.const .I "10")) false), (.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhile#fixedCount(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "r", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "r" (.load (.local "a")) false), (.loop 0 [(.assign "r" (.binop "iadd" (.binop "imul" (.load (.local "r")) (.const .I "31")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "5")) [(.brk 0)] [])]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhile#halvings(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.loop 0 [(.assign "x" (.binop "lshr" (.load (.local "x")) (.const .I "1")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhile#lastDigitSum(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.loop 0 [(.checkDivisor (.const .I "10")), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "irem" (.load (.local "x")) (.const .I "10"))) false), (.checkDivisor (.const .I "10")), (.assign "x" (.binop "idiv" (.load (.local "x")) (.const .I "10")) false), (.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhile#sumTo(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d880fb16d6fdb45ad3ac05bbbf835bb1c4635e1b7f98a8c57feaf8ed1f21ae87"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.DoWhile#digitsCount(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhile#fixedCount(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhile#halvings(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhile#lastDigitSum(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhile#sumTo(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
