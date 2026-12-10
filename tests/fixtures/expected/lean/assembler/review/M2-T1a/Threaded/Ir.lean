import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Threaded#branchSame(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [] []), (.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Threaded#gotoChain(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "p0")) (.const .I "2")) (.const .I "0")) [(.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false)] [])]), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Threaded#irreducibleBeforeThreading(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "p0")) (.const .I "0")) [] []), (.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Threaded#trivialCycle(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.loop 0 [])] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b5d8dcc497e460b430b0b79f09ebde4f68bb15aa889b8975f1659c98be3c4d28"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Threaded#branchSame(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Threaded#gotoChain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Threaded#irreducibleBeforeThreading(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Threaded#trivialCycle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
