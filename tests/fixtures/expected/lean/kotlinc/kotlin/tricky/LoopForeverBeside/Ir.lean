import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopForeverBesideKt#answer()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "42")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopForeverBesideKt#bigConstant()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "k", ty := .J }], body := [(.assign "k" (.const .J "1099511627776") false), (.ret (some (.binop "ladd" (.load (.local "k")) (.const .J "7"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopForeverBesideKt#sumSquares()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "1") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "11")) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "i")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "68511f8fb54dfcd66600540fc0529038073c37dc56ce45c95af4c54fceb70d0c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LoopForeverBesideKt#answer()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopForeverBesideKt#bigConstant()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopForeverBesideKt#sumSquares()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
